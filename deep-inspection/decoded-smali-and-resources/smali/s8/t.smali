.class public final Ls8/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/transition/WidgetInteraction;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public transitionManager:Lcom/honeyspace/transition/ShellTransitionManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "WidgetInteractionImpl"

    iput-object v0, p0, Ls8/t;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final findHostViewAncestor(Landroid/view/View;)Landroid/appwidget/AppWidgetHostView;
    .locals 3

    const/4 v0, 0x0

    move-object v1, v0

    :goto_0
    if-eqz p1, :cond_2

    instance-of v2, p1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-eqz v2, :cond_0

    instance-of v2, p1, Landroid/appwidget/AppWidgetHostView;

    if-eqz v2, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[findHostViewAncestor] - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v1, p1

    check-cast v1, Landroid/appwidget/AppWidgetHostView;

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of v2, p1, Landroid/view/View;

    if-eqz v2, :cond_1

    check-cast p1, Landroid/view/View;

    goto :goto_0

    :cond_1
    move-object p1, v0

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method public final getActivityLaunchOptions(Landroid/appwidget/AppWidgetHostView;)Landroid/app/ActivityOptions;
    .locals 3

    const-string v0, "hostView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v0}, Lcom/honeyspace/sdk/transition/SearchableView;->getContainerItemId()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Lcom/honeyspace/sdk/transition/SearchableView;->getContainerItemId()I

    move-result v0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[getActivityLaunchOptions] hostView-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", cookieId-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v1, Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    invoke-direct {v1, v0}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;-><init>(I)V

    sget-object v0, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->WIDGET_LAUNCH:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    invoke-virtual {v1, v0}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object p1

    iget-object v0, p0, Ls8/t;->transitionManager:Lcom/honeyspace/transition/ShellTransitionManager;

    const-string v1, "transitionManager"

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0, v2}, Lcom/honeyspace/transition/ShellTransitionManager;->handleOnGoingTransitionBeforeStart(Ljava/lang/Runnable;)Z

    iget-object p0, p0, Ls8/t;->transitionManager:Lcom/honeyspace/transition/ShellTransitionManager;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/ShellTransitionManager;->getActivityLaunchOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;->getOptions()Landroid/app/ActivityOptions;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final getLaunchCookie(Landroid/appwidget/AppWidgetHostView;)Landroid/os/IBinder;
    .locals 3

    const-string v0, "hostView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v0}, Lcom/honeyspace/sdk/transition/SearchableView;->getContainerItemId()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Lcom/honeyspace/sdk/transition/SearchableView;->getContainerItemId()I

    move-result v0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[getLaunchCookie] cookie-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", hostView-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/transition/utils/ObjectWrapper;->Companion:Lcom/honeyspace/transition/utils/ObjectWrapper$Companion;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/utils/ObjectWrapper$Companion;->wrap(Ljava/lang/Object;)Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ls8/t;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final setWidgetViewIdForConfigActivity(ILjava/lang/String;)V
    .locals 1

    const-string v0, "packageName"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ls8/t;->transitionManager:Lcom/honeyspace/transition/ShellTransitionManager;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getWidgetIdHolder()Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->setViewId(I)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;->setPackageName(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p0, "transitionManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
