import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:monster_hunter_flame/main.dart';
import 'package:monster_hunter_flame/state/game_state.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => GameState(),
        child: const MonsterHunterApp(),
      ),
    );

    // Verify that the Village Hub text is present.
    expect(find.text('Village Hub'), findsOneWidget);
  });
}
