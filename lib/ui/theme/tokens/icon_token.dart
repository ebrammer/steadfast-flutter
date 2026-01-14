/// Icon token definitions.
///
/// Semantic icon tokens that map to icon names.
/// These tokens provide semantic meaning independent of the icon library.
class IconToken {
  IconToken._();

  // Datatypes
  static const String datatypePrayer = 'datatype.prayer';
  static const String datatypeScripture = 'datatype.scripture';
  static const String datatypeScriptureFill = 'datatype.scripture.fill';
  static const String datatypeJournal = 'datatype.journal';
  static const String datatypePerson = 'datatype.person';
  static const String datatypeTag = 'datatype.tag';
  static const String datatypeNote = 'datatype.note';
  static const String datatypeRoutine = 'datatype.routine';
  static const String datatypeReminder = 'datatype.reminder';
  static const String datatypeDashboard = 'datatype.dashboard';
  static const String datatypeArtwork = 'datatype.artwork';
  static const String datatypeQuote = 'datatype.quote';
  static const String datatypeEntry = 'datatype.entry';
  static const String datatypeReadingplans = 'datatype.readingplans';
  static const String datatypeCollections = 'datatype.collections';
  static const String datatypeResource = 'datatype.resource';
  static const String datatypeList = 'datatype.list';

  // States
  static const String stateFavorite = 'state.favorite';
  static const String stateArchive = 'state.archive';
  static const String stateCompleted = 'state.completed';
  static const String stateAnswered = 'state.answered';

  // Actions
  static const String actionAdd = 'action.add';
  static const String actionEdit = 'action.edit';
  static const String actionDelete = 'action.delete';
  static const String actionSearch = 'action.search';
  static const String actionMenu = 'action.menu';
  static const String actionShare = 'action.share';
  static const String actionSettings = 'action.settings';
  static const String actionMoveBlock = 'action.moveBlock';
  static const String actionClear = 'action.clear';
  static const String actionCheck = 'action.check';
  static const String actionComplete = 'action.complete';
  static const String actionSend = 'action.send';
  static const String actionShowHistory = 'action.showHistory';
  static const String actionRepeat = 'action.repeat';
  static const String actionUndo = 'action.undo';
  static const String actionSignIn = 'action.signIn';
  static const String actionSignOut = 'action.signOut';
  static const String actionMore = 'action.more';
  static const String actionFilter = 'action.filter';
  static const String actionSelectSingle = 'action.selectSingle';
  static const String actionSelectMultiple = 'action.selectMultiple';

  // Share
  static const String shareBase = 'share.base';
  static const String shareBack = 'share.back';
  static const String shareSize = 'share.size';
  static const String shareColor = 'share.color';
  static const String shareFont = 'share.font';
  static const String shareBoldness = 'share.boldness';
  static const String shareLines = 'share.lines';
  static const String shareHighlight = 'share.highlight';
  static const String shareSwap = 'share.swap';
  static const String shareHideShow = 'share.hideShow';
  static const String shareShow = 'share.show';
  static const String shareHide = 'share.hide';
  static const String shareUndo = 'share.undo';
  static const String shareRedo = 'share.redo';
  static const String sharePosition = 'share.position';
  static const String shareOverlay = 'share.overlay';
  static const String shareTemplate = 'share.template';
  static const String shareGradient = 'share.gradient';
  static const String shareImage = 'share.image';
  static const String shareGradientDirection = 'share.gradientDirection';
  static const String shareAddNew = 'share.addNew';

  // Editor
  static const String editorAddBlockDown = 'editor.addBlockDown';
  static const String editorAddBlockUp = 'editor.addBlockUp';
  static const String editorReorder = 'editor.reorder';
  static const String editorParagraph = 'editor.paragraph';
  static const String editorUnorderedList = 'editor.unorderedList';
  static const String editorOrderedList = 'editor.orderedList';
  static const String editorCheckbox = 'editor.checkbox';
  static const String editorIndent = 'editor.indent';
  static const String editorOutdent = 'editor.outdent';
  static const String editorDivider = 'editor.divider';
  static const String editorBlockQuote = 'editor.blockQuote';
  static const String editorBold = 'editor.bold';
  static const String editorItalic = 'editor.italic';
  static const String editorUnderline = 'editor.underline';
  static const String editorStrikethrough = 'editor.strikethrough';
  static const String editorTextStyle = 'editor.textStyle';
  static const String editorCopy = 'editor.copy';
  static const String editorDelete = 'editor.delete';
  static const String editorLink = 'editor.link';
  static const String editorCut = 'editor.cut';
  static const String editorCondense = 'editor.condense';
  static const String editorExpand = 'editor.expand';
  static const String editorHideKeyboard = 'editor.hideKeyboard';
  static const String editorAlignLeft = 'editor.alignLeft';
  static const String editorAlignCenter = 'editor.alignCenter';
  static const String editorAlignRight = 'editor.alignRight';
  static const String editorH2 = 'editor.h2';
  static const String editorH3 = 'editor.h3';

  // Nav
  static const String navArrowRight = 'nav.arrowRight';
  static const String navArrowLeft = 'nav.arrowLeft';
  static const String navArrowUp = 'nav.arrowUp';
  static const String navArrowDown = 'nav.arrowDown';
  static const String navCaretLeft = 'nav.caretLeft';
  static const String navCaretRight = 'nav.caretRight';
  static const String navCaretUp = 'nav.caretUp';
  static const String navCaretDown = 'nav.caretDown';

  // Game
  static const String gameFind = 'game.find';
  static const String gameReveal = 'game.reveal';
  static const String gameType = 'game.type';
  static const String gameReorder = 'game.reorder';
  static const String gameMeditate = 'game.meditate';
  static const String gameBlank = 'game.blank';

  // Plan
  static const String planWholeBible = 'plan.wholeBible';
  static const String planTestament = 'plan.testament';
  static const String planCategory = 'plan.category';
  static const String planBook = 'plan.book';
  static const String planSplitChapter = 'plan.splitChapter';
  static const String planSplitPericope = 'plan.splitPericope';
  static const String planCanonical = 'plan.canonical';
  static const String planChronological = 'plan.chronological';
  static const String planTestamentsTogether = 'plan.testamentsTogether';
  static const String planByDuration = 'plan.byDuration';
  static const String planByUnits = 'plan.byUnits';
  static const String planByTime = 'plan.byTime';
  static const String planBeginToday = 'plan.beginToday';
  static const String planBeginTomorrow = 'plan.beginTomorrow';
  static const String planBeginCustom = 'plan.beginCustom';
  static const String planFlexible = 'plan.flexible';
  static const String planScheduled = 'plan.scheduled';

  // Bible Category
  static const String bibleCategoryOldTestament = 'bibleCategory.oldTestament';
  static const String bibleCategoryNewTestament = 'bibleCategory.newTestament';
  static const String bibleCategoryTheLaw = 'bibleCategory.theLaw';
  static const String bibleCategoryHistory = 'bibleCategory.history';
  static const String bibleCategoryPoetry = 'bibleCategory.poetry';
  static const String bibleCategoryProphets = 'bibleCategory.prophets';
  static const String bibleCategoryGospels = 'bibleCategory.gospels';
  static const String bibleCategoryEpistles = 'bibleCategory.epistles';
  static const String bibleCategoryApocalyptic = 'bibleCategory.apocalyptic';

  // Brand
  static const String brandLogo = 'brand.logo';
}