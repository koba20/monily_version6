---
name: text-translations
description: 'Add or update localized strings in the Rovvo Flutter app. Use for: adding new UI text, labels, messages, button text, error messages, titles, descriptions. Creates ARB entries and context extension getters.'
argument-hint: 'English text to translate, e.g. "Welcome to our amazing app"'
---

# Text Translations Skill

Add localized strings to the Rovvo app following the established l10n pattern.

## When to Use

- Adding new user-facing text (labels, titles, descriptions, button text)
- Creating error messages or validation text
- Adding parameterized strings with dynamic values
- Before using any hardcoded string in UI code

## Procedure

### 1. Check for Existing String

Before creating, search for existing strings that might work:

```
grep -i "<keyword>" lib/src/domain/extensions/context.extensions.dart
```

If a suitable string exists, use it via `context.existingKey`.

### 2. Generate Key Name

**ALWAYS** derive the key from the **first 6 words** of the English text, converted to **lowerCamelCase**:

| English Text | Key |
|--------------|-----|
| "Continue" | `continueText` |
| "Submit" | `submitText` |
| "Cancel" | `cancelText` |
| "Welcome to our amazing app" | `welcomeToOurAmazingApp` |
| "Your password has been reset successfully" | `yourPasswordHasBeenResetSuccessfully` |
| "Enter your email address" | `enterYourEmailAddress` |
| "Are you sure you want to delete this item?" | `areYouSureYouWant` |
| "Transfer {amount} to {recipient}" | `transferAmountToRecipient` |

**Rules for key generation:**
- **Single word (keyword):** Add `Text` suffix → `continueText`, `submitText`, `cancelText`
- Take first 6 words (or fewer if text is shorter)
- Strip punctuation and special characters
- Convert to lowerCamelCase
- Ignore placeholders like `{name}` when counting words
- If result is under 3 words, use all words

### 3. Add String to ALL ARB Files

Add entries to **ALL 5** locale files in `assets/translations/`:

**intl_en.arb** (English — source):
```json
"welcomeToOurAmazingApp": "Welcome to our amazing app",
"@welcomeToOurAmazingApp": {},
```

**intl_es.arb** (Spanish):
```json
"welcomeToOurAmazingApp": "Bienvenido a nuestra increíble aplicación",
"@welcomeToOurAmazingApp": {},
```

**intl_fr.arb** (French):
```json
"welcomeToOurAmazingApp": "Bienvenue sur notre incroyable application",
"@welcomeToOurAmazingApp": {},
```

**intl_pt.arb** (Portuguese):
```json
"welcomeToOurAmazingApp": "Bem-vindo ao nosso incrível aplicativo",
"@welcomeToOurAmazingApp": {},
```

**intl_sw.arb** (Swahili):
```json
"welcomeToOurAmazingApp": "Karibu kwenye programu yetu ya kushangaza",
"@welcomeToOurAmazingApp": {},
```

**Parameterized string (all files):**
```json
"transferAmountToRecipient": "Transfer {amount} to {recipient}",
"@transferAmountToRecipient": {
  "placeholders": {
    "amount": {},
    "recipient": {}
  }
},
```

### 4. Add Context Extension Getter

Add to `lib/src/domain/extensions/context.extensions.dart`:

**Simple string:**
```dart
String get welcomeToOurAmazingApp => l10N.welcomeToOurAmazingApp;
```

**Parameterized string:**
```dart
String transferAmountToRecipient(String amount, String recipient) => 
    l10N.transferAmountToRecipient(amount, recipient);
```

### 5. Generate Localization Files

Run:
```bash
make localize
```

### 6. Verify No Errors

After running `make localize`, check for compile errors:
```bash
dart analyze lib/src/domain/extensions/context.extensions.dart
```

If there are errors in the generated `Rovvo_local.dart`, the ARB syntax may be invalid. Check for:
- Missing commas between entries
- Unmatched braces in placeholders
- Invalid JSON syntax

### 7. Use in UI Code

**In UI files (with BuildContext):**
```dart
// Simple
Text(context.welcomeToOurAmazingApp)

// Parameterized
Text(context.transferAmountToRecipient('₦5,000', 'John Doe'))
```

**In controllers (without BuildContext):**
```dart
// Use navigationService.navigationContext
showToast(navigationService.navigationContext.welcomeToOurAmazingApp);
showFlushBar(message: navigationService.navigationContext.errorMessage);
```

### 8. Ensure Required Imports

**For UI files using `context.xxx`:**
```dart
import 'package:rovvo/src/domain/extensions/context.extensions.dart';
```

**For controllers using `navigationService.navigationContext.xxx`:**
```dart
import 'package:rovvo/src/domain/extensions/context.extensions.dart';
import 'package:rovvo/src/domain/services/services.dart';
```

Both imports are required — `services.dart` provides `navigationService`, and `context.extensions.dart` provides the extension methods on `BuildContext?`.

If the file already has these imports, no action needed.

## ARB Files Reference

| File | Language | Code |
|------|----------|------|
| `intl_en.arb` | English | en |
| `intl_es.arb` | Spanish | es |
| `intl_fr.arb` | French | fr |
| `intl_pt.arb` | Portuguese | pt |
| `intl_sw.arb` | Swahili | sw |

## Key Files

| Purpose | Path |
|---------|------|
| English strings | `assets/translations/intl_en.arb` |
| Spanish strings | `assets/translations/intl_es.arb` |
| French strings | `assets/translations/intl_fr.arb` |
| Portuguese strings | `assets/translations/intl_pt.arb` |
| Swahili strings | `assets/translations/intl_sw.arb` |
| Context getters | `lib/src/domain/extensions/context.extensions.dart` |
| L10n config | `l10n.yaml` |
| Generated code | `lib/generated/l10n/Rovvo_local.dart` |

## Rules

- **ALWAYS** derive key from first 6 words of English text in lowerCamelCase
- **ALWAYS** add translations to ALL 5 ARB files (en, es, fr, pt, sw)
- **NEVER** hardcode user-facing strings in UI code
- **ALWAYS** use `context.xxx` for localized text
- **ALWAYS** check existing strings before creating new ones
- Keep strings atomic — avoid embedding multiple sentences
- Use parameters for dynamic content, not string concatenation
- Placeholders must be identical across all locale files

## Common Mistakes

❌ **Wrong:** Creating duplicate strings
✅ **Right:** Search `context.extensions.dart` first

❌ **Wrong:** Only adding to `intl_en.arb`
✅ **Right:** Add to ALL 5 ARB files (en, es, fr, pt, sw)

❌ **Wrong:** Using arbitrary key names
✅ **Right:** Use first 6 words in lowerCamelCase

❌ **Wrong:** Hardcoding in UI: `Text('Welcome')`
✅ **Right:** Using localization: `Text(context.welcomeToOurAmazingApp)`

❌ **Wrong:** String concatenation: `'Hello ' + name`
✅ **Right:** Parameterized: `context.helloName(name)`

❌ **Wrong:** Missing import for `context.extensions.dart` in UI files
✅ **Right:** Add `import 'package:rovvo/src/domain/extensions/context.extensions.dart';`

❌ **Wrong:** Missing import for `services.dart` when using `navigationService.navigationContext`
✅ **Right:** Add both `context.extensions.dart` AND `services.dart` imports

❌ **Wrong:** Forgetting `@key` metadata in ARB
✅ **Right:** Always include `"@myKey": {}` after each string

❌ **Wrong:** Forgetting to run `make localize`
✅ **Right:** Generate code after adding strings

❌ **Wrong:** Different placeholders across locales
✅ **Right:** Same `{placeholder}` names in all 5 files

❌ **Wrong:** Not verifying for errors after `make localize`
✅ **Right:** Run `dart analyze` to catch import/syntax errors

❌ **Wrong:** Forgetting `@key` metadata in ARB
✅ **Right:** Always include `"@myKey": {}` after each string

❌ **Wrong:** Forgetting to run `make localize`
✅ **Right:** Generate code after adding strings

❌ **Wrong:** Different placeholders across locales
✅ **Right:** Same `{placeholder}` names in all 5 files
