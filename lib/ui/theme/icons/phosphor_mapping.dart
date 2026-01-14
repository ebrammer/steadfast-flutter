import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:steadfast_flutter/ui/theme/tokens/icon_token.dart';

/// Icon resolution result.
class IconResolution {
  const IconResolution({required this.iconData});

  final PhosphorIconData iconData;
}

/// Helper to get Phosphor icon by name and weight/style.
///
/// Takes an icon name (e.g., "heart", "fire") and returns the appropriate
/// Phosphor icon data based on weight.
/// - null or empty: regular style
/// - 'fill': filled style
/// - 'duotone': duotone style
PhosphorIconData? _getPhosphorIconByName(String iconName, {String? weight}) {
  final style = weight == 'fill'
      ? PhosphorIconsStyle.fill
      : weight == 'duotone'
      ? PhosphorIconsStyle.duotone
      : null;

  // Helper to call icon getter with style (handles null style)
  PhosphorIconData _getIcon(
    PhosphorIconData Function() regular,
    PhosphorIconData Function(PhosphorIconsStyle) styled,
  ) {
    return style == null ? regular() : styled(style);
  }

  // Use a switch statement to handle all icon names
  // Since Dart doesn't support dynamic property access, we need explicit cases
  switch (iconName) {
    case 'fire':
      return _getIcon(() => PhosphorIcons.fire(), (s) => PhosphorIcons.fire(s));
    case 'bookBookmark':
      return _getIcon(
        () => PhosphorIcons.bookBookmark(),
        (s) => PhosphorIcons.bookBookmark(s),
      );
    case 'userCircle':
      return _getIcon(
        () => PhosphorIcons.userCircle(),
        (s) => PhosphorIcons.userCircle(s),
      );
    case 'tag':
      return _getIcon(() => PhosphorIcons.tag(), (s) => PhosphorIcons.tag(s));
    case 'chatCircleText':
      return _getIcon(
        () => PhosphorIcons.chatCircleText(),
        (s) => PhosphorIcons.chatCircleText(s),
      );
    case 'calendarDots':
      return _getIcon(
        () => PhosphorIcons.calendarDots(),
        (s) => PhosphorIcons.calendarDots(s),
      );
    case 'bell':
      return _getIcon(() => PhosphorIcons.bell(), (s) => PhosphorIcons.bell(s));
    case 'squaresFour':
      return _getIcon(
        () => PhosphorIcons.squaresFour(),
        (s) => PhosphorIcons.squaresFour(s),
      );
    case 'image':
      return _getIcon(
        () => PhosphorIcons.image(),
        (s) => PhosphorIcons.image(s),
      );
    case 'chatCenteredDots':
      return _getIcon(
        () => PhosphorIcons.chatCenteredDots(),
        (s) => PhosphorIcons.chatCenteredDots(s),
      );
    case 'filmScript':
      return _getIcon(
        () => PhosphorIcons.filmScript(),
        (s) => PhosphorIcons.filmScript(s),
      );
    case 'compass':
      return _getIcon(
        () => PhosphorIcons.compass(),
        (s) => PhosphorIcons.compass(s),
      );
    case 'cardsThree':
      return _getIcon(
        () => PhosphorIcons.cardsThree(),
        (s) => PhosphorIcons.cardsThree(s),
      );
    case 'arrowSquareOut':
      return _getIcon(
        () => PhosphorIcons.arrowSquareOut(),
        (s) => PhosphorIcons.arrowSquareOut(s),
      );
    case 'list':
      return _getIcon(() => PhosphorIcons.list(), (s) => PhosphorIcons.list(s));
    case 'heart':
      return _getIcon(
        () => PhosphorIcons.heart(),
        (s) => PhosphorIcons.heart(s),
      );
    case 'archive':
      return _getIcon(
        () => PhosphorIcons.archive(),
        (s) => PhosphorIcons.archive(s),
      );
    case 'checkCircle':
      return _getIcon(
        () => PhosphorIcons.checkCircle(),
        (s) => PhosphorIcons.checkCircle(s),
      );
    case 'shieldCheck':
      return _getIcon(
        () => PhosphorIcons.shieldCheck(),
        (s) => PhosphorIcons.shieldCheck(s),
      );
    case 'plus':
      return _getIcon(() => PhosphorIcons.plus(), (s) => PhosphorIcons.plus(s));
    case 'pencilSimple':
      return _getIcon(
        () => PhosphorIcons.pencilSimple(),
        (s) => PhosphorIcons.pencilSimple(s),
      );
    case 'trash':
      return _getIcon(
        () => PhosphorIcons.trash(),
        (s) => PhosphorIcons.trash(s),
      );
    case 'magnifyingGlass':
      return _getIcon(
        () => PhosphorIcons.magnifyingGlass(),
        (s) => PhosphorIcons.magnifyingGlass(s),
      );
    case 'dotsThreeCircle':
      return _getIcon(
        () => PhosphorIcons.dotsThreeCircle(),
        (s) => PhosphorIcons.dotsThreeCircle(s),
      );
    case 'paperPlaneTilt':
      return _getIcon(
        () => PhosphorIcons.paperPlaneTilt(),
        (s) => PhosphorIcons.paperPlaneTilt(s),
      );
    case 'gear':
      return _getIcon(() => PhosphorIcons.gear(), (s) => PhosphorIcons.gear(s));
    case 'dotsSixVertical':
      return _getIcon(
        () => PhosphorIcons.dotsSixVertical(),
        (s) => PhosphorIcons.dotsSixVertical(s),
      );
    case 'xCircle':
      return _getIcon(
        () => PhosphorIcons.xCircle(),
        (s) => PhosphorIcons.xCircle(s),
      );
    case 'check':
      return _getIcon(
        () => PhosphorIcons.check(),
        (s) => PhosphorIcons.check(s),
      );
    case 'arrowCircleUp':
      return _getIcon(
        () => PhosphorIcons.arrowCircleUp(),
        (s) => PhosphorIcons.arrowCircleUp(s),
      );
    case 'clock':
      return _getIcon(
        () => PhosphorIcons.clock(),
        (s) => PhosphorIcons.clock(s),
      );
    case 'arrowsClockwise':
      return _getIcon(
        () => PhosphorIcons.arrowsClockwise(),
        (s) => PhosphorIcons.arrowsClockwise(s),
      );
    case 'arrowCounterClockwise':
      return _getIcon(
        () => PhosphorIcons.arrowCounterClockwise(),
        (s) => PhosphorIcons.arrowCounterClockwise(s),
      );
    case 'signIn':
      return _getIcon(
        () => PhosphorIcons.signIn(),
        (s) => PhosphorIcons.signIn(s),
      );
    case 'signOut':
      return _getIcon(
        () => PhosphorIcons.signOut(),
        (s) => PhosphorIcons.signOut(s),
      );
    case 'dotsNine':
      return _getIcon(
        () => PhosphorIcons.dotsNine(),
        (s) => PhosphorIcons.dotsNine(s),
      );
    case 'faders':
      return _getIcon(
        () => PhosphorIcons.faders(),
        (s) => PhosphorIcons.faders(s),
      );
    case 'radioButton':
      return _getIcon(
        () => PhosphorIcons.radioButton(),
        (s) => PhosphorIcons.radioButton(s),
      );
    case 'rowsPlusBottom':
      return _getIcon(
        () => PhosphorIcons.rowsPlusBottom(),
        (s) => PhosphorIcons.rowsPlusBottom(s),
      );
    case 'rowsPlusTop':
      return _getIcon(
        () => PhosphorIcons.rowsPlusTop(),
        (s) => PhosphorIcons.rowsPlusTop(s),
      );
    case 'arrowsDownUp':
      return _getIcon(
        () => PhosphorIcons.arrowsDownUp(),
        (s) => PhosphorIcons.arrowsDownUp(s),
      );
    case 'paragraph':
      return _getIcon(
        () => PhosphorIcons.paragraph(),
        (s) => PhosphorIcons.paragraph(s),
      );
    case 'listBullets':
      return _getIcon(
        () => PhosphorIcons.listBullets(),
        (s) => PhosphorIcons.listBullets(s),
      );
    case 'listNumbers':
      return _getIcon(
        () => PhosphorIcons.listNumbers(),
        (s) => PhosphorIcons.listNumbers(s),
      );
    case 'checkSquare':
      return _getIcon(
        () => PhosphorIcons.checkSquare(),
        (s) => PhosphorIcons.checkSquare(s),
      );
    case 'textIndent':
      return _getIcon(
        () => PhosphorIcons.textIndent(),
        (s) => PhosphorIcons.textIndent(s),
      );
    case 'textOutdent':
      return _getIcon(
        () => PhosphorIcons.textOutdent(),
        (s) => PhosphorIcons.textOutdent(s),
      );
    case 'minus':
      return _getIcon(
        () => PhosphorIcons.minus(),
        (s) => PhosphorIcons.minus(s),
      );
    case 'alignLeftSimple':
      return _getIcon(
        () => PhosphorIcons.alignLeftSimple(),
        (s) => PhosphorIcons.alignLeftSimple(s),
      );
    case 'textB':
      return _getIcon(
        () => PhosphorIcons.textB(),
        (s) => PhosphorIcons.textB(s),
      );
    case 'textItalic':
      return _getIcon(
        () => PhosphorIcons.textItalic(),
        (s) => PhosphorIcons.textItalic(s),
      );
    case 'textUnderline':
      return _getIcon(
        () => PhosphorIcons.textUnderline(),
        (s) => PhosphorIcons.textUnderline(s),
      );
    case 'textStrikethrough':
      return _getIcon(
        () => PhosphorIcons.textStrikethrough(),
        (s) => PhosphorIcons.textStrikethrough(s),
      );
    case 'textAUnderline':
      return _getIcon(
        () => PhosphorIcons.textAUnderline(),
        (s) => PhosphorIcons.textAUnderline(s),
      );
    case 'copy':
      return _getIcon(() => PhosphorIcons.copy(), (s) => PhosphorIcons.copy(s));
    case 'clipboardText':
      return _getIcon(
        () => PhosphorIcons.clipboardText(),
        (s) => PhosphorIcons.clipboardText(s),
      );
    case 'linkSimple':
      return _getIcon(
        () => PhosphorIcons.linkSimple(),
        (s) => PhosphorIcons.linkSimple(s),
      );
    case 'scissors':
      return _getIcon(
        () => PhosphorIcons.scissors(),
        (s) => PhosphorIcons.scissors(s),
      );
    case 'arrowsInLineVertical':
      return _getIcon(
        () => PhosphorIcons.arrowsInLineVertical(),
        (s) => PhosphorIcons.arrowsInLineVertical(s),
      );
    case 'arrowsOutLineVertical':
      return _getIcon(
        () => PhosphorIcons.arrowsOutLineVertical(),
        (s) => PhosphorIcons.arrowsOutLineVertical(s),
      );
    case 'keyboard':
      return _getIcon(
        () => PhosphorIcons.keyboard(),
        (s) => PhosphorIcons.keyboard(s),
      );
    case 'textAlignLeft':
      return _getIcon(
        () => PhosphorIcons.textAlignLeft(),
        (s) => PhosphorIcons.textAlignLeft(s),
      );
    case 'textAlignCenter':
      return _getIcon(
        () => PhosphorIcons.textAlignCenter(),
        (s) => PhosphorIcons.textAlignCenter(s),
      );
    case 'textAlignRight':
      return _getIcon(
        () => PhosphorIcons.textAlignRight(),
        (s) => PhosphorIcons.textAlignRight(s),
      );
    case 'textHTwo':
      return _getIcon(
        () => PhosphorIcons.textHTwo(),
        (s) => PhosphorIcons.textHTwo(s),
      );
    case 'textHThree':
      return _getIcon(
        () => PhosphorIcons.textHThree(),
        (s) => PhosphorIcons.textHThree(s),
      );
    case 'arrowRight':
      return _getIcon(
        () => PhosphorIcons.arrowRight(),
        (s) => PhosphorIcons.arrowRight(s),
      );
    case 'arrowLeft':
      return _getIcon(
        () => PhosphorIcons.arrowLeft(),
        (s) => PhosphorIcons.arrowLeft(s),
      );
    case 'arrowUp':
      return _getIcon(
        () => PhosphorIcons.arrowUp(),
        (s) => PhosphorIcons.arrowUp(s),
      );
    case 'arrowDown':
      return _getIcon(
        () => PhosphorIcons.arrowDown(),
        (s) => PhosphorIcons.arrowDown(s),
      );
    case 'caretLeft':
      return _getIcon(
        () => PhosphorIcons.caretLeft(),
        (s) => PhosphorIcons.caretLeft(s),
      );
    case 'caretRight':
      return _getIcon(
        () => PhosphorIcons.caretRight(),
        (s) => PhosphorIcons.caretRight(s),
      );
    case 'caretUp':
      return _getIcon(
        () => PhosphorIcons.caretUp(),
        (s) => PhosphorIcons.caretUp(s),
      );
    case 'caretDown':
      return _getIcon(
        () => PhosphorIcons.caretDown(),
        (s) => PhosphorIcons.caretDown(s),
      );
    case 'checkerboard':
      return _getIcon(
        () => PhosphorIcons.checkerboard(),
        (s) => PhosphorIcons.checkerboard(s),
      );
    case 'handTap':
      return _getIcon(
        () => PhosphorIcons.handTap(),
        (s) => PhosphorIcons.handTap(s),
      );
    case 'textbox':
      return _getIcon(
        () => PhosphorIcons.textbox(),
        (s) => PhosphorIcons.textbox(s),
      );
    case 'squareHalf':
      return _getIcon(
        () => PhosphorIcons.squareHalf(),
        (s) => PhosphorIcons.squareHalf(s),
      );
    case 'books':
      return _getIcon(
        () => PhosphorIcons.books(),
        (s) => PhosphorIcons.books(s),
      );
    case 'book':
      return _getIcon(() => PhosphorIcons.book(), (s) => PhosphorIcons.book(s));
    case 'textAlignJustify':
      return _getIcon(
        () => PhosphorIcons.textAlignJustify(),
        (s) => PhosphorIcons.textAlignJustify(s),
      );
    case 'textColumns':
      return _getIcon(
        () => PhosphorIcons.textColumns(),
        (s) => PhosphorIcons.textColumns(s),
      );
    case 'bookOpenText':
      return _getIcon(
        () => PhosphorIcons.bookOpenText(),
        (s) => PhosphorIcons.bookOpenText(s),
      );
    case 'shuffle':
      return _getIcon(
        () => PhosphorIcons.shuffle(),
        (s) => PhosphorIcons.shuffle(s),
      );
    case 'stack':
      return _getIcon(
        () => PhosphorIcons.stack(),
        (s) => PhosphorIcons.stack(s),
      );
    case 'calendar':
      return _getIcon(
        () => PhosphorIcons.calendar(),
        (s) => PhosphorIcons.calendar(s),
      );
    case 'calendarPlus':
      return _getIcon(
        () => PhosphorIcons.calendarPlus(),
        (s) => PhosphorIcons.calendarPlus(s),
      );
    case 'calendarHeart':
      return _getIcon(
        () => PhosphorIcons.calendarHeart(),
        (s) => PhosphorIcons.calendarHeart(s),
      );
    case 'gavel':
      return _getIcon(
        () => PhosphorIcons.gavel(),
        (s) => PhosphorIcons.gavel(s),
      );
    case 'scroll':
      return _getIcon(
        () => PhosphorIcons.scroll(),
        (s) => PhosphorIcons.scroll(s),
      );
    case 'feather':
      return _getIcon(
        () => PhosphorIcons.feather(),
        (s) => PhosphorIcons.feather(s),
      );
    case 'chatsTeardrop':
      return _getIcon(
        () => PhosphorIcons.chatsTeardrop(),
        (s) => PhosphorIcons.chatsTeardrop(s),
      );
    case 'cross':
      return _getIcon(
        () => PhosphorIcons.cross(),
        (s) => PhosphorIcons.cross(s),
      );
    case 'envelopeOpen':
      return _getIcon(
        () => PhosphorIcons.envelopeOpen(),
        (s) => PhosphorIcons.envelopeOpen(s),
      );
    case 'globe':
      return _getIcon(
        () => PhosphorIcons.globe(),
        (s) => PhosphorIcons.globe(s),
      );
    case 'textAa':
      return _getIcon(
        () => PhosphorIcons.textAa(),
        (s) => PhosphorIcons.textAa(s),
      );
    case 'palette':
      return _getIcon(
        () => PhosphorIcons.palette(),
        (s) => PhosphorIcons.palette(s),
      );
    case 'textT':
      return _getIcon(
        () => PhosphorIcons.textT(),
        (s) => PhosphorIcons.textT(s),
      );
    case 'highlighter':
      return _getIcon(
        () => PhosphorIcons.highlighter(),
        (s) => PhosphorIcons.highlighter(s),
      );
    case 'subtitles':
      return _getIcon(
        () => PhosphorIcons.subtitles(),
        (s) => PhosphorIcons.subtitles(s),
      );
    case 'eye':
      return _getIcon(() => PhosphorIcons.eye(), (s) => PhosphorIcons.eye(s));
    case 'eyeSlash':
      return _getIcon(
        () => PhosphorIcons.eyeSlash(),
        (s) => PhosphorIcons.eyeSlash(s),
      );
    case 'arrowArcLeft':
      return _getIcon(
        () => PhosphorIcons.arrowArcLeft(),
        (s) => PhosphorIcons.arrowArcLeft(s),
      );
    case 'arrowArcRight':
      return _getIcon(
        () => PhosphorIcons.arrowArcRight(),
        (s) => PhosphorIcons.arrowArcRight(s),
      );
    case 'stackSimple':
      return _getIcon(
        () => PhosphorIcons.stackSimple(),
        (s) => PhosphorIcons.stackSimple(s),
      );
    case 'layout':
      return _getIcon(
        () => PhosphorIcons.layout(),
        (s) => PhosphorIcons.layout(s),
      );
    case 'gradient':
      return _getIcon(
        () => PhosphorIcons.gradient(),
        (s) => PhosphorIcons.gradient(s),
      );
    case 'imageSquare':
      return _getIcon(
        () => PhosphorIcons.imageSquare(),
        (s) => PhosphorIcons.imageSquare(s),
      );
    case 'plusSquare':
      return _getIcon(
        () => PhosphorIcons.plusSquare(),
        (s) => PhosphorIcons.plusSquare(s),
      );
    default:
      return null;
  }
}

/// Mapping from semantic tokens to Phosphor icon names.
///
/// This maps our semantic token names (e.g., "state.favorite") to the
/// actual Phosphor icon names (e.g., "heart").
final Map<String, String> _tokenToIconNameMap = {
  IconToken.datatypePrayer: 'fire',
  IconToken.datatypeJournal: 'bookBookmark',
  IconToken.datatypePerson: 'userCircle',
  IconToken.datatypeTag: 'tag',
  IconToken.datatypeNote: 'chatCircleText',
  IconToken.datatypeRoutine: 'calendarDots',
  IconToken.datatypeReminder: 'bell',
  IconToken.datatypeDashboard: 'squaresFour',
  IconToken.datatypeArtwork: 'image',
  IconToken.datatypeQuote: 'chatCenteredDots',
  IconToken.datatypeEntry: 'filmScript',
  IconToken.datatypeReadingplans: 'compass',
  IconToken.datatypeCollections: 'cardsThree',
  IconToken.datatypeResource: 'arrowSquareOut',
  IconToken.datatypeList: 'list',
  IconToken.stateFavorite: 'heart',
  IconToken.stateArchive: 'archive',
  IconToken.stateCompleted: 'checkCircle',
  IconToken.stateAnswered: 'shieldCheck',
  IconToken.actionAdd: 'plus',
  IconToken.actionEdit: 'pencilSimple',
  IconToken.actionDelete: 'trash',
  IconToken.actionSearch: 'magnifyingGlass',
  IconToken.actionMenu: 'dotsThreeCircle',
  IconToken.actionShare: 'paperPlaneTilt',
  IconToken.actionSettings: 'gear',
  IconToken.actionMoveBlock: 'dotsSixVertical',
  IconToken.actionClear: 'xCircle',
  IconToken.actionCheck: 'check',
  IconToken.actionComplete: 'checkCircle',
  IconToken.actionSend: 'arrowCircleUp',
  IconToken.actionShowHistory: 'clock',
  IconToken.actionRepeat: 'arrowsClockwise',
  IconToken.actionUndo: 'arrowCounterClockwise',
  IconToken.actionSignIn: 'signIn',
  IconToken.actionSignOut: 'signOut',
  IconToken.actionMore: 'dotsNine',
  IconToken.actionFilter: 'faders',
  IconToken.actionSelectSingle: 'radioButton',
  IconToken.actionSelectMultiple: 'checkCircle',
  IconToken.editorAddBlockDown: 'rowsPlusBottom',
  IconToken.editorAddBlockUp: 'rowsPlusTop',
  IconToken.editorReorder: 'arrowsDownUp',
  IconToken.editorParagraph: 'paragraph',
  IconToken.editorUnorderedList: 'listBullets',
  IconToken.editorOrderedList: 'listNumbers',
  IconToken.editorCheckbox: 'checkSquare',
  IconToken.editorIndent: 'textIndent',
  IconToken.editorOutdent: 'textOutdent',
  IconToken.editorDivider: 'minus',
  IconToken.editorBlockQuote: 'alignLeftSimple',
  IconToken.editorBold: 'textB',
  IconToken.editorItalic: 'textItalic',
  IconToken.editorUnderline: 'textUnderline',
  IconToken.editorStrikethrough: 'textStrikethrough',
  IconToken.editorTextStyle: 'textAUnderline',
  IconToken.editorCopy: 'copy',
  IconToken.editorDelete: 'clipboardText',
  IconToken.editorLink: 'linkSimple',
  IconToken.editorCut: 'scissors',
  IconToken.editorCondense: 'arrowsInLineVertical',
  IconToken.editorExpand: 'arrowsOutLineVertical',
  IconToken.editorHideKeyboard: 'keyboard',
  IconToken.editorAlignLeft: 'textAlignLeft',
  IconToken.editorAlignCenter: 'textAlignCenter',
  IconToken.editorAlignRight: 'textAlignRight',
  IconToken.editorH2: 'textHTwo',
  IconToken.editorH3: 'textHThree',
  IconToken.navArrowRight: 'arrowRight',
  IconToken.navArrowLeft: 'arrowLeft',
  IconToken.navArrowUp: 'arrowUp',
  IconToken.navArrowDown: 'arrowDown',
  IconToken.navCaretLeft: 'caretLeft',
  IconToken.navCaretRight: 'caretRight',
  IconToken.navCaretUp: 'caretUp',
  IconToken.navCaretDown: 'caretDown',
  IconToken.gameFind: 'checkerboard',
  IconToken.gameReveal: 'handTap',
  IconToken.gameType: 'textbox',
  IconToken.gameReorder: 'arrowsDownUp',
  IconToken.gameMeditate: 'chatCircleText',
  IconToken.planTestament: 'squareHalf',
  IconToken.planCategory: 'books',
  IconToken.planBook: 'book',
  IconToken.planSplitChapter: 'textAlignJustify',
  IconToken.planSplitPericope: 'textColumns',
  IconToken.planCanonical: 'bookOpenText',
  IconToken.planChronological: 'calendarDots',
  IconToken.planTestamentsTogether: 'shuffle',
  IconToken.planByDuration: 'calendarDots',
  IconToken.planByUnits: 'stack',
  IconToken.planByTime: 'clock',
  IconToken.planBeginToday: 'calendar',
  IconToken.planBeginTomorrow: 'calendarDots',
  IconToken.planBeginCustom: 'calendarPlus',
  IconToken.planFlexible: 'calendarHeart',
  IconToken.planScheduled: 'calendarDots',
  IconToken.bibleCategoryOldTestament: 'squareHalf',
  IconToken.bibleCategoryNewTestament: 'squareHalf',
  IconToken.bibleCategoryTheLaw: 'gavel',
  IconToken.bibleCategoryHistory: 'scroll',
  IconToken.bibleCategoryPoetry: 'feather',
  IconToken.bibleCategoryProphets: 'chatsTeardrop',
  IconToken.bibleCategoryGospels: 'cross',
  IconToken.bibleCategoryEpistles: 'envelopeOpen',
  IconToken.bibleCategoryApocalyptic: 'globe',
  IconToken.shareBase: 'stack',
  IconToken.shareBack: 'arrowLeft',
  IconToken.shareSize: 'textAa',
  IconToken.shareColor: 'palette',
  IconToken.shareFont: 'textT',
  IconToken.shareBoldness: 'textB',
  IconToken.shareLines: 'textAlignJustify',
  IconToken.shareHighlight: 'highlighter',
  IconToken.shareSwap: 'arrowsDownUp',
  IconToken.shareHideShow: 'subtitles',
  IconToken.shareShow: 'eye',
  IconToken.shareHide: 'eyeSlash',
  IconToken.shareUndo: 'arrowArcLeft',
  IconToken.shareRedo: 'arrowArcRight',
  IconToken.sharePosition: 'dotsNine',
  IconToken.shareOverlay: 'stackSimple',
  IconToken.shareTemplate: 'layout',
  IconToken.shareGradient: 'gradient',
  IconToken.shareImage: 'imageSquare',
  IconToken.shareGradientDirection: 'compass',
  IconToken.shareAddNew: 'plusSquare',
};

/// Special cases that have fixed styles (not using weight parameter).
final Map<String, PhosphorIconsStyle> _tokenToFixedStyleMap = {
  IconToken.gameFind: PhosphorIconsStyle.fill,
  IconToken.planTestament: PhosphorIconsStyle.fill,
  IconToken.bibleCategoryOldTestament: PhosphorIconsStyle.fill,
  IconToken.bibleCategoryNewTestament: PhosphorIconsStyle.fill,
};

/// Mapping from icon tokens to Phosphor icons.
///
/// This maps semantic tokens to Phosphor icons.
/// Supports weight parameter for fill and duotone styles.
IconResolution? resolvePhosphorIcon(String token, {String? weight}) {
  final iconName = _tokenToIconNameMap[token];
  if (iconName == null) return null;

  // Check if this token has a fixed style (uses fixed style regardless of weight)
  final fixedStyle = _tokenToFixedStyleMap[token];
  if (fixedStyle != null) {
    final iconData = _getPhosphorIconByName(
      iconName,
      weight: fixedStyle == PhosphorIconsStyle.fill ? 'fill' : null,
    );
    if (iconData != null) {
      return IconResolution(iconData: iconData);
    }
  }

  // Use weight parameter for dynamic style selection
  final iconData = _getPhosphorIconByName(iconName, weight: weight);
  if (iconData == null) return null;

  return IconResolution(iconData: iconData);
}
