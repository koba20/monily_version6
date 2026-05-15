---
name: theme-colors
description: 'Rovvo color theme system. Use for: adding new colors, theming UI components, fixing light/dark mode issues, using semantic colors, accessing utility colors. Keywords: color, theme, dark mode, light mode, AppColors, AppTheme, utility colors.'
---

# Rovvo Color Theme System

## When to Use

- Adding new semantic or utility colors
- Theming UI components with proper light/dark mode support
- Fixing colors that don't work across theme modes
- Understanding which color to use for a given purpose

## Color Architecture

### 1. Primitive Colors (`colors.res.dart`)

Static color constants in `AppColors`. These are raw color values, NOT theme-aware.

**Location**: `lib/src/presentation/resources/colors.res.dart`

```dart
// DO NOT use directly in UI - use theme colors instead
AppColors.blue500  // Static, won't adapt to dark mode
```

**Available color families**:
- `brand50` - `brand900`
- `neutral50` - `neutral950`
- `blue100` - `blue900`
- `purple100` - `purple900`
- `violet100` - `violet900`
- `red100` - `red900`
- `pink100` - `pink900`
- `orange100` - `orange900`
- `yellow100` - `yellow900`
- `green100` - `green900`
- `teal100` - `teal900`
- `cyan100` - `cyan900`

### 2. Semantic Theme Colors (`app.theme.dart`)

Theme-aware colors accessed via `context.<propertyName>`. These automatically adapt to light/dark mode.

**Location**: `lib/src/presentation/themes/app.theme.dart`

**Access pattern**:
```dart
context.contentPrimary      // Text color
context.backgroundPrimary   // Background color
context.borderBrand         // Border color
```

**Categories**:

| Category | Properties | Purpose |
|----------|------------|---------|
| Content | `contentPrimary`, `contentSecondary`, `contentTertiary`, `contentBrand`, `contentInfo`, `contentNegative`, `contentPositive`, `contentNotice` | Text and icons |
| Background | `backgroundPrimary`, `backgroundHover`, `backgroundSelected`, `backgroundBrand`, `backgroundInfoSubtle`, `backgroundNegativeSubtle`, `backgroundPositiveSubtle` | Surface colors |
| Border | `borderPrimary`, `borderSecondary`, `borderTertiary`, `borderBrand`, `borderInfo`, `borderNegative`, `borderPositive`, `borderNotice` | Border colors |
| Surface | `surfaceL0` - `surfaceL6` | Elevation layers |

### 3. Utility Colors (Theme-Aware)

Full color palette accessible via theme, with automatic dark mode inversion.

**Access pattern**:
```dart
context.utilityBlue500
context.utilityOrange300
context.utilityGreen700
```

**Available utilities** (100-900 for each):
- `utilityBlue`
- `utilityPurple`
- `utilityViolet`
- `utilityRed`
- `utilityPink`
- `utilityOrange`
- `utilityYellow`
- `utilityGreen`
- `utilityTeal`
- `utilityCyan`
- `utilityGray` (maps to neutral colors)
- `utilityBrand` (maps to brand colors)

**Dark mode behavior**: Scale is inverted (100↔900, 200↔800) so colors remain readable on dark backgrounds.

## Procedures

### Adding a New Semantic Color

1. Add the property to `AppTheme` constructor
2. Add light theme value in `AppTheme.light()`
3. Add dark theme value in `AppTheme.dark()` (consider inversion)
4. Add `@override final Color <name>;` field
5. Run `make generate`

### Using Colors in Widgets

```dart
// CORRECT - Theme-aware
Container(
  color: context.backgroundPrimary,
  child: Text(
    'Hello',
    style: TextStyle(color: context.contentPrimary),
  ),
)

// INCORRECT - Won't adapt to dark mode
Container(
  color: AppColors.white,  // ❌ Static color
)
```

### Checking Dark Mode

```dart
if (context.isDarkMode) {
  // Dark mode specific logic
}
```

### Color Selection Guide

| Use Case | Color Property |
|----------|----------------|
| Primary text | `context.contentPrimary` |
| Secondary/muted text | `context.contentSecondary` |
| Brand accent | `context.contentBrand` |
| Error text/icon | `context.contentNegative` |
| Success text/icon | `context.contentPositive` |
| Warning text/icon | `context.contentNotice` |
| Info text/icon | `context.contentInfo` |
| Main background | `context.backgroundPrimary` |
| Card/elevated surface | `context.surfaceL1` - `context.surfaceL6` |
| Subtle status bg | `context.backgroundInfoSubtle`, `context.backgroundNegativeSubtle`, etc. |
| Standard border | `context.borderTertiary` |
| Emphasis border | `context.borderBrand` |

## Files

- [colors.res.dart](lib/src/presentation/resources/colors.res.dart) - Primitive color constants
- [app.theme.dart](lib/src/presentation/themes/app.theme.dart) - Theme extension with semantic colors
- [app.theme.tailor.dart](lib/src/presentation/themes/app.theme.tailor.dart) - Generated theme mixin
