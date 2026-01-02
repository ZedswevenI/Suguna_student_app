# Common Text Widgets

This directory contains reusable text widgets for consistent styling across the app.

## AppText

A common text widget with predefined styles that use the app's color scheme.

### Usage Examples

```dart
// Basic usage with default style (bodyMedium)
AppText('Hello World')

// Using convenience constructors
AppText.headlineLarge('Title')
AppText.headlineMedium('Subtitle')
AppText.titleLarge('Section Title')
AppText.titleMedium('Card Title')
AppText.bodyLarge('Body text')
AppText.bodyMedium('Regular text')
AppText.bodySmall('Small text')
AppText.label('Label text')
AppText.caption('Caption text')

// With custom properties
AppText(
  'Custom text',
  style: AppTextStyle.titleMedium,
  color: AppColors.accent,
  textAlign: TextAlign.center,
  maxLines: 2,
)

// With custom color
AppText.headlineMedium(
  'Colored Title',
  color: AppColors.accent,
)
```

## AppRichText

For text with multiple styled parts.

### Usage Example

```dart
AppRichText(
  textAlign: TextAlign.center,
  spans: [
    AppTextSpan(
      text: 'my',
      style: AppTextStyle.headlineMedium,
      color: AppColors.textPrimary,
    ),
    AppTextSpan(
      text: 'PROFILE',
      style: AppTextStyle.headlineMedium,
      color: AppColors.accent,
    ),
  ],
)
```

## Available Text Styles

- `headlineLarge` - 32px, bold
- `headlineMedium` - 28px, bold
- `headlineSmall` - 24px, bold
- `titleLarge` - 22px, semi-bold
- `titleMedium` - 18px, semi-bold
- `titleSmall` - 16px, semi-bold
- `bodyLarge` - 16px, normal
- `bodyMedium` - 14px, normal (default)
- `bodySmall` - 12px, normal
- `labelLarge` - 14px, medium weight
- `labelMedium` - 12px, medium weight
- `labelSmall` - 10px, medium weight
- `caption` - 12px, normal, secondary color
- `overline` - 10px, medium weight, uppercase

All styles automatically use colors from `AppColors` for consistency.

