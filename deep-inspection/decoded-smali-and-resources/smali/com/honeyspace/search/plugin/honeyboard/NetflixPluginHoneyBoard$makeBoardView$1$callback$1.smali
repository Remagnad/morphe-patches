.class public final Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->makeBoardView(Landroid/view/View;Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $boardView:Landroid/view/View;

.field final synthetic $isPreview:Z

.field final synthetic $pluginContext:Landroid/content/Context;

.field final synthetic $searchCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;

.field final synthetic this$0:Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;ZLandroid/content/Context;Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;

    iput-boolean p2, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->$isPreview:Z

    iput-object p3, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->$pluginContext:Landroid/content/Context;

    iput-object p4, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->$searchCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;

    iput-object p5, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->$boardView:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getNoResultStr(Z)Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getNoResultStr - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->$pluginContext:Landroid/content/Context;

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const v0, 0x7f1301f2

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    const v0, 0x7f1301f4

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "{\n                      \u2026  )\n                    }"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->$pluginContext:Landroid/content/Context;

    const p1, 0x7f1301f3

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "{\n                      \u2026lt)\n                    }"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    return-object p0
.end method

.method public makeBeeContent(Lc9/i0;)Lcom/honeyspace/search/plugin/honeyboard/BeeContent;
    .locals 3

    const-string v0, "content"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;

    const-string v0, "makeBeeContent"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;

    invoke-virtual {p1}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lc9/i0;->i:Landroid/content/Intent;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    :cond_0
    const-string v1, ""

    :cond_1
    iget-object p1, p1, Lc9/i0;->g:Landroid/net/Uri;

    if-nez p1, :cond_2

    sget-object p1, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    :cond_2
    const-string v2, "content.iconUri ?: Uri.EMPTY"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, v1, p1}, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    return-object p0
.end method

.method public onSearchFinished()V
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;

    iget-boolean v1, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->$isPreview:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onSearchFinished - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->$isPreview:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;

    invoke-static {v0}, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->access$getMAdapter$p(Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;)Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;

    iget-object v2, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->$pluginContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->$searchCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;

    iget-object v5, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->$boardView:Landroid/view/View;

    invoke-virtual {v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->getItemCount()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->getItemCount()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0705a6

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    mul-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0, v0, v0, v0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->setPaddingToRecyclerView(IIII)V

    if-eqz v4, :cond_0

    const/4 v0, 0x0

    invoke-interface {v4, v5, v0}, Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;->responseSearchPreview(Landroid/view/View;Landroid/os/Bundle;)V

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;

    invoke-static {p0}, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->access$getNetflixManager$p(Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;)Lf9/l0;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lf9/l0;->d()V

    :cond_1
    return-void
.end method

.method public onSearchResult(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/search/plugin/honeyboard/BeeContent;",
            ">;)V"
        }
    .end annotation

    const-string v0, "list"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onSearchResult - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard$makeBoardView$1$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;

    invoke-static {p0}, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;->access$getMAdapter$p(Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoard;)Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->setItems(Ljava/util/List;)V

    :cond_0
    return-void
.end method
