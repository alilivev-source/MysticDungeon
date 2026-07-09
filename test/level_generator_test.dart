import 'package:flutter_test/flutter_test.dart';
import 'package:mystic_dungeon/game/level_generator.dart';

void main() {
  group('LevelGenerator', () {
    test('يولّد 100 مرحلة صالحة بدون أخطاء', () {
      for (var level = 1; level <= LevelGenerator.maxLevel; level++) {
        final data = LevelGenerator.generate(level);
        expect(data.rows, greaterThan(0));
        expect(data.cols, greaterThan(0));
        expect(data.grid.length, data.rows);
        expect(data.grid.first.length, data.cols);
        expect(data.enemies, isNotEmpty);
      }
    });

    test('صعوبة المرحلة 100 أعلى من المرحلة 1', () {
      final easy = LevelGenerator.generate(1);
      final hard = LevelGenerator.generate(100);

      expect(hard.enemies.length, greaterThan(easy.enemies.length));
      expect(hard.rows * hard.cols, greaterThan(easy.rows * easy.cols));
    });

    test('نقطة البداية دائمًا قابلة للمشي وليست جدارًا', () {
      for (var level = 1; level <= LevelGenerator.maxLevel; level += 7) {
        final data = LevelGenerator.generate(level);
        expect(data.grid[data.startRow][data.startCol], isNot(TileType.wall));
        expect(data.grid[data.exitRow][data.exitCol], TileType.exit);
      }
    });

    test('نفس رقم المرحلة يولّد نفس المتاهة دائمًا (بذرة ثابتة)', () {
      final a = LevelGenerator.generate(42);
      final b = LevelGenerator.generate(42);
      expect(a.grid, b.grid);
      expect(a.enemies.length, b.enemies.length);
    });

    test('مراحل الزعيم (كل 10 مراحل) تحتوي على وحش زعيم واحد على الأقل', () {
      for (final levelNumber in [10, 20, 50, 100]) {
        final data = LevelGenerator.generate(levelNumber);
        expect(data.isBossLevel, isTrue);
        expect(data.enemies.any((e) => e.isBoss), isTrue);
      }
    });

    test('المراحل غير المضاعفة لـ10 ليست مراحل زعيم', () {
      final data = LevelGenerator.generate(7);
      expect(data.isBossLevel, isFalse);
      expect(data.enemies.any((e) => e.isBoss), isFalse);
    });
  });
}
