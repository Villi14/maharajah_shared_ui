import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/logic/platform_support.dart';
import 'package:maharajah_shared_ui/model/app_constants.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'uses wide layout at the tablet landscape baseline',
    (tester) async {
      late bool wideLayout;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(
            size: Size(
              AppConstants.wideLayoutMinWidth,
              AppConstants.wideLayoutMinHeight,
            ),
          ),
          child: Builder(
            builder: (context) {
              wideLayout = useWideLayout(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(wideLayout, isTrue);
    },
    variant: const TargetPlatformVariant(<TargetPlatform>{TargetPlatform.iOS}),
  );

  testWidgets(
    'keeps wide layout when Android system bars reduce landscape height',
    (tester) async {
      late bool wideLayout;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(size: Size(950, 552)),
          child: Builder(
            builder: (context) {
              wideLayout = useWideLayout(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(wideLayout, isTrue);
    },
    variant: const TargetPlatformVariant(<TargetPlatform>{
      TargetPlatform.android,
    }),
  );

  testWidgets(
    'keeps wide layout on Android tablet when system bars reduce width',
    (tester) async {
      late bool wideLayout;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(size: Size(920, 540)),
          child: Builder(
            builder: (context) {
              wideLayout = useWideLayout(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(wideLayout, isTrue);
    },
    variant: const TargetPlatformVariant(<TargetPlatform>{
      TargetPlatform.android,
    }),
  );

  testWidgets(
    'uses wide layout on Android tablet emulator logical size',
    (tester) async {
      late bool wideLayout;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(size: Size(640, 352)),
          child: Builder(
            builder: (context) {
              wideLayout = useWideLayout(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(wideLayout, isTrue);
    },
    variant: const TargetPlatformVariant(<TargetPlatform>{
      TargetPlatform.android,
    }),
  );

  testWidgets(
    'keeps phone-sized Android landscape viewports on compact layout',
    (tester) async {
      late bool wideLayout;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(size: Size(599, 352)),
          child: Builder(
            builder: (context) {
              wideLayout = useWideLayout(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(wideLayout, isFalse);
    },
    variant: const TargetPlatformVariant(<TargetPlatform>{
      TargetPlatform.android,
    }),
  );

  testWidgets(
    'keeps phone-sized landscape viewports on compact layout',
    (tester) async {
      late bool wideLayout;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(size: Size(844, 390)),
          child: Builder(
            builder: (context) {
              wideLayout = useWideLayout(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(wideLayout, isFalse);
    },
    variant: const TargetPlatformVariant(<TargetPlatform>{TargetPlatform.iOS}),
  );

  testWidgets(
    'keeps tall iPhone portrait on compact layout (long edge >= wide min)',
    (tester) async {
      late bool wideLayout;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(size: Size(440, 956)),
          child: Builder(
            builder: (context) {
              wideLayout = useWideLayout(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(wideLayout, isFalse);
    },
    variant: const TargetPlatformVariant(<TargetPlatform>{TargetPlatform.iOS}),
  );
}
