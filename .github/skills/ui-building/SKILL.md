---
name: ui-building
description: 'Build UI pages and widgets in the Rovvo Flutter app. Use for: creating scrollable pages, form pages, list views, pages with bottom CTAs, any UI with text fields. Keywords: UI, page, screen, scroll, list, form, bottom bar, soft blur.'
argument-hint: 'Describe the UI to build'
---

# UI Building Skill

Build consistent, high-quality UI pages following Rovvo design patterns.

## When to Use

- Creating any new page/screen UI
- Building scrollable content pages
- Pages with bottom action buttons (CTAs)
- Pages with forms or text fields
- List views with pagination

## Core Patterns

### 1. Always Wrap with GestureDetector for Focus Dismissal

Every page should be wrapped with a `GestureDetector` to dismiss keyboard when tapping outside text fields:

```dart
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';

@override
Widget build(BuildContext context) {
  return GestureDetector(
    onTap: () => removePrimaryFocusFromUiElement(context),
    child: Scaffold(
      // ... rest of scaffold
    ),
  );
}
```

### 2. Use CustomScrollView with Slivers for Scrollable Pages

Always use `CustomScrollView` with `SliverList.builder` and `SliverToBoxAdapter` instead of `SingleChildScrollView` or `ListView`:

```dart
CustomScrollView(
  physics: const BouncingScrollPhysics(
    parent: AlwaysScrollableScrollPhysics(),
  ),
  slivers: [
    // For static content (headers, forms, etc.)
    SliverPadding(
      padding: AppStyles.pagePadding.r,
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Gap(24),
            const PageHeaderUi(
              title: 'Page Title',
              subtitle: 'Page subtitle description here.',
            ),
            const Gap(32),
            // More content...
          ],
        ),
      ),
    ),
    
    // For dynamic lists
    SliverPadding(
      padding: AppStyles.pagePadding.r,
      sliver: SliverList.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return ItemCard(item: item);
        },
      ),
    ),
    
    // Bottom spacing for bottom bar
    const SliverToBoxAdapter(
      child: Gap(100),
    ),
  ],
),
```

### 3. Apply SoftEdgeBlur When Using BottomAppBarUi

When a page has a `BottomAppBarUi`, wrap the body with `SoftEdgeBlur` for a smooth fade effect:

```dart
import 'package:soft_edge_blur/soft_edge_blur.dart';

body: SafeArea(
  child: SoftEdgeBlur(
    edges: [
      EdgeBlur(
        type: EdgeType.bottomEdge,
        size: 60.r,
        sigma: 20,
        tintColor: context.theme.scaffoldBackgroundColor,
        controlPoints: [
          ControlPoint(
            position: 0.05,
            type: ControlPointType.visible,
          ),
          ControlPoint(
            position: 1,
            type: ControlPointType.transparent,
          ),
        ],
      ),
    ],
    child: CustomScrollView(
      // ... slivers
    ),
  ),
),
```

### 4. Always Use BottomAppBarUi for Bottom Navigation

Use `BottomAppBarUi` for any bottom action buttons:

```dart
bottomNavigationBar: BottomAppBarUi(
  children: [
    ButtonUi.primary(
      text: 'Continue',
      onPressed: controller.submit,
    ),
  ],
),
```

## Complete Page Template

Here's the complete pattern for a scrollable page with bottom CTA:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:soft_edge_blur/soft_edge_blur.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class {PageName}Ui extends StatefulWidget {
  const {PageName}Ui({super.key});

  @override
  State<{PageName}Ui> createState() => _{PageName}UiState();
}

class _{PageName}UiState extends State<{PageName}Ui> {
  late {PageName}Controller controller;

  @override
  void initState() {
    controller = Get.put({PageName}Controller());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<{PageName}Controller>(force: true);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Scaffold(
        appBar: const AppBarWithBackwardsCompatibility(),
        body: SafeArea(
          child: SoftEdgeBlur(
            edges: [
              EdgeBlur(
                type: EdgeType.bottomEdge,
                size: 60.r,
                sigma: 20,
                tintColor: context.theme.scaffoldBackgroundColor,
                controlPoints: [
                  ControlPoint(
                    position: 0.05,
                    type: ControlPointType.visible,
                  ),
                  ControlPoint(
                    position: 1,
                    type: ControlPointType.transparent,
                  ),
                ],
              ),
            ],
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                SliverPadding(
                  padding: AppStyles.pagePadding.r,
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Gap(24),
                        const PageHeaderUi(
                          title: 'Page Title',
                          subtitle: 'Description of what this page does.',
                        ),
                        const Gap(32),
                        // Page content here
                      ],
                    ),
                  ),
                ),
                // Add more slivers as needed
                const SliverToBoxAdapter(
                  child: Gap(100),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomAppBarUi(
          children: [
            ButtonUi.primary(
              text: 'Action',
              onPressed: controller.submit,
            ),
          ],
        ),
      ),
    );
  }
}
```

## Page Without Bottom Bar

If the page has no bottom CTA, skip the `SoftEdgeBlur` wrapper:

```dart
@override
Widget build(BuildContext context) {
  return GestureDetector(
    onTap: () => removePrimaryFocusFromUiElement(context),
    child: Scaffold(
      appBar: const AppBarWithBackwardsCompatibility(),
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            // ... slivers
          ],
        ),
      ),
    ),
  );
}
```

## Required Imports

```dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:soft_edge_blur/soft_edge_blur.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';
```

## Checklist

- [ ] Page wrapped with `GestureDetector` for focus dismissal
- [ ] Using `CustomScrollView` with slivers (not `SingleChildScrollView`)
- [ ] Static content in `SliverToBoxAdapter`
- [ ] Dynamic lists in `SliverList.builder`
- [ ] `SoftEdgeBlur` applied when using `BottomAppBarUi`
- [ ] Bottom spacing (Gap 100) added before end of slivers
- [ ] `BouncingScrollPhysics` with `AlwaysScrollableScrollPhysics` parent
- [ ] `SafeArea` wrapping the body content
- [ ] Hide `ContextExtensionss` from GetX import if needed: `import 'package:get/get.dart' hide ContextExtensionss;`
