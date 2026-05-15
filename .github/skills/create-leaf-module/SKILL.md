---
name: create-leaf-module
description: 'Create new leaf modules (pages/screens) in the Rovvo Flutter app. Use for: adding new pages, creating feature modules, setting up routes, navigation setup, creating controllers and presentation layers. Keywords: new page, new screen, create module, add route, navigation.'
argument-hint: 'Module name and parent folder, e.g. "support" in "profile/"'
---

# Create Leaf Module Skill

Create new leaf modules (pages/screens) following the established Rovvo architecture.

## When to Use

- Adding a new page/screen to the app
- Creating a feature module with controller + presentation
- Setting up a new route with navigation
- Duplicating patterns from existing modules

## Module Structure

Each leaf module follows this structure:

```
lib/src/modules/{parent}/{module_name}/
├── controller/
│   └── {module_name}.controller.dart
├── presentation/
│   ├── {module_name}.ui.dart
│   └── widgets/
│       └── form.ui.dart (optional)
```

## Procedure

### 1. Create Controller

**File:** `controller/{module_name}.controller.dart`

```dart
import 'package:get/get.dart';
import 'package:rovvo/src/domain/services/services.dart';

class {ModuleName}Controller extends GetxController {
  // State and logic here
}
```

**With form validation and API calls:**

```dart
import 'dart:async' show Future;
import 'dart:developer' show log;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/services/services.dart';

class {ModuleName}Controller extends GetxController with UserDataMixin, ViewStateMixin {
  late GlobalKey<FormState> formKey;
  late TextEditingController fieldController;
  late FocusNode fieldFocus;

  @override
  void onInit() {
    formKey = GlobalKey<FormState>(debugLabel: '{ModuleName}');
    fieldController = TextEditingController();
    fieldFocus = FocusNode();
    super.onInit();
  }

  @override
  void onClose() {
    fieldController.dispose();
    fieldFocus.dispose();
    super.onClose();
  }

  bool get isButtonDisabled => fieldController.text.trim().isEmpty;

  Future<void> submit() async {
    try {
      formKey.currentState?.save();
      if (!(formKey.currentState?.validate() ?? false)) return;

      viewState = ViewState.busy;

      // TODO(dev): Implement API call
      await Future<void>.delayed(const Duration(seconds: 1));

      navigationService.goBack();
    } on CustomException catch (e, s) {
      log(e.message, stackTrace: s);
    } finally {
      viewState = ViewState.idle;
    }
  }
}
```

### 2. Create Presentation UI

**File:** `presentation/{module_name}.ui.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/modules/{parent}/{module_name}/controller/{module_name}.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class {ModuleName}Ui extends StatefulWidget {
  const {ModuleName}Ui({super.key});

  @override
  State<{ModuleName}Ui> createState() => _{ModuleName}UiState();
}

class _{ModuleName}UiState extends State<{ModuleName}Ui> {
  late {ModuleName}Controller controller;

  @override
  void initState() {
    controller = Get.put({ModuleName}Controller());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<{ModuleName}Controller>(force: true);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithBackwardsCompatibility(
        titleWidget: TextUi.bodyLarge(
          'Page Title',
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: AppStyles.pagePadding.r,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Gap(24),
              // Content here
            ],
          ),
        ),
      ),
    );
  }
}
```

### 3. Create Form Widget (if needed)

**File:** `presentation/widgets/form.ui.dart`

```dart
import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart' show FormBuilderValidators;
import 'package:get/get.dart';
import 'package:rovvo/src/modules/{parent}/{module_name}/controller/{module_name}.controller.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class {ModuleName}FormUi extends GetView<{ModuleName}Controller> {
  const {ModuleName}FormUi({super.key});

  @override
  {ModuleName}Controller get controller => Get.find<{ModuleName}Controller>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Form(
        key: controller.formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFieldUi(
              labelText: 'Field Label',
              hintText: 'e.g. Example hint',
              controller: controller.fieldController,
              focusNode: controller.fieldFocus,
              validator: FormBuilderValidators.required(
                errorText: 'This field is required',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

### 4. Add Route

**File:** `lib/src/routing/app_routes.dart`

Add under the appropriate section:

```dart
// Profile
static const {moduleName} = '$profile/{module-name}';
```

Route naming conventions:
- Use camelCase for the constant: `editPersonalDetails`
- Use kebab-case for the path: `'$profile/edit-personal-details'`

### 5. Add Page Mapping

**File:** `lib/src/routing/app_pages.dart`

Add before the closing `];`:

```dart
rovvoMainPage(
  name: Routes.{moduleName},
  page: () => const {ModuleName}Ui(),
),
```

### 6. Add Export

**File:** `lib/src/presentation/views.dart`

Add the export (keep alphabetically sorted by path):

```dart
export 'package:rovvo/src/modules/{parent}/{module_name}/presentation/{module_name}.ui.dart';
```

### 7. Wire Up Navigation

In the parent controller, add the navigation method:

```dart
void open{ModuleName}Page() {
  navigationService.navigateTo(Routes.{moduleName});
}
```

## Common Widgets Reference

### NavSectionUi with ListItemUi

```dart
NavSectionUi(
  title: 'Section Title',
  items: [
    ListItemUi(
      title: 'Item title',
      subtitle: 'Optional subtitle',
      icon: AppIcons.iconName,
      showArrowIcon: true,
      showBorder: true, // false for last item
      onTap: () {},
      trailing: Widget(), // optional trailing widget
    ),
  ],
),
```

### Button with Loading State

```dart
ListenableBuilder(
  listenable: Listenable.merge([
    controller.fieldController,
  ]),
  builder: (_, _) {
    return Obx(
      () => ButtonUi.primary(
        text: 'Submit',
        loading: controller.viewState == ViewState.busy,
        onPressed: controller.isButtonDisabled ? null : controller.submit,
      ),
    );
  },
),
```

## Available Icons

Reference `lib/src/presentation/resources/icons.res.dart` for available icons:
- `AppIcons.leftArrow`, `AppIcons.rightArrow`, `AppIcons.close`
- `AppIcons.user`, `AppIcons.editUser`, `AppIcons.userGroup`
- `AppIcons.lock`, `AppIcons.passcode`, `AppIcons.shieldTick`
- `AppIcons.cards`, `AppIcons.swap`, `AppIcons.dollarCurrencyCircle`
- `AppIcons.sliders`, `AppIcons.speedometer`, `AppIcons.scales`
- `AppIcons.headPhones`, `AppIcons.hearts`, `AppIcons.trash`, `AppIcons.edit`

## Checklist

- [ ] Controller created with proper lifecycle (onInit/onClose)
- [ ] Presentation UI with StatefulWidget pattern
- [ ] Get.put in initState, Get.delete in dispose
- [ ] Route added to app_routes.dart
- [ ] Page added to app_pages.dart
- [ ] Export added to views.dart
- [ ] Navigation wired up in parent controller
- [ ] No compile errors
