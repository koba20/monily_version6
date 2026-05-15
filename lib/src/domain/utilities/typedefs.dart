//
// ignore_for_file: avoid_positional_boolean_parameters
import 'package:flutter/material.dart';

typedef JSON = Map<String, dynamic>;
typedef QueryParams = Map<String, String>;
typedef RouteBuilder = Widget Function(BuildContext);
typedef ItemBuilder<T> = Widget Function(BuildContext context, T item, bool isDisabled, bool isSelected);
typedef CompareFn<T> = bool Function(T? a, T? b);
typedef FilterFn<T> = bool Function(T item, String filter);
typedef AsyncItemsLoader<T> = Future<List<T>> Function(String query);
typedef ItemAsString<T> = String Function(T? item);
