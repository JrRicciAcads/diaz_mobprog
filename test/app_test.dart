import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:diaz_mobprog/screens/home_screen.dart';
import 'package:diaz_mobprog/screens/newsfeed_screen.dart';
import 'package:diaz_mobprog/screens/notification_screen.dart';
import 'package:diaz_mobprog/widgets/post_card.dart';

Widget _testApp(Widget child) {
  return ScreenUtilInit(
    designSize: const Size(412, 715),
    builder: (context, _) => MaterialApp(home: child),
  );
}

void main() {
  testWidgets('newsfeed card shows its assigned image and like count', (
    tester,
  ) async {
    await tester.pumpWidget(
      _testApp(
        const PostCard(
          userName: 'Sample User',
          postContent: 'Sample post',
          date: 'Today',
          numOfLikes: 42,
          hasImage: true,
        ),
      ),
    );

    expect(find.text('42'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('newsfeed card omits an image when none is assigned', (
    tester,
  ) async {
    await tester.pumpWidget(
      _testApp(
        const PostCard(
          userName: 'Sample User',
          postContent: 'Sample post',
          date: 'Today',
          numOfLikes: 0,
          hasImage: false,
        ),
      ),
    );

    expect(find.byType(Image), findsNothing);
  });

  testWidgets('newsfeed list contains 10 sample posts', (tester) async {
    await tester.pumpWidget(_testApp(const NewsfeedScreen()));

    final listView = tester.widget<ListView>(find.byType(ListView));
    expect(
      listView.childrenDelegate,
      isA<SliverChildBuilderDelegate>().having(
        (delegate) => delegate.childCount,
        'childCount',
        10,
      ),
    );
  });

  testWidgets('notification list contains 20 sample notifications', (
    tester,
  ) async {
    await tester.pumpWidget(_testApp(const NotificationScreen()));

    final listView = tester.widget<ListView>(find.byType(ListView));
    expect(
      listView.childrenDelegate,
      isA<SliverChildBuilderDelegate>().having(
        (delegate) => delegate.childCount,
        'childCount',
        20,
      ),
    );
  });

  testWidgets('app bar title follows the selected navigation tab', (
    tester,
  ) async {
    await tester.pumpWidget(_testApp(const HomeScreen()));
    await tester.pumpAndSettle();

    expect(find.text('FaceBOOK'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.byIcon(Icons.notifications),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.text('Notifications'),
      ),
      findsOneWidget,
    );

    await tester.tap(
      find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.byIcon(Icons.person),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.text('VIN GASOLINE'),
      ),
      findsOneWidget,
    );
  });
}
