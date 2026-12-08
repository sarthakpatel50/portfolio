# Sarthak Patel · Flutter portfolio migration

This is an overlay for `sarthakpatel50/portfolio`, not a replacement repository.
Keep the existing root `index.html` and `_config.yml` in place as the rollback.
The new pages and interactions are Flutter widgets; the HTML in `web/` only
boots the app and supplies metadata and a basic loading/contact fallback.

## Run locally

Use Flutter 3.50.2 (the same stable SDK as the workflow).

```sh
cd flutter_portfolio
flutter pub get
flutter run -d chrome
```

Run `flutter analyze` and `flutter test` before pushing. Keep portfolio content
in `flutter_portfolio/lib/content.dart`.

## Review and publish

1. In the pull request, check that **Flutter portfolio** passes. Mark it ready
   for review and merge when you are ready. Merging does not deploy the site.
2. In **Settings → Pages**, record the existing publishing branch and folder
   so you can roll back, then set **Source** to **GitHub Actions**.
3. In **Actions → Flutter portfolio**, select **Run workflow**, choose **main**,
   check **publish**, and run. Leaving **publish** unchecked builds without
   deploying. Changes to the source do not publish until you run this workflow.
4. Open https://sarthakpatel50.github.io/portfolio/. Check the project filters,
   project details, mobile navigation, and the Email me and LinkedIn links.

The release build uses `--base-href /portfolio/` for the existing project URL.
The old URL ending in `/sarthakpatel/` is not the deployment target.

## Roll back

Restore the previous branch and folder under **Settings → Pages**. If your
branch-source site does not redeploy automatically, trigger a normal Pages
build from that publishing branch. The HTML files were not changed by this
migration.
