.class public final Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;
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
.field private mAdapter:Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;

.field private mBoardSize:Landroid/util/Size;

.field private mIsDimmed:Z

.field private mIsPreview:Z

.field private mLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;-><init>()V

    new-instance v0, Landroid/util/Size;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/util/Size;-><init>(II)V

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mBoardSize:Landroid/util/Size;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->makeBoardView$lambda$6$lambda$5$lambda$4(Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;Landroid/view/View;)V

    return-void
.end method

.method public static final synthetic access$getMAdapter$p(Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;)Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;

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

    const v0, 0x7f0b00cd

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

    const v0, 0x7f0b00cc

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    :goto_1
    return p0
.end method

.method private final isReadMediaPermissionGranted(Landroid/content/Context;)Z
    .locals 0

    const-string p0, "android.permission.READ_MEDIA_IMAGES"

    .line 1
    invoke-virtual {p1, p0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "android.permission.READ_MEDIA_VIDEO"

    .line 2
    invoke-virtual {p1, p0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isReadMediaPermissionGranted(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)Z
    .locals 1

    const-string p0, "android.permission.READ_MEDIA_IMAGES"

    const-string v0, "android.permission.READ_MEDIA_VIDEO"

    .line 3
    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    .line 4
    invoke-interface {p1, p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->checkPermissions([Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static final makeBoardView$lambda$6$lambda$5$lambda$4(Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getBoardCallback()Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->isReadMediaPermissionGranted(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-interface {p1}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->switchToDefaultBoard()V

    :cond_0
    return-void
.end method

.method private final requestSearch(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)V
    .locals 8

    const-string v0, "requestSearch"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;

    invoke-direct {v0, p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;-><init>(Landroid/content/Context;)V

    new-instance v7, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard$requestSearch$callback$1;

    move-object v1, v7

    move-object v2, p0

    move v3, p4

    move-object v4, p6

    move-object v5, p2

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard$requestSearch$callback$1;-><init>(Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;ZLcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;Landroid/view/View;Landroid/content/Context;)V

    invoke-virtual {v0, p3}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;->getGalleryEngine(Ljava/lang/String;)Lg9/f0;

    move-result-object v2

    if-eqz v2, :cond_0

    move-object v1, p0

    move-object v3, p3

    move v4, p4

    move v5, p5

    move-object v6, v7

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->startSearch(Lg9/f0;Ljava/lang/String;ZILcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;)V

    sget-object p1, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    const-string p1, "engine null"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private final updateItemWidthAndPadding(Landroid/content/Context;Landroid/util/Size;IZ)V
    .locals 4

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isPortrait()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isFloating()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const v1, 0x7f070592

    goto :goto_1

    :cond_1
    :goto_0
    const v1, 0x7f070591

    :goto_1
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isPortrait()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isFloating()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    const v2, 0x7f07058c

    goto :goto_3

    :cond_3
    :goto_2
    const v2, 0x7f07058b

    :goto_3
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isPortrait()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isFloating()Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_4

    :cond_4
    const v3, 0x7f070590

    goto :goto_5

    :cond_5
    :goto_4
    const v3, 0x7f07058f

    :goto_5
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isPortrait()Z

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isFloating()Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_6

    :cond_6
    const v3, 0x7f07058e

    goto :goto_7

    :cond_7
    :goto_6
    const v3, 0x7f07058d

    :goto_7
    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p2

    add-int v3, v2, p1

    sub-int/2addr p2, v3

    mul-int/lit8 v3, p3, 0x8

    add-int/lit8 p3, p3, -0x1

    add-int/2addr p3, v3

    div-int/2addr p2, p3

    if-nez p4, :cond_8

    div-int/lit8 p3, p2, 0x2

    sub-int/2addr v2, p3

    sub-int/2addr v0, p3

    sub-int/2addr p1, p3

    sub-int/2addr v1, p3

    invoke-virtual {p0, v2, v0, p1, v1}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->setPaddingToRecyclerView(IIII)V

    goto :goto_8

    :cond_8
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1, p1, p1}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->setPaddingToRecyclerView(IIII)V

    :goto_8
    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;

    if-eqz p0, :cond_9

    mul-int/lit8 p2, p2, 0x8

    invoke-virtual {p0, p2}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;->setItemWidth(I)V

    :cond_9
    return-void
.end method


# virtual methods
.method public getBeeVisibility()I
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mIsDimmed:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public getBoardView(Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;)Landroid/view/View;
    .locals 2

    const-string v0, "boardRequestInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;->getBoardSize()Landroid/util/Size;

    move-result-object v0

    const-string v1, "boardRequestInfo.boardSize"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mBoardSize:Landroid/util/Size;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mIsPreview:Z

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

    const v0, 0x7f0b00cb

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

    const v0, 0x7f0b00ca

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    :goto_1
    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "GalleryPluginHoneyBoard"

    return-object p0
.end method

.method public makeBoardView(Landroid/view/View;Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Landroid/view/View;
    .locals 7

    const-string p4, "boardView"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "keyword"

    invoke-static {p2, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "makeBoardView"

    invoke-static {p0, p4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getPluginContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_5

    new-instance p4, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;

    invoke-direct {p4, v1}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getBoardCallback()Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    move-result-object v0

    invoke-virtual {p4, v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->setPluginCallback(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V

    invoke-virtual {p0, p4}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->setAdapter(Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;)V

    iput-object p4, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->getSpanSize()I

    move-result p4

    new-instance v0, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-direct {v0, p4}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(I)V

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0, v0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mBoardSize:Landroid/util/Size;

    invoke-direct {p0, v1, v0, p4, p3}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->updateItemWidthAndPadding(Landroid/content/Context;Landroid/util/Size;IZ)V

    invoke-direct {p0, v1}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->isReadMediaPermissionGranted(Landroid/content/Context;)Z

    move-result p4

    if-nez p4, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getKBDContext()Landroid/content/Context;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isOpenTheme()Z

    move-result p4

    if-eqz p4, :cond_0

    new-instance p4, Lcom/honeyspace/search/plugin/honeyboard/PluginOpenTheme;

    invoke-direct {p4, p2}, Lcom/honeyspace/search/plugin/honeyboard/PluginOpenTheme;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    new-instance p4, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;

    invoke-direct {p4}, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;-><init>()V

    goto :goto_0

    :cond_1
    new-instance p4, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;

    invoke-direct {p4}, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;-><init>()V

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getNotiContainer()Landroid/view/View;

    move-result-object p2

    const/4 v0, 0x1

    if-eqz p2, :cond_2

    const v2, 0x7f0a0383

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    if-eqz p2, :cond_2

    new-array v2, v0, [Ljava/lang/Object;

    const v3, 0x7f1301ec

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const v3, 0x7f1301ee

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getNotiContainer()Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_3

    const v2, 0x7f0a00f3

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    if-eqz p2, :cond_3

    const v2, 0x7f1301ed

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(I)V

    new-instance v2, Le2/a;

    const/16 v3, 0x9

    invoke-direct {v2, v3, p0}, Le2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-interface {p4, v1, p2}, Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;->setButtonStyle(Landroid/content/Context;Landroid/widget/Button;)V

    new-instance p4, Landroid/util/TypedValue;

    invoke-direct {p4}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07059a

    invoke-virtual {v1, v2, p4, v0}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    invoke-virtual {p4}, Landroid/util/TypedValue;->getFloat()F

    move-result p4

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mBoardSize:Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p4

    float-to-int p4, v0

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setMaxWidth(I)V

    :cond_3
    const/4 p2, 0x3

    invoke-virtual {p0, p2}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->updateResultView(I)V

    if-eqz p3, :cond_5

    if-eqz p5, :cond_5

    const/4 p0, 0x0

    invoke-interface {p5, p1, p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;->responseSearchPreview(Landroid/view/View;Landroid/os/Bundle;)V

    goto :goto_1

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->getPreviewContentsLimit()I

    move-result v5

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->requestSearch(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)V

    :cond_5
    :goto_1
    return-object p1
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

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mBoardSize:Landroid/util/Size;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mIsPreview:Z

    invoke-super {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->requestSearchPreview(Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Z

    move-result p0

    return p0
.end method

.method public updateLayout()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mAdapter:Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->getSpanSize()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/GridLayoutManager;->w1(I)V

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getPluginContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v2, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mBoardSize:Landroid/util/Size;

    iget-boolean v3, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mIsPreview:Z

    invoke-direct {p0, v1, v2, v0, v3}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->updateItemWidthAndPadding(Landroid/content/Context;Landroid/util/Size;IZ)V

    :cond_2
    :goto_1
    return-void
.end method

.method public updateState(Ljava/lang/String;)V
    .locals 1

    const-string v0, "configData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->updateState(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getConfiguration(Ljava/lang/String;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->getEditorContentType()I

    move-result p1

    invoke-static {p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;->isImageSupported(I)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->mIsDimmed:Z

    return-void
.end method
