.class public final Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard;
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
.field private mAdapter:Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;

.field private mGridLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;-><init>()V

    return-void
.end method

.method public static final synthetic access$getMAdapter$p(Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard;)Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;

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

    const v0, 0x7f0b00c9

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

    const v0, 0x7f0b00c8

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    :goto_1
    return p0
.end method


# virtual methods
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

    const v0, 0x7f0b00c7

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

    const v0, 0x7f0b00c6

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    :goto_1
    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "ContactsPluginHoneyBoard"

    return-object p0
.end method

.method public makeBoardView(Landroid/view/View;Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Landroid/view/View;
    .locals 12

    move-object v6, p0

    move-object v7, p1

    move-object v8, p2

    const-string v0, "boardView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keyword"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "makeBoardView"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getPluginContext()Landroid/content/Context;

    move-result-object v5

    if-eqz v5, :cond_3

    new-instance v0, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard;->getSpanSize()I

    move-result v1

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(I)V

    iput-object v0, v6, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard;->mGridLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0, v0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getKBDContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isOpenTheme()Z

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
    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;

    invoke-direct {v0, v5, v1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;-><init>(Landroid/content/Context;Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;)V

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getBoardCallback()Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->setPluginCallback(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V

    move v9, p3

    invoke-virtual {v0, p3}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;->setIsPreview(Z)V

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard;->getSpanSize()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v0, v2}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;->setIsGrid(Z)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->setAdapter(Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;)V

    iput-object v0, v6, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;

    invoke-direct {v0, v5}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;->getContactsEngine(Ljava/lang/String;)Lg9/f0;

    move-result-object v10

    if-eqz v10, :cond_3

    new-instance v11, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard$makeBoardView$1$2$callback$1;

    move-object v0, v11

    move-object v1, p0

    move v2, p3

    move-object/from16 v3, p5

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard$makeBoardView$1$2$callback$1;-><init>(Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard;ZLcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;Landroid/view/View;Landroid/content/Context;)V

    move-object v0, p0

    move-object v1, v10

    move-object v2, p2

    move v3, p3

    move/from16 v4, p4

    move-object v5, v11

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->startSearch(Lg9/f0;Ljava/lang/String;ZILcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;)V

    :cond_3
    return-object v7
.end method

.method public updateLayout()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard;->mGridLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard;->getSpanSize()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard;->mGridLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/GridLayoutManager;->w1(I)V

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;

    if-eqz p0, :cond_3

    const/4 v1, 0x1

    if-le v0, v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p0, v1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;->setIsGrid(Z)V

    :cond_3
    :goto_2
    return-void
.end method
