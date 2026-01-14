import 'package:steadfast_flutter/ui/theme/tokens/icon_token.dart';

/// Helper to get all icon tokens grouped by category.
class IconTokensHelper {
  IconTokensHelper._();

  /// Get all icon tokens.
  static List<String> getAllTokens() {
    return [
      // Datatypes
      IconToken.datatypePrayer,
      IconToken.datatypeScripture,
      IconToken.datatypeScriptureFill,
      IconToken.datatypeJournal,
      IconToken.datatypePerson,
      IconToken.datatypeTag,
      IconToken.datatypeNote,
      IconToken.datatypeRoutine,
      IconToken.datatypeReminder,
      IconToken.datatypeDashboard,
      IconToken.datatypeArtwork,
      IconToken.datatypeQuote,
      IconToken.datatypeEntry,
      IconToken.datatypeReadingplans,
      IconToken.datatypeCollections,
      IconToken.datatypeResource,
      IconToken.datatypeList,
      // States
      IconToken.stateFavorite,
      IconToken.stateArchive,
      IconToken.stateCompleted,
      IconToken.stateAnswered,
      // Actions
      IconToken.actionAdd,
      IconToken.actionEdit,
      IconToken.actionDelete,
      IconToken.actionSearch,
      IconToken.actionMenu,
      IconToken.actionShare,
      IconToken.actionSettings,
      IconToken.actionMoveBlock,
      IconToken.actionClear,
      IconToken.actionCheck,
      IconToken.actionComplete,
      IconToken.actionSend,
      IconToken.actionShowHistory,
      IconToken.actionRepeat,
      IconToken.actionUndo,
      IconToken.actionSignIn,
      IconToken.actionSignOut,
      IconToken.actionMore,
      IconToken.actionFilter,
      IconToken.actionSelectSingle,
      IconToken.actionSelectMultiple,
      // Share
      IconToken.shareBase,
      IconToken.shareBack,
      IconToken.shareSize,
      IconToken.shareColor,
      IconToken.shareFont,
      IconToken.shareBoldness,
      IconToken.shareLines,
      IconToken.shareHighlight,
      IconToken.shareSwap,
      IconToken.shareHideShow,
      IconToken.shareShow,
      IconToken.shareHide,
      IconToken.shareUndo,
      IconToken.shareRedo,
      IconToken.sharePosition,
      IconToken.shareOverlay,
      IconToken.shareTemplate,
      IconToken.shareGradient,
      IconToken.shareImage,
      IconToken.shareGradientDirection,
      IconToken.shareAddNew,
      // Editor
      IconToken.editorAddBlockDown,
      IconToken.editorAddBlockUp,
      IconToken.editorReorder,
      IconToken.editorParagraph,
      IconToken.editorUnorderedList,
      IconToken.editorOrderedList,
      IconToken.editorCheckbox,
      IconToken.editorIndent,
      IconToken.editorOutdent,
      IconToken.editorDivider,
      IconToken.editorBlockQuote,
      IconToken.editorBold,
      IconToken.editorItalic,
      IconToken.editorUnderline,
      IconToken.editorStrikethrough,
      IconToken.editorTextStyle,
      IconToken.editorCopy,
      IconToken.editorDelete,
      IconToken.editorLink,
      IconToken.editorCut,
      IconToken.editorCondense,
      IconToken.editorExpand,
      IconToken.editorHideKeyboard,
      IconToken.editorAlignLeft,
      IconToken.editorAlignCenter,
      IconToken.editorAlignRight,
      IconToken.editorH2,
      IconToken.editorH3,
      // Nav
      IconToken.navArrowRight,
      IconToken.navArrowLeft,
      IconToken.navArrowUp,
      IconToken.navArrowDown,
      IconToken.navCaretLeft,
      IconToken.navCaretRight,
      IconToken.navCaretUp,
      IconToken.navCaretDown,
      // Game
      IconToken.gameFind,
      IconToken.gameReveal,
      IconToken.gameType,
      IconToken.gameReorder,
      IconToken.gameMeditate,
      IconToken.gameBlank,
      // Plan
      IconToken.planWholeBible,
      IconToken.planTestament,
      IconToken.planCategory,
      IconToken.planBook,
      IconToken.planSplitChapter,
      IconToken.planSplitPericope,
      IconToken.planCanonical,
      IconToken.planChronological,
      IconToken.planTestamentsTogether,
      IconToken.planByDuration,
      IconToken.planByUnits,
      IconToken.planByTime,
      IconToken.planBeginToday,
      IconToken.planBeginTomorrow,
      IconToken.planBeginCustom,
      IconToken.planFlexible,
      IconToken.planScheduled,
      // Bible Category
      IconToken.bibleCategoryOldTestament,
      IconToken.bibleCategoryNewTestament,
      IconToken.bibleCategoryTheLaw,
      IconToken.bibleCategoryHistory,
      IconToken.bibleCategoryPoetry,
      IconToken.bibleCategoryProphets,
      IconToken.bibleCategoryGospels,
      IconToken.bibleCategoryEpistles,
      IconToken.bibleCategoryApocalyptic,
      // Brand
      IconToken.brandLogo,
    ];
  }

  /// Get icon tokens grouped by category.
  static Map<String, List<String>> getTokensByCategory() {
    final allTokens = getAllTokens();
    final grouped = <String, List<String>>{};

    for (final token in allTokens) {
      final category = _getCategory(token);
      grouped.putIfAbsent(category, () => []).add(token);
    }

    return grouped;
  }

  static String _getCategory(String token) {
    if (token.startsWith('datatype.')) return 'Datatypes';
    if (token.startsWith('state.')) return 'States';
    if (token.startsWith('action.')) return 'Actions';
    if (token.startsWith('share.')) return 'Share';
    if (token.startsWith('editor.')) return 'Editor';
    if (token.startsWith('nav.')) return 'Navigation';
    if (token.startsWith('game.')) return 'Game';
    if (token.startsWith('plan.')) return 'Plan';
    if (token.startsWith('bibleCategory.')) return 'Bible Category';
    if (token.startsWith('brand.')) return 'Brand';
    return 'Other';
  }
}
