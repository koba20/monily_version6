import 'dart:async';
import 'dart:developer' show log;

import 'package:collection/collection.dart' show IterableExtension;
import 'package:flutter/foundation.dart' show AsyncCallback;
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/dtos/utility/acceptable_values.dto.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/button_pressed_animation.util.dart';
import 'package:rovvo/src/presentation/widgets.dart';
import 'package:super_sliver_list/super_sliver_list.dart';

class ModalDropDownUi extends StatefulWidget {
  const ModalDropDownUi({
    required this.labelText,
    required this.name,
    this.items = const [],
    this.enabled = true,
    this.loading = false,
    this.isRequired = false,
    this.autofocusSearchField = true,
    this.sortItems = true,
    this.capitalizeValue = false,
    this.autovalidateMode = AutovalidateMode.disabled,
    this.fieldKey,
    this.initialItem,
    this.onChanged,
    this.filterFn,
    this.itemBuilder,
    this.itemSpacing = 8.0,
    this.showSearchBox,
    this.maxHeight,
    this.minHeight,
    this.scrollController,
    this.searchFieldHintText,
    this.onTap,
    this.emptyBuilder,
    this.loadingBuilder,
    this.validator,
    this.hintText,
    this.helperText,
    this.headerWidget,
    this.headerTitle,
    this.valueTransformer,
    this.trailing,
    this.itemBuilderLeading,
    this.valueLeading,
    this.showItemRadioButton = true,
    this.itemNetworkImagePlaceholder,
    super.key,
  });

  final List<AcceptableValue> items;
  final bool enabled;
  final bool loading;
  final String name;
  final GlobalKey<FormBuilderFieldState<FormBuilderField<AcceptableValue>, AcceptableValue>>? fieldKey;
  final AcceptableValue? initialItem;
  final ValueChanged<AcceptableValue>? onChanged;
  final FilterFn<AcceptableValue>? filterFn;
  final ItemBuilder<AcceptableValue>? itemBuilder;
  final double itemSpacing;
  final bool? showSearchBox;
  final double? maxHeight;
  final double? minHeight;
  final ScrollController? scrollController;
  final String? searchFieldHintText;
  final AutovalidateMode autovalidateMode;
  final AsyncCallback? onTap;
  final Widget Function(BuildContext, String)? emptyBuilder;
  final Widget Function(BuildContext, String)? loadingBuilder;
  final FormFieldValidator<AcceptableValue?>? validator;
  final String? hintText;
  final String labelText;
  final Widget? headerWidget;
  final String? headerTitle;
  final bool isRequired;
  final dynamic Function(AcceptableValue?)? valueTransformer;
  final bool autofocusSearchField;
  final bool sortItems;
  final String? helperText;
  final bool capitalizeValue;
  final Widget? trailing;
  final Widget? itemNetworkImagePlaceholder;
  final bool showItemRadioButton;
  final Widget Function(AcceptableValue item, {required bool isSelected})? itemBuilderLeading;
  final Widget Function(BuildContext context, AcceptableValue? value)? valueLeading;

  @override
  State<ModalDropDownUi> createState() => _ModalDropDownUiState();
}

class _ModalDropDownUiState extends State<ModalDropDownUi> {
  late TextEditingController _searchController;
  GlobalKey<FormBuilderFieldState<FormBuilderField<AcceptableValue>, AcceptableValue>>? _internalFieldKey;
  bool _isModalOpen = false;

  GlobalKey<FormBuilderFieldState<FormBuilderField<AcceptableValue>, AcceptableValue>> get _fieldKey =>
      widget.fieldKey ??
      (_internalFieldKey ??= GlobalKey<FormBuilderFieldState<FormBuilderField<AcceptableValue>, AcceptableValue>>(
        debugLabel: widget.labelText,
      ));

  @override
  void initState() {
    _searchController = TextEditingController();

    super.initState();

    if (widget.initialItem != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          updateValues(widget.initialItem);
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant ModalDropDownUi oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Only update if the new initialItem differs from both old widget AND current field value
    // This prevents GetX reactive rebuilds from resetting user selections
    if (!_isSame(oldWidget.initialItem, widget.initialItem)) {
      final currentFieldValue = _fieldKey.currentState?.value;
      if (!_isSame(currentFieldValue, widget.initialItem)) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            updateValues(widget.initialItem);
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void updateValues(AcceptableValue? item) {
    _fieldKey.currentState?.didChange(item);
  }

  bool _isSame(AcceptableValue? a, AcceptableValue? b) {
    if (a == null && b == null) return true;
    if (a == null || b == null) return false;
    return a.value?.toLowerCase() == b.value?.toLowerCase();
  }

  String _itemToString(AcceptableValue? item) {
    if (item == null) return '';
    return item.displayName ?? '';
  }

  List<AcceptableValue> _getSortedItems() {
    if (!widget.sortItems) {
      return widget.items;
    }

    return widget.items.sorted((itemA, itemB) {
      final a = _itemToString(itemA);
      final b = _itemToString(itemB);

      if (a.toLowerCase() == 'others') return 1;
      if (b.toLowerCase() == 'others') return -1;

      return a.trim().compareTo(b.trim());
    });
  }

  Future<AcceptableValue?> _openModal(BuildContext context, AcceptableValue? currentItem) async {
    if (_isModalOpen) {
      log('Modal is already open, returning null to prevent multiple modals.');
      return null;
    }

    if (!context.mounted || !widget.enabled || widget.loading) {
      return null;
    }

    _isModalOpen = true;

    try {
      await widget.onTap?.call();

      final items = _getSortedItems();

      final result = await navigationService.openBottomSheet<AcceptableValue>(
        ModalDropDownContentUi(
          items: items,
          autofocusSearchField: widget.autofocusSearchField,
          currentItem: currentItem,
          filterFn: widget.filterFn,
          headerTitle: widget.headerTitle,
          headerWidget: widget.headerWidget,
          maxHeight: widget.maxHeight,
          minHeight: widget.minHeight,
          itemBuilder: widget.itemBuilder,
          itemSpacing: widget.itemSpacing,
          showSearchField: widget.showSearchBox,
          searchFieldHintText: widget.searchFieldHintText,
          itemNetworkImagePlaceholder: widget.itemNetworkImagePlaceholder,
          itemBuilderLeading: widget.itemBuilderLeading,
          showItemRadioButton: widget.showItemRadioButton,
          itemAsString: _itemToString,
        ),
        routeName: '${Routes.modalDropdown}-${widget.name}',
      );

      return result;
    } catch (e) {
      return null;
    } finally {
      _isModalOpen = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FormBuilderField<AcceptableValue>(
      key: _fieldKey,
      name: widget.name,
      enabled: widget.enabled && !widget.loading,
      autovalidateMode: widget.autovalidateMode,
      valueTransformer: (item) {
        return widget.valueTransformer?.call(item);
      },
      validator: (item) {
        return widget.validator?.call(item);
      },
      builder: (field) {
        final hasFieldValue = field.value?.isNotEmpty ?? false;
        final itemAsString = !hasFieldValue
            ? widget.hintText ?? 'Select an option'
            : widget.capitalizeValue
            ? _itemToString(field.value).capitalize ?? ''
            : _itemToString(field.value);

        return TextFieldPlaceholderUi(
          enabled: widget.enabled && !widget.loading,
          isRequired: widget.isRequired,
          labelText: widget.labelText,
          helperText: widget.helperText ?? '',
          hasError: field.hasError,
          errorText: field.errorText,
          showHintState: !hasFieldValue,
          value: itemAsString,
          prefixImg: field.value?.logo,
          prefixWidget: hasFieldValue ? widget.valueLeading?.call(context, field.value) : null,
          suffixWidget: widget.loading
              ? const CircularProgressLoaderUi(
                  size: 20,
                )
              : widget.trailing,
          onTap: (widget.enabled && !widget.loading)
              ? () async {
                  if (widget.loading) return;

                  final result = await _openModal(context, field.value);

                  if (result != null && mounted) {
                    field.didChange(result);
                    widget.onChanged?.call(result);
                  }
                }
              : null,
        );
      },
    );
  }
}

class ModalDropDownContentUi extends StatefulWidget {
  const ModalDropDownContentUi({
    required this.items,
    required this.itemAsString,
    this.currentItem,
    this.maxHeight,
    this.minHeight,
    this.headerWidget,
    this.headerTitle,
    this.filterFn,
    this.showSearchField,
    this.searchFieldHintText,
    this.itemBuilder,
    this.sortItems = true,
    this.autofocusSearchField = true,
    this.itemSpacing = 8.0,
    this.capitalizeValue = true,
    this.itemBuilderLeading,
    this.itemNetworkImagePlaceholder,
    this.showItemRadioButton = true,
    super.key,
  });

  final List<AcceptableValue> items;
  final AcceptableValue? currentItem;
  final double itemSpacing;
  final double? maxHeight;
  final double? minHeight;
  final Widget? headerWidget;
  final String? headerTitle;
  final bool? showSearchField;
  final bool sortItems;
  final ItemAsString<AcceptableValue> itemAsString;
  final FilterFn<AcceptableValue>? filterFn;
  final ItemBuilder<AcceptableValue>? itemBuilder;
  final Widget Function(AcceptableValue item, {required bool isSelected})? itemBuilderLeading;
  final Widget? itemNetworkImagePlaceholder;
  final String? searchFieldHintText;
  final bool autofocusSearchField;
  final bool capitalizeValue;
  final bool showItemRadioButton;

  @override
  State<ModalDropDownContentUi> createState() => _ModalDropDownContentUiState();
}

class _ModalDropDownContentUiState extends State<ModalDropDownContentUi> {
  late TextEditingController _searchController;
  late ScrollController _scrollController;
  late ListController _listController;

  String query = '';
  Timer? localDebounce;

  bool get showSearch => widget.showSearchField ?? (widget.items.length > 5);

  List<AcceptableValue> get filteredItems => widget.items.where((item) {
    if (query.trim().isEmpty) {
      return true;
    }

    if (widget.filterFn != null) {
      return widget.filterFn!(item, query.trim());
    }

    final s = widget.itemAsString(item);
    return s.toLowerCase().contains(query.trim().toLowerCase());
  }).toList();

  @override
  void initState() {
    _scrollController = ScrollController();
    _listController = ListController();
    _searchController = TextEditingController();

    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        if (_scrollController.hasClients && widget.currentItem != null) {
          final index = filteredItems.indexWhere(
            (i) => _isSelected(i, widget.currentItem),
          );

          if (index >= 0) {
            _listController.jumpToItem(
              index: index,
              scrollController: _scrollController,
              alignment: 0.2,
            );
          }
        }
      } catch (e, s) {
        log(
          e.toString(),
          stackTrace: s,
        );
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    localDebounce?.cancel();
    super.dispose();
  }

  bool _isSelected(AcceptableValue item, AcceptableValue? current) {
    if (current == null) return false;
    return item.value?.toLowerCase() == current.value?.toLowerCase();
  }

  Widget _defaultItemBuilder(BuildContext context, AcceptableValue item, bool isSelected) {
    final label = widget.itemAsString(item);

    return RadioButtonUi(
      subtitle: label,
      imgUrl: item.logo,
      isSelected: isSelected,
      capitalizeValue: widget.capitalizeValue,
      leading: widget.itemBuilderLeading?.call(item, isSelected: isSelected),
      networkImagePlaceholder: widget.itemNetworkImagePlaceholder,
      radioLocation: widget.showItemRadioButton ? RadioLocation.trailing : RadioLocation.leading,
    );
  }

  void onSearchQueryChanged(String val) {
    localDebounce?.cancel();
    localDebounce = Timer(const Duration(milliseconds: 200), () {
      if (!mounted) return;

      final oldQueryVal = query.trim();

      setState(() {
        query = val.trim();
        if (_scrollController.hasClients && oldQueryVal != query && _scrollController.offset != 0.0) {
          _scrollController.jumpTo(0);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      maintainBottomViewPadding: true,
      child: ModalUi(
        enableScroll: false,
        maxHeight: widget.maxHeight ?? context.height * .8,
        minHeight: widget.minHeight ?? context.height * .4,
        horizontalPadding: 0,
        applyBottomViewPadding: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.headerWidget != null) ...[
              Padding(
                padding: AppStyles.pagePadding.r,
                child: widget.headerWidget,
              ),
              const Gap(8),
            ] else if (widget.headerTitle != null) ...[
              Padding(
                padding: AppStyles.pagePadding.r,
                child: TextUi(
                  widget.headerTitle!,
                  style: AppTypography.titleLarge,
                  color: context.contentPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Gap(16),
            ],
            if (showSearch) ...[
              const Gap(8),
              Padding(
                padding: AppStyles.pagePadding.r,
                child: SearchFieldUi(
                  controller: _searchController,
                  autofocus: widget.autofocusSearchField,
                  hintText: widget.searchFieldHintText ?? 'Type to search',
                  onChanged: onSearchQueryChanged,
                ),
              ),
              const Gap(8),
            ],
            if (filteredItems.isNotEmpty) ...[
              Flexible(
                child: Scrollbar(
                  thumbVisibility: true,
                  controller: _scrollController,
                  interactive: true,
                  child: Padding(
                    padding: AppStyles.pagePadding.r,
                    child: CustomScrollView(
                      controller: _scrollController,
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      slivers: [
                        const SliverToBoxAdapter(
                          child: Gap(8),
                        ),
                        SuperSliverList.builder(
                          listController: _listController,
                          itemCount: filteredItems.length,
                          itemBuilder: (context, index) {
                            final item = filteredItems[index];
                            final selected = _isSelected(item, widget.currentItem);

                            return Padding(
                              padding: widget.itemSpacing == 0
                                  ? EdgeInsets.zero
                                  : EdgeInsets.only(bottom: widget.itemSpacing).r,
                              child: ButtonPressAnimation.noShrink(
                                onTap: () {
                                  navigationService.goBack(result: item);
                                },
                                child:
                                    widget.itemBuilder?.call(context, item, false, selected) ??
                                    _defaultItemBuilder(context, item, selected),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
