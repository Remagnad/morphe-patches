.class public abstract Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;
.super Landroid/app/Service;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/honeyboard/plugins/board/PluginHoneyBoard;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$Companion;,
        Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$Companion;

.field private static final EMPTY_STR:Ljava/lang/String; = ""


# instance fields
.field private final TAG:Ljava/lang/String;

.field private boardCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

.field private isFloating:Z

.field private isOpenTheme:Z

.field private kBDContext:Landroid/content/Context;

.field private mBoardView:Landroid/view/View;

.field private mIsViewExpanded:Z

.field private mLoadingContainer:Landroid/view/View;

.field private mPreviousKeyword:Ljava/lang/String;

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private noResultsView:Landroid/widget/TextView;

.field private notiContainer:Landroid/view/View;

.field private pluginContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->Companion:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const-string v0, "BasePluginHoneyboard_HS"

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->TAG:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$getTAG$p(Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->TAG:Ljava/lang/String;

    return-object p0
.end method

.method private final makeBoardView(Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Landroid/view/View;
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->TAG:Ljava/lang/String;

    const-string v1, "makeBoardView"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mBoardView:Landroid/view/View;

    if-eqz v0, :cond_2

    if-nez p2, :cond_2

    .line 3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 4
    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mPreviousKeyword:Ljava/lang/String;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5
    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    .line 6
    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->updateLayout()V

    return-object v0

    .line 7
    :cond_1
    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mPreviousKeyword:Ljava/lang/String;

    .line 8
    :cond_2
    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->pluginContext:Landroid/content/Context;

    const v1, 0x7f0d0129

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a0425

    .line 9
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const v1, 0x7f0a02e0

    .line 10
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mLoadingContainer:Landroid/view/View;

    const v1, 0x7f0a037c

    .line 11
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->noResultsView:Landroid/widget/TextView;

    const v1, 0x7f0a0382

    .line 12
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->notiContainer:Landroid/view/View;

    .line 13
    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mBoardView:Landroid/view/View;

    .line 14
    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->kBDContext:Landroid/content/Context;

    if-eqz v0, :cond_4

    .line 15
    iget-boolean v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isOpenTheme:Z

    if-eqz v1, :cond_3

    new-instance v1, Lcom/honeyspace/search/plugin/honeyboard/PluginOpenTheme;

    invoke-direct {v1, v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginOpenTheme;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_3
    new-instance v1, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;

    invoke-direct {v1}, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;-><init>()V

    goto :goto_0

    .line 16
    :cond_4
    new-instance v1, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;

    invoke-direct {v1}, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;-><init>()V

    .line 17
    :goto_0
    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->noResultsView:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 18
    invoke-interface {v1, v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;->setNoResultsTextColor(Landroid/widget/TextView;)V

    .line 19
    :cond_5
    iget-object v3, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mBoardView:Landroid/view/View;

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    move-object v2, p0

    move-object v4, p1

    move v5, p2

    move v6, p3

    move-object v7, p4

    invoke-virtual/range {v2 .. v7}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->makeBoardView(Landroid/view/View;Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getApiVersion()I
    .locals 0

    const/4 p0, 0x4

    return p0
.end method

.method public getBeeVisibility()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final getBoardCallback()Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->boardCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    return-object p0
.end method

.method public getBoardView(Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;)Landroid/view/View;
    .locals 3

    const-string v0, "boardRequestInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getBoardView: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "board_search_term"

    invoke-virtual {p1, v0}, Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->makeBoardView(Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final getKBDContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->kBDContext:Landroid/content/Context;

    return-object p0
.end method

.method public final getMPreviousKeyword()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mPreviousKeyword:Ljava/lang/String;

    return-object p0
.end method

.method public final getNotiContainer()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->notiContainer:Landroid/view/View;

    return-object p0
.end method

.method public final getPluginContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->pluginContext:Landroid/content/Context;

    return-object p0
.end method

.method public abstract getPreviewContentsLimit()I
.end method

.method public getVersion()I
    .locals 0

    const/4 p0, 0x3

    return p0
.end method

.method public final isFloating()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isFloating:Z

    return p0
.end method

.method public isNotSupported()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final isOpenTheme()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isOpenTheme:Z

    return p0
.end method

.method public final isPortrait()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->kBDContext:Landroid/content/Context;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    if-eqz p0, :cond_0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method

.method public isSecureBoard()Z
    .locals 0

    invoke-super {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginHoneyBoard;->isSecureBoard()Z

    move-result p0

    return p0
.end method

.method public abstract makeBoardView(Landroid/view/View;Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Landroid/view/View;
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 1
    const-string p0, "intent"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public onBind()V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->TAG:Ljava/lang/String;

    const-string v1, "onBind"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    .line 3
    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mPreviousKeyword:Ljava/lang/String;

    return-void
.end method

.method public onCreate(Landroid/content/Context;Landroid/content/Context;)V
    .locals 2

    const-string v0, "kbdContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pluginContext"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->TAG:Ljava/lang/String;

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->kBDContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->pluginContext:Landroid/content/Context;

    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

.method public onFinishInputView()V
    .locals 0

    invoke-super {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginHoneyBoard;->onFinishInputView()V

    return-void
.end method

.method public onStartInputView(Z)V
    .locals 0

    invoke-super {p0, p1}, Lcom/samsung/android/honeyboard/plugins/board/PluginHoneyBoard;->onStartInputView(Z)V

    return-void
.end method

.method public onUnbind()V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->TAG:Ljava/lang/String;

    const-string v0, "onUnbind"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public pause()V
    .locals 0

    return-void
.end method

.method public requestExpressionHeaderView()Landroid/view/View;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public requestSearchKeywords(Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Z
    .locals 1

    const-string v0, "boardRequestInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pluginSearchCallback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "requestSearchKeywords: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public requestSearchPreview(Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Z
    .locals 3

    const-string v0, "boardRequestInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pluginSearchCallback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "requestSearchPreview: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginSearchCallbackWrapper;

    invoke-direct {v0, p2}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginSearchCallbackWrapper;-><init>(Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)V

    const-string p2, "board_search_term"

    invoke-virtual {p1, p2}, Lcom/samsung/android/honeyboard/plugins/board/BoardRequestInfo;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "keyword"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->getPreviewContentsLimit()I

    move-result p2

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1, p2, v0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->makeBoardView(Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Landroid/view/View;

    return v1
.end method

.method public resume()V
    .locals 0

    return-void
.end method

.method public final setAdapter(Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;)V
    .locals 1

    const-string v0, "adapter"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mIsViewExpanded:Z

    invoke-virtual {p1, v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->setExpandedStatus(Z)V

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    :goto_0
    return-void
.end method

.method public final setBoardCallback(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->boardCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    return-void
.end method

.method public final setFloating(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isFloating:Z

    return-void
.end method

.method public final setKBDContext(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->kBDContext:Landroid/content/Context;

    return-void
.end method

.method public final setLayoutManager(Landroidx/recyclerview/widget/x1;)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    :goto_0
    return-void
.end method

.method public final setMPreviousKeyword(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mPreviousKeyword:Ljava/lang/String;

    return-void
.end method

.method public final setNotiContainer(Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->notiContainer:Landroid/view/View;

    return-void
.end method

.method public final setOpenTheme(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isOpenTheme:Z

    return-void
.end method

.method public final setPaddingToRecyclerView(IIII)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/view/View;->setPadding(IIII)V

    :cond_0
    return-void
.end method

.method public setPluginBeeCallback(Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;)V
    .locals 0

    const-string p0, "pluginBeeCallback"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public setPluginBoardCallback(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V
    .locals 1

    const-string v0, "pluginBoardCallback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;

    invoke-direct {v0, p1}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;-><init>(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->boardCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    return-void
.end method

.method public final setPluginContext(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->pluginContext:Landroid/content/Context;

    return-void
.end method

.method public final startSearch(Lg9/f0;Ljava/lang/String;ZILcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;)V
    .locals 12

    move-object v3, p0

    const-string v0, "engine"

    move-object v2, p1

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    move-object/from16 v4, p5

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v3, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->TAG:Ljava/lang/String;

    const-string v1, "startSearch"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, v3, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->kBDContext:Landroid/content/Context;

    if-eqz v1, :cond_0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    new-instance v11, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;

    const/4 v7, 0x0

    move-object v0, v11

    move-object v2, p1

    move-object v3, p0

    move-object/from16 v4, p5

    move v5, p3

    move/from16 v6, p4

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;-><init>(Landroid/content/Context;Lg9/f0;Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;ZILkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    const/4 v1, 0x0

    move-object p0, v8

    move-object p1, v9

    move-object p2, v10

    move-object p3, v11

    move/from16 p4, v0

    move-object/from16 p5, v1

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public abstract updateLayout()V
.end method

.method public final updateNoResultText(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->noResultsView:Landroid/widget/TextView;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public final updateResultView(I)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->TAG:Ljava/lang/String;

    const-string v1, "updateResultView s : "

    invoke-static {v1, p1, v0}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->noResultsView:Landroid/widget/TextView;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mLoadingContainer:Landroid/view/View;

    if-eqz v0, :cond_15

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->notiContainer:Landroid/view/View;

    if-nez v1, :cond_0

    goto/16 :goto_c

    :cond_0
    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_10

    const/4 v3, 0x1

    if-eq p1, v3, :cond_b

    const/4 v3, 0x2

    if-eq p1, v3, :cond_6

    const/4 v3, 0x3

    if-eq p1, v3, :cond_1

    goto/16 :goto_c

    :cond_1
    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->noResultsView:Landroid/widget/TextView;

    if-nez p1, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->notiContainer:Landroid/view/View;

    if-nez p0, :cond_5

    goto/16 :goto_c

    :cond_5
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_c

    :cond_6
    if-nez v0, :cond_7

    goto :goto_3

    :cond_7
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_3
    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p1, :cond_8

    goto :goto_4

    :cond_8
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_4
    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->noResultsView:Landroid/widget/TextView;

    if-nez p1, :cond_9

    goto :goto_5

    :cond_9
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_5
    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->notiContainer:Landroid/view/View;

    if-nez p0, :cond_a

    goto :goto_c

    :cond_a
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_c

    :cond_b
    if-nez v0, :cond_c

    goto :goto_6

    :cond_c
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_6
    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p1, :cond_d

    goto :goto_7

    :cond_d
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_7
    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->noResultsView:Landroid/widget/TextView;

    if-nez p1, :cond_e

    goto :goto_8

    :cond_e
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_8
    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->notiContainer:Landroid/view/View;

    if-nez p0, :cond_f

    goto :goto_c

    :cond_f
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_c

    :cond_10
    if-nez v0, :cond_11

    goto :goto_9

    :cond_11
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_9
    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p1, :cond_12

    goto :goto_a

    :cond_12
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_a
    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->noResultsView:Landroid/widget/TextView;

    if-nez p1, :cond_13

    goto :goto_b

    :cond_13
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_b
    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->notiContainer:Landroid/view/View;

    if-nez p0, :cond_14

    goto :goto_c

    :cond_14
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_15
    :goto_c
    return-void
.end method

.method public updateState(Ljava/lang/String;)V
    .locals 3

    const-string v0, "s"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfigCompat;->getConfiguration(Ljava/lang/String;)Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->pluginContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;->INSTANCE:Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;

    invoke-virtual {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->getThemeType()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;->getPluginHoneyBoardTheme(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->setTheme(I)V

    :cond_0
    sget-object v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;->INSTANCE:Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;

    invoke-virtual {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->getViewType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;->isFloatingMode(I)Z

    move-result v1

    iput-boolean v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isFloating:Z

    invoke-virtual {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->getThemeType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;->isOpenTheme(I)Z

    move-result v1

    iput-boolean v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->isOpenTheme:Z

    invoke-virtual {p1}, Lcom/samsung/android/honeyboard/plugins/config/HoneyBoardConfiguration;->getViewExpandStatus()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardUtils;->isViewExpanded(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mIsViewExpanded:Z

    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object p1

    instance-of v0, p1, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    iget-boolean p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->mIsViewExpanded:Z

    invoke-virtual {p1, p0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->setExpandedStatus(Z)V

    :cond_2
    return-void
.end method
