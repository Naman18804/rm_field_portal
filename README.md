# RM Field Portal

Stage 1 Foundations Deliverable — a responsive 4-screen Flutter mobile application built with centralized design tokens (`AppTheme`), reusable widget composition, zero viewport overflow errors (`360×640` & `412×915`), and clean Git feature-branch workflows.

## Screens

1. **LoginScreen** — Brand header, Employee ID & password inputs with visibility toggle, session options, primary CTA, and keyboard-safe scroll layout.
2. **DashboardScreen** — Custom corporate navy AppBar with unread notification dot, overlapping KPI summary strip, Quick Actions tiles, Today's Follow-ups list, and bottom navigation bar.
3. **CustomerListScreen** — Searchable customer directory with horizontal `ChoiceChip` filters and structured customer lead cards.
4. **CustomerDetailScreen** — Profile hero card with quick-contact actions, `DefaultTabController` (`Overview` & `Activity Log` timeline), and sticky bottom action bar.

## Architecture & Directory Structure

```text
lib/
├── core/
│   └── theme/          # Centralized AppColors, AppSpacing, AppTextStyles, AppTheme
├── models/             # Customer, FollowUpTask, ActivityLogItem, and static mock data
├── screens/            # LoginScreen, DashboardScreen, CustomerListScreen, CustomerDetailScreen
├── widgets/            # Reusable KPI cards, status badges, customer list cards, action tiles
└── main.dart
```

## Verification

```bash
flutter pub get
flutter analyze
flutter test
```
