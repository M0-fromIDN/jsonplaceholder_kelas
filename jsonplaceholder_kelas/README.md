# jsonplaceholder_kelas

Flutter app for the JSONPlaceholder API: Posts, Comments, Albums, Photos, Todos, Users.

## Run
1. Put this folder where you want the project, then generate platform folders:
   `flutter create .`   (keeps lib/ and pubspec.yaml)
2. `flutter pub get`
3. `flutter run -d chrome`

Or copy only `lib/` and the `http` dependency into your existing project.

## Structure
- `lib/model/` one class per resource (`Posts`, `Comments`, `Albums`, `Photos`, `Todos`, `Users`)
- `lib/service/api_service.dart` all `fetchXxx()` calls (generic `_fetchList`)
- `lib/widget/async_data_view.dart` reusable loading / error (Coba Lagi) / empty / success (+ pull to refresh)
- `lib/widget/*_widget.dart` the list item card for each resource
- `lib/pages/tabs/*_tab.dart` one tab per resource
- `lib/pages/home_pages.dart` TabBar + TabBarView
