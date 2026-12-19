.class Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/cocktailbar/CocktailHost$ICallbackListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->getCallbackListener()Lcom/samsung/android/cocktailbar/CocktailHost$ICallbackListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChangeVisibleEdgeService(ZI)V
    .locals 1

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lhk/j;->j(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    :cond_0
    const-string p2, "onChangeVisibleEdgeService: "

    const-string v0, "Edge.CocktailHostController"

    invoke-static {p2, p1, v0}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setVisibleByEdgePolicy(Z)V

    return-void
.end method

.method public onCloseCocktail(III)V
    .locals 0

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lhk/j;->j(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    :cond_0
    const-string p2, "onCloseCocktail: "

    const-string p3, "Edge.CocktailHostController"

    invoke-static {p2, p1, p3}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->a(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->e(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->collapseTray(I)V

    return-void
.end method

.method public onNotePauseComponent(Landroid/content/ComponentName;)V
    .locals 0

    return-void
.end method

.method public onNoteResumeComponent(Landroid/content/ComponentName;)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/j;->j(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->f(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->sendOnNoteResumeComponent(Landroid/content/ComponentName;)V

    return-void
.end method

.method public onNotifyKeyguardState(ZI)V
    .locals 0

    const-string p0, "onNotifyKeyguardState: enable : "

    const-string p2, "Edge.CocktailHostController"

    invoke-static {p0, p1, p2}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method public onNotifyWakeUpModeState(ZII)V
    .locals 0

    return-void
.end method

.method public onPackageSuspendChanged(Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/j;->j(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v0

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->isPackageSuspended()Z

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onPackageSuspend : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Edge.CocktailHostController"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->c(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lwk/i;

    move-result-object p0

    invoke-virtual {p0, v0}, Lwk/i;->d(I)Lcl/d;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcl/d;->b()V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcl/d;->s()V

    :goto_0
    return-void
.end method

.method public onPartiallyUpdateCocktail(ILandroid/widget/RemoteViews;I)V
    .locals 1

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lhk/j;->j(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-void

    :cond_0
    const-string p3, "onPartiallyUpdateCocktail: "

    const-string v0, "Edge.CocktailHostController"

    invoke-static {p3, p1, v0}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    if-eqz p2, :cond_1

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->c(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lwk/i;

    move-result-object p3

    if-eqz p3, :cond_1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->c(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lwk/i;

    move-result-object p0

    invoke-virtual {p0, p1}, Lwk/i;->d(I)Lcl/d;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1, p2}, Lwk/i;->A(Lcl/d;Landroid/widget/RemoteViews;)V

    :cond_1
    return-void
.end method

.method public onPartiallyUpdateHelpView(ILandroid/widget/RemoteViews;I)V
    .locals 1

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lhk/j;->j(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-void

    :cond_0
    const-string p3, "onPartiallyUpdateHelpView: "

    const-string v0, "Edge.CocktailHostController"

    invoke-static {p3, p1, v0}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    if-eqz p2, :cond_3

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->c(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lwk/i;

    move-result-object p3

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->c(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lwk/i;

    move-result-object p3

    invoke-virtual {p3, p1}, Lwk/i;->d(I)Lcl/d;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    :cond_2
    invoke-virtual {p1, p2}, Lcl/d;->x(Landroid/widget/RemoteViews;)V

    invoke-virtual {p1}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->requestUpdateDescriptionLayout(Lcom/samsung/android/cocktailbar/Cocktail;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onRemoveCocktail(II)V
    .locals 1

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lhk/j;->j(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    :cond_0
    const-string p2, "onRemoveCocktail: "

    const-string v0, "Edge.CocktailHostController"

    invoke-static {p2, p1, v0}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->a(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->c(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lwk/i;

    move-result-object p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->e(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->prepareRemovePanel(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->c(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lwk/i;

    move-result-object p0

    invoke-virtual {p0, p1}, Lwk/i;->v(I)V

    goto :goto_0

    :cond_1
    const-string p0, "onRemoveCocktail: panel manager invalid "

    invoke-static {p0, p1, v0}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onSendExtraDataToCocktailBar(Landroid/os/Bundle;I)V
    .locals 0

    return-void
.end method

.method public onSetDisableTickerView(II)V
    .locals 0

    return-void
.end method

.method public onSetPullToRefresh(IILandroid/app/PendingIntent;)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/j;->j(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "onSetPullToRefresh: "

    const-string v1, "Edge.CocktailHostController"

    invoke-static {v0, p1, v1}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->c(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lwk/i;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->c(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lwk/i;

    move-result-object p0

    invoke-virtual {p0, p1}, Lwk/i;->d(I)Lcl/d;

    move-result-object p0

    instance-of p1, p0, Lcl/h;

    if-eqz p1, :cond_5

    check-cast p0, Lcl/h;

    iget-object p1, p0, Lcl/h;->A:Lcl/f;

    instance-of v0, p1, Lcl/m;

    if-eqz v0, :cond_5

    check-cast p1, Lcl/m;

    iget-object p0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    iget-object v0, p1, Lcl/m;->j:Landroid/view/View;

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/AbsListView;

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    check-cast v0, Landroid/widget/AbsListView;

    iget-object v1, p1, Lcl/m;->n:Landroid/util/SparseArray;

    if-eqz p3, :cond_4

    invoke-virtual {v1, p2, p3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    invoke-virtual {p1, p0}, Lcl/m;->m(Lcom/samsung/android/cocktailbar/Cocktail;)V

    iget-object p0, p1, Lcl/m;->j:Landroid/view/View;

    invoke-virtual {p1, p0}, Lcl/m;->t(Landroid/view/View;)V

    goto :goto_0

    :cond_4
    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->remove(I)V

    invoke-virtual {p1, p0}, Lcl/m;->m(Lcom/samsung/android/cocktailbar/Cocktail;)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/AbsListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public onShowCocktail(II)V
    .locals 1

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lhk/j;->j(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    :cond_0
    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->a(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    move-result-object p2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->e(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->isExpandableTray()Z

    move-result p0

    const/4 v0, 0x1

    invoke-virtual {p2, p1, p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;->sendShowCocktail(IZI)V

    return-void
.end method

.method public onSwitchDefaultCocktail(I)V
    .locals 0

    return-void
.end method

.method public onUpdateCocktail(ILcom/samsung/android/cocktailbar/Cocktail;I)V
    .locals 1

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lhk/j;->j(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-void

    :cond_0
    const-string p3, "onUpdateCocktail: "

    const-string v0, "Edge.CocktailHostController"

    invoke-static {p3, p1, v0}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lhk/j;->h(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_1

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lhk/j;->p(Landroid/content/Context;)V

    :cond_1
    invoke-virtual {p2}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailInfo()Lcom/samsung/android/cocktailbar/CocktailInfo;

    move-result-object p3

    if-nez p3, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onUpdateCocktail: getCocktailInfo is null - "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->c(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lwk/i;

    move-result-object p3

    invoke-virtual {p3, p1}, Lwk/i;->d(I)Lcl/d;

    move-result-object p3

    if-nez p3, :cond_3

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->e(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->handleUpdateCocktail(Lcom/samsung/android/cocktailbar/Cocktail;)V

    goto :goto_0

    :cond_3
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->a(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    move-result-object p0

    invoke-virtual {p0, p2, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;->sendUpdateCocktail(Lcom/samsung/android/cocktailbar/Cocktail;I)V

    :goto_0
    return-void
.end method

.method public onUpdateToolLauncher(I)V
    .locals 0

    return-void
.end method

.method public onViewDataChanged(III)V
    .locals 1

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lhk/j;->j(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-void

    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "onViewDataChanged : cocktailId = "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " viewId = "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "Edge.CocktailHostController"

    invoke-static {v0, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->c(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lwk/i;

    move-result-object p3

    invoke-virtual {p3, p1}, Lwk/i;->d(I)Lcl/d;

    move-result-object p1

    instance-of p3, p1, Lcl/h;

    if-eqz p3, :cond_2

    check-cast p1, Lcl/h;

    iget-object p3, p1, Lcl/h;->A:Lcl/f;

    instance-of v0, p3, Lcl/m;

    if-eqz v0, :cond_1

    check-cast p3, Lcl/m;

    invoke-virtual {p3, p2}, Lcl/m;->u(I)V

    :cond_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->viewDataChanged(Lcl/h;I)V

    :cond_2
    return-void
.end method
