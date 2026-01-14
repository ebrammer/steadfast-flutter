import 'package:flutter_test/flutter_test.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:steadfast_flutter/ui/theme/icons/phosphor_mapping.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon_token.dart';

void main() {
  group('Phosphor Icon Mapping', () {
    test('resolves heart icon with regular style', () {
      final resolution = resolvePhosphorIcon(IconToken.stateFavorite);
      expect(resolution, isNotNull);
      expect(resolution!.iconData, isNotNull);
      // Verify it's a heart icon (we can check it's not null)
      expect(resolution.iconData, isA<PhosphorIconData>());
    });

    test('resolves heart icon with fill style', () {
      final resolution = resolvePhosphorIcon(IconToken.stateFavorite, weight: 'fill');
      expect(resolution, isNotNull);
      expect(resolution!.iconData, isNotNull);
      expect(resolution.iconData, isA<PhosphorIconData>());
    });

    test('resolves heart icon with duotone style', () {
      final resolution = resolvePhosphorIcon(IconToken.stateFavorite, weight: 'duotone');
      expect(resolution, isNotNull);
      expect(resolution!.iconData, isNotNull);
      expect(resolution.iconData, isA<PhosphorIconData>());
    });

    test('resolves fire icon for datatypePrayer token', () {
      final resolution = resolvePhosphorIcon(IconToken.datatypePrayer);
      expect(resolution, isNotNull);
      expect(resolution!.iconData, isNotNull);
    });

    test('resolves list icon for datatypeList token', () {
      final resolution = resolvePhosphorIcon(IconToken.datatypeList);
      expect(resolution, isNotNull);
      expect(resolution!.iconData, isNotNull);
    });

    test('returns null for unknown token', () {
      final resolution = resolvePhosphorIcon('unknown.token');
      expect(resolution, isNull);
    });

    test('resolves multiple icons with fill style', () {
      final tokens = [
        IconToken.stateFavorite,
        IconToken.actionAdd,
        IconToken.datatypePrayer,
      ];

      for (final token in tokens) {
        final resolution = resolvePhosphorIcon(token, weight: 'fill');
        expect(resolution, isNotNull, reason: 'Failed for token: $token');
        expect(resolution!.iconData, isNotNull);
      }
    });

    test('resolves icons with duotone style', () {
      final tokens = [
        IconToken.stateFavorite,
        IconToken.actionAdd,
      ];

      for (final token in tokens) {
        final resolution = resolvePhosphorIcon(token, weight: 'duotone');
        expect(resolution, isNotNull, reason: 'Failed for token: $token');
        expect(resolution!.iconData, isNotNull);
      }
    });

    test('handles fixed style icons correctly', () {
      // gameFind should always use fill style
      final resolution = resolvePhosphorIcon(IconToken.gameFind);
      expect(resolution, isNotNull);
      expect(resolution!.iconData, isNotNull);
    });

    test('all semantic tokens resolve to valid icons', () {
      final allTokens = [
        IconToken.datatypePrayer,
        IconToken.datatypeJournal,
        IconToken.datatypePerson,
        IconToken.stateFavorite,
        IconToken.actionAdd,
        IconToken.actionEdit,
        IconToken.navArrowRight,
        IconToken.editorBold,
        IconToken.shareBase,
      ];

      for (final token in allTokens) {
        final resolution = resolvePhosphorIcon(token);
        expect(resolution, isNotNull, reason: 'Token $token should resolve to an icon');
        expect(resolution!.iconData, isNotNull);
      }
    });
  });
}
