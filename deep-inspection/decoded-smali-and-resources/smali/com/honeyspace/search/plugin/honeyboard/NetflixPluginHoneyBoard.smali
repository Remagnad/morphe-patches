.class public final Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;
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
.field private layoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

.field private mAdapter:Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;

.field private netflixManager:Lf9/l0;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;-><init>()V

    return-void
.end method

.method public static final synthetic access$getMAdapter$p(Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;)Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;

    return-object p0
.end method

.method public static final synthetic access$getNetflixManager$p(Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;)Lf9/l0;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->netflixManager:Lf9/l0;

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

    const v0, 0x7f0b00d5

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

    const v0, 0x7f0b00d4

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    :goto_1
    return p0
.end method


# virtual methods
.method public getBeeVisibility()I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getPluginContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_1

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/datamodel/BeeSearchableManager;

    invoke-direct {v0, p0}, Lcom/honeyspace/search/plugin/honeyboard/datamodel/BeeSearchableManager;-><init>(Landroid/content/Context;)V

    const-string p0, "com.netflix.mediaclient"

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

    const v0, 0x7f0b00d3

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

    const v0, 0x7f0b00d2

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    :goto_1
    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "NetflixPluginHoneyBoard"

    return-object p0
.end method

.method public makeBoardView(Landroid/view/View;Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Landroid/view/View;
    .locals 11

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

    move-result-object v3

    if-eqz v3, :cond_0

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;

    invoke-direct {v0, v3}, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getBoardCallback()Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->setPluginCallback(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V

    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->getSpanSize()I

    move-result v2

    invoke-direct {v1, v2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(I)V

    iput-object v1, v6, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->layoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0, v1}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->setAdapter(Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;)V

    iput-object v0, v6, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0705a7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f0705a8

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    invoke-virtual {p0, v0, v2, v1, v4}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->setPaddingToRecyclerView(IIII)V

    new-instance v9, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;

    invoke-direct {v9, v3}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;-><init>(Landroid/content/Context;)V

    new-instance v10, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;

    move-object v0, v10

    move-object v1, p0

    move v2, p3

    move-object/from16 v4, p5

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;-><init>(Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;ZLandroid/content/Context;Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;Landroid/view/View;)V

    invoke-virtual {v9, p2}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;->getNetflixEngine(Ljava/lang/String;)Lg9/f0;

    move-result-object v1

    move-object v0, p0

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, v10

    invoke-super/range {v0 .. v5}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->startSearch(Lg9/f0;Ljava/lang/String;ZILcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;)V

    :cond_0
    return-object v7
.end method

.method public onBind()V
    .locals 0

    invoke-super {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->onBind()V

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->netflixManager:Lf9/l0;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lf9/l0;->a()V

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/content/Context;Landroid/content/Context;)V
    .locals 1

    const-string v0, "kbdContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pluginContext"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->onCreate(Landroid/content/Context;Landroid/content/Context;)V

    new-instance p1, Lf9/l0;

    invoke-direct {p1, p2}, Lf9/l0;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->netflixManager:Lf9/l0;

    return-void
.end method

.method public onUnbind()V
    .locals 0

    invoke-super {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->onUnbind()V

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->netflixManager:Lf9/l0;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lf9/l0;->d()V

    :cond_0
    return-void
.end method

.method public requestSearchPreview(Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Z
    .locals 1

    const-string v0, "boardRequestInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pluginSearchCallback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->netflixManager:Lf9/l0;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lf9/l0;->a()V

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->requestSearchPreview(Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Z

    move-result p0

    return p0
.end method

.method public updateLayout()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->layoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->getSpanSize()I

    move-result p0

    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/GridLayoutManager;->w1(I)V

    :goto_0
    return-void
.end method
