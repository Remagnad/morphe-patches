.class public final Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;
.super Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/samsung/android/honeyboard/plugins/annotations/Requirements;
    value = {
        .subannotation Lcom/samsung/android/honeyboard/plugins/annotations/Requires;
            target = Lcom/samsung/android/honeyboard/plugins/board/PluginHoneyBoard;
            version = 0x3
        .end subannotation,
        .subannotation Lcom/samsung/android/honeyboard/plugins/annotations/Requires;
            target = Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;
            version = 0x1
        .end subannotation,
        .subannotation Lcom/samsung/android/honeyboard/plugins/annotations/Requires;
            target = Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;
            version = 0x1
        .end subannotation,
        .subannotation Lcom/samsung/android/honeyboard/plugins/annotations/Requires;
            target = Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;
            version = 0x1
        .end subannotation
    }
.end annotation


# instance fields
.field private mAdapter:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;

.field private mBoardSize:Landroid/util/Size;

.field private mLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;-><init>()V

    new-instance v0, Landroid/util/Size;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/util/Size;-><init>(II)V

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->mBoardSize:Landroid/util/Size;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;ZLcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->makeBoardView$lambda$9$lambda$8$lambda$7(Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;ZLcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;Landroid/view/View;)V

    return-void
.end method

.method public static final synthetic access$getMAdapter$p(Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;)Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;

    return-object p0
.end method

.method private final getSpanSize()I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isFloating()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isPortrait()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getPluginContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0b00d1

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getPluginContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0b00d0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    :goto_1
    return p0
.end method

.method private static final makeBoardView$lambda$9$lambda$8$lambda$7(Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;ZLcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;Landroid/view/View;)V
    .locals 9

    const-string p6, "this$0"

    invoke-static {p0, p6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p6, "$pluginContext"

    invoke-static {p1, p6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p6, "$boardView"

    invoke-static {p2, p6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p6, "$keyword"

    invoke-static {p3, p6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getKBDContext()Landroid/content/Context;

    move-result-object p6

    if-eqz p6, :cond_0

    const-string v0, "plugin_honeyboard_info"

    const/4 v1, 0x0

    invoke-virtual {p6, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p6

    invoke-interface {p6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p6

    const-string v0, "is_first_search_melon"

    invoke-interface {p6, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p6}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->getPreviewContentsLimit()I

    move-result v7

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    move-object v8, p5

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->requestSearch(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)V

    return-void
.end method

.method private final requestSearch(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)V
    .locals 8

    const-string v0, "requestSearch"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;

    invoke-direct {v0, p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;-><init>(Landroid/content/Context;)V

    new-instance v7, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;

    move-object v1, v7

    move-object v2, p0

    move v3, p4

    move-object v4, p6

    move-object v5, p2

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;-><init>(Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;ZLcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;Landroid/view/View;Landroid/content/Context;)V

    invoke-virtual {v0, p3}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;->getMelonEngine(Ljava/lang/String;)Lg9/f0;

    move-result-object v2

    move-object v1, p0

    move-object v3, p3

    move v4, p4

    move v5, p5

    move-object v6, v7

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->startSearch(Lg9/f0;Ljava/lang/String;ZILcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;)V

    return-void
.end method


# virtual methods
.method public getBeeVisibility()I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getPluginContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_1

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/datamodel/BeeSearchableManager;

    invoke-direct {v0, p0}, Lcom/honeyspace/search/plugin/honeyboard/datamodel/BeeSearchableManager;-><init>(Landroid/content/Context;)V

    const-string p0, "com.iloen.melon/"

    invoke-virtual {v0, p0}, Lcom/honeyspace/search/plugin/honeyboard/datamodel/BeeSearchableManager;->getActiveSearchableFor(Ljava/lang/String;)Lf9/c1;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_1

    :cond_1
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public getBoardView(Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;)Landroid/view/View;
    .locals 2

    const-string v0, "boardRequestInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "getBoardView"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;->getBoardSize()Landroid/util/Size;

    move-result-object v0

    const-string v1, "boardRequestInfo.boardSize"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->mBoardSize:Landroid/util/Size;

    invoke-super {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getBoardView(Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public getPreviewContentsLimit()I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isFloating()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isPortrait()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getPluginContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0b00cf

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getPluginContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0b00ce

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    :goto_1
    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "MelonPluginHoneyBoard"

    return-object p0
.end method

.method public makeBoardView(Landroid/view/View;Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Landroid/view/View;
    .locals 16

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p3

    move-object/from16 v10, p5

    const-string v0, "boardView"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keyword"

    move-object/from16 v4, p2

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "makeBoardView"

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getPluginContext()Landroid/content/Context;

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->getSpanSize()I

    move-result v1

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(I)V

    iput-object v0, v7, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->mLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v7, v0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getKBDContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isOpenTheme()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Lcom/honeyspace/search/plugin/honeyboard/PluginOpenTheme;

    invoke-direct {v1, v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginOpenTheme;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;

    invoke-direct {v1}, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;-><init>()V

    goto :goto_0

    :cond_1
    new-instance v1, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;

    invoke-direct {v1}, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;-><init>()V

    :goto_0
    move-object v11, v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getPluginContext()Landroid/content/Context;

    move-result-object v12

    if-eqz v12, :cond_7

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;

    invoke-direct {v0, v12, v11}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;-><init>(Landroid/content/Context;Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getBoardCallback()Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->setPluginCallback(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V

    invoke-virtual {v0, v9}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;->setIsPreview(Z)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->getSpanSize()I

    move-result v1

    const/4 v2, 0x0

    const/4 v13, 0x1

    if-le v1, v13, :cond_2

    move v1, v13

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;->setIsGrid(Z)V

    invoke-virtual {v7, v0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->setAdapter(Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;)V

    iput-object v0, v7, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getKBDContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;->isMelonFirstSearchInHoneyBoard(Landroid/content/Context;)Z

    move-result v0

    if-ne v0, v13, :cond_3

    move v2, v13

    :cond_3
    if-eqz v2, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getNotiContainer()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    const v1, 0x7f0a0383

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_4

    const v1, 0x7f1301f1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    :cond_4
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getNotiContainer()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    const v1, 0x7f0a00f3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Landroid/widget/Button;

    if-eqz v14, :cond_5

    const v0, 0x7f1301f0

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setText(I)V

    new-instance v15, Lcom/honeyspace/search/plugin/honeyboard/b;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object v2, v12

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/b;-><init>(Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;ZLcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)V

    invoke-virtual {v14, v15}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-interface {v11, v12, v14}, Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;->setButtonStyle(Landroid/content/Context;Landroid/widget/Button;)V

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v12}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07059a

    invoke-virtual {v1, v2, v0, v13}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    invoke-virtual {v0}, Landroid/util/TypedValue;->getFloat()F

    move-result v0

    iget-object v1, v7, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->mBoardSize:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    float-to-int v0, v1

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    :cond_5
    const/4 v0, 0x3

    invoke-virtual {v7, v0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->updateResultView(I)V

    if-eqz v9, :cond_7

    if-eqz v10, :cond_7

    const/4 v0, 0x0

    invoke-interface {v10, v8, v0}, Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;->responseSearchPreview(Landroid/view/View;Landroid/os/Bundle;)V

    goto :goto_2

    :cond_6
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->getPreviewContentsLimit()I

    move-result v5

    move-object/from16 v0, p0

    move-object v1, v12

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->requestSearch(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)V

    :cond_7
    :goto_2
    return-object v8
.end method

.method public requestSearchPreview(Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Z
    .locals 2

    const-string v0, "boardRequestInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pluginSearchCallback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;->getBoardSize()Landroid/util/Size;

    move-result-object v0

    const-string v1, "boardRequestInfo.boardSize"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->mBoardSize:Landroid/util/Size;

    invoke-super {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->requestSearchPreview(Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Z

    move-result p0

    return p0
.end method

.method public updateLayout()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->mLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->getSpanSize()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->mLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/GridLayoutManager;->w1(I)V

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;

    if-eqz p0, :cond_3

    const/4 v1, 0x1

    if-le v0, v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p0, v1}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;->setIsGrid(Z)V

    :cond_3
    :goto_2
    return-void
.end method
