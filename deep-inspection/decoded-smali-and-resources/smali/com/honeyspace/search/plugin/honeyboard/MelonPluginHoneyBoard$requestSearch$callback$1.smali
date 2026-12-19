.class public final Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->requestSearch(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;ZILcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $boardView:Landroid/view/View;

.field final synthetic $context:Landroid/content/Context;

.field final synthetic $isPreview:Z

.field final synthetic $searchCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;

.field final synthetic this$0:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;ZLcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;Landroid/view/View;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;

    iput-boolean p2, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->$isPreview:Z

    iput-object p3, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->$searchCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;

    iput-object p4, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->$boardView:Landroid/view/View;

    iput-object p5, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getNoResultStr(Z)Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getNoResultStr - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->$context:Landroid/content/Context;

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const v0, 0x7f1301ef

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    const v0, 0x7f1301f4

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->$context:Landroid/content/Context;

    const p1, 0x7f1301f3

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public makeBeeContent(Lc9/i0;)Lcom/honeyspace/search/plugin/honeyboard/BeeContent;
    .locals 7

    const-string v0, "content"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;

    const-string v0, "makeBeeContent"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of p0, p1, Lc9/o;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    move-object p0, p1

    check-cast p0, Lc9/o;

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    if-eqz p0, :cond_2

    iget-object v2, p0, Lc9/i0;->a:Ljava/lang/String;

    iget-object v3, p1, Lc9/i0;->b:Ljava/lang/String;

    iget-object p0, p1, Lc9/i0;->g:Landroid/net/Uri;

    if-eqz p0, :cond_1

    new-instance v1, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;

    invoke-direct {v1, p0, v0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;-><init>(Landroid/net/Uri;Ljava/lang/String;)V

    move-object v4, v1

    goto :goto_1

    :cond_1
    move-object v4, v0

    :goto_1
    check-cast p1, Lc9/o;

    iget-object v5, p1, Lc9/o;->n:Ljava/lang/String;

    iget-object v6, p1, Lc9/o;->m:Ljava/lang/String;

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-object v0
.end method

.method public onSearchFinished()V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;

    const-string v1, "onSearchFinished"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;

    invoke-static {v0}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->access$getMAdapter$p(Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;)Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;

    iget-boolean v2, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->$isPreview:Z

    iget-object v3, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->$searchCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->$boardView:Landroid/view/View;

    invoke-virtual {v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->getItemCount()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "onSearchFinished - "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->getItemCount()I

    move-result v0

    if-lez v0, :cond_0

    if-eqz v3, :cond_0

    const/4 v0, 0x0

    invoke-interface {v3, p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;->responseSearchPreview(Landroid/view/View;Landroid/os/Bundle;)V

    :cond_0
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

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onSearchResult - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard$requestSearch$callback$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;

    invoke-static {p0}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;->access$getMAdapter$p(Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyBoard;)Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->setItems(Ljava/util/List;)V

    :cond_0
    return-void
.end method
