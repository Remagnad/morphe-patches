.class public final Lr8/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/HoneyScreenManager;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Ljava/lang/String;

.field public final h:Ljava/util/HashMap;

.field public honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final i:Ljava/util/Stack;

.field public final j:Landroid/view/animation/LinearInterpolator;

.field public k:Lr8/o;

.field public final l:Ljava/util/ArrayList;

.field public m:Z

.field public n:Landroid/animation/AnimatorSet;

.field public o:Z

.field public p:Lcom/honeyspace/sdk/HoneyState;

.field public q:Z

.field public r:Lum/a;

.field public final s:I

.field public spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public systemCotrollerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemController;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public t:Z

.field public final u:Lr8/a;

.field public final v:Lr8/a;


# direct methods
.method public constructor <init>()V
    .locals 3
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "HoneyScreenManagerImpl"

    iput-object v0, p0, Lr8/n;->e:Ljava/lang/String;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lr8/n;->h:Ljava/util/HashMap;

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lr8/n;->i:Ljava/util/Stack;

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    iput-object v0, p0, Lr8/n;->j:Landroid/view/animation/LinearInterpolator;

    new-instance v0, Lr8/o;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v2, v2, v1, v1}, Lr8/o;-><init>(ZZLcom/honeyspace/sdk/HoneyScreen;Landroid/animation/ValueAnimator;)V

    iput-object v0, p0, Lr8/n;->k:Lr8/o;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lr8/n;->l:Ljava/util/ArrayList;

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    iput-object v0, p0, Lr8/n;->p:Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iput v0, p0, Lr8/n;->s:I

    new-instance v0, Lr8/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lr8/a;-><init>(I)V

    iput-object v0, p0, Lr8/n;->u:Lr8/a;

    new-instance v0, Lr8/a;

    invoke-direct {v0, v2}, Lr8/a;-><init>(I)V

    iput-object v0, p0, Lr8/n;->v:Lr8/a;

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/HoneyScreen$Name;Z)V
    .locals 2

    sget-object v0, Lr8/d;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "clearScreenCujState not supported screen = "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    sget-object p0, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    sget-object p1, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->OPEN_ALL_APPS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/performance/JankWrapper;->cancel(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    sget-object p1, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->OPEN_ALL_APPS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/performance/JankWrapper;->end(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    goto :goto_0

    :cond_2
    sget-object p0, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    invoke-virtual {p0}, Lcom/honeyspace/common/performance/JankWrapper;->getCurrentCuj()Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->CLOSE_ALL_APPS_SWIPE:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    if-eq p1, v0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/common/performance/JankWrapper;->getCurrentCuj()Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->CLOSE_ALL_APPS_TO_HOME:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    if-ne p1, v0, :cond_5

    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/common/performance/JankWrapper;->getCurrentCuj()Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/performance/JankWrapper;->cancel(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/common/performance/JankWrapper;->getCurrentCuj()Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/performance/JankWrapper;->end(Lcom/honeyspace/common/performance/JankWrapper$CUJ;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public final b()Lcom/honeyspace/sdk/BackgroundManager;
    .locals 0

    iget-object p0, p0, Lr8/n;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "backgroundManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final c(Z)V
    .locals 4

    iget-object v0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lr8/n;->h:Ljava/util/HashMap;

    sget-object v3, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/HoneyScreen;

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_2

    :cond_1
    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/HoneyScreen;

    :cond_3
    :goto_0
    if-eqz p1, :cond_5

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Hide "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lr8/n;->systemCotrollerProvider:Ljavax/inject/Provider;

    if-eqz p0, :cond_4

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySystemController;

    sget-object v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->CONTENT:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/HoneySystemController;->finishRunningTransition(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreen;->hide()V

    goto :goto_1

    :cond_4
    const-string p0, "systemCotrollerProvider"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_5
    :goto_1
    return-void
.end method

.method public final clearAppTransition()V
    .locals 1

    const-string v0, "clear AppTransition"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lr8/n;->n:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lr8/n;->n:Landroid/animation/AnimatorSet;

    return-void
.end method

.method public final findCloseAnimationTarget(Lcom/honeyspace/sdk/transition/CloseTarget$Key;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 3

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lr8/n;->getScreenStackIsEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    iget-object p0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.sdk.Honey"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/sdk/Honey;

    const/4 v0, 0x0

    const/4 v2, 0x2

    invoke-static {p0, p1, v0, v2, v1}, Lcom/honeyspace/sdk/transition/CloseTarget$DefaultImpls;->findCloseTarget$default(Lcom/honeyspace/sdk/transition/CloseTarget;Lcom/honeyspace/sdk/transition/CloseTarget$Key;ZILjava/lang/Object;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    move-result-object p0

    return-object p0
.end method

.method public final getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;
    .locals 1

    iget-object p0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p0

    if-nez p0, :cond_2

    :cond_0
    sget-object p0, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    :cond_2
    :goto_0
    return-object p0
.end method

.method public final getPreviousState()Lcom/honeyspace/sdk/HoneyState;
    .locals 1

    iget-object v0, p0, Lr8/n;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lr8/n;->p:Lcom/honeyspace/sdk/HoneyState;

    :goto_0
    return-object p0

    :cond_1
    const-string p0, "spaceInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getScreen(Lcom/honeyspace/sdk/HoneyScreen$Name;)Lcom/honeyspace/sdk/HoneyScreen;
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lr8/n;->h:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreen;

    return-object p0
.end method

.method public final getScreenStackIsEmpty()Z
    .locals 0

    iget-object p0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public final getSettingsValue()Z
    .locals 0

    iget-boolean p0, p0, Lr8/n;->q:Z

    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lr8/n;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final getWillGoToWidgetList()Z
    .locals 0

    iget-boolean p0, p0, Lr8/n;->o:Z

    return p0
.end method

.method public final gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 13

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lr8/n;->getScreenStackIsEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$WidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$WidgetList;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iput-boolean v1, p0, Lr8/n;->o:Z

    :cond_1
    iget-object v0, p0, Lr8/n;->h:Ljava/util/HashMap;

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyState;->getScreenName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v2, :cond_6

    iget-object v3, p0, Lr8/n;->l:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ignore gotoScreen by animating HoneyState="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "gotoScreen honeyState="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreen;

    const-string v0, "gotoScreen$lambda$3$lambda$2"

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lr8/e;

    invoke-direct {v6, p0, v1}, Lr8/e;-><init>(Lr8/n;Lcom/honeyspace/sdk/HoneyScreen;)V

    const/16 v7, 0xc

    const/4 v8, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->changeState$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;ZFZLum/f;ILjava/lang/Object;)V

    return-void

    :cond_3
    sget-object v2, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyState;->getScreenName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v4

    const/4 v5, 0x1

    if-ne v2, v4, :cond_4

    move v1, v5

    :cond_4
    invoke-virtual {p0, v1}, Lr8/n;->c(Z)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyState;->getScreenName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v0, :cond_6

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "show "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lr8/n;->b()Lcom/honeyspace/sdk/BackgroundManager;

    move-result-object v6

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getContextHash()I

    move-result v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0xc

    const/4 v12, 0x0

    move-object v8, p1

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/sdk/BackgroundManager$DefaultImpls;->updateProperties$default(Lcom/honeyspace/sdk/BackgroundManager;ILcom/honeyspace/sdk/HoneyBackground;ZZILjava/lang/Object;)V

    const/4 v8, 0x0

    new-instance v9, Lr8/l;

    invoke-direct {v9, p0, v0}, Lr8/l;-><init>(Lr8/n;Lcom/honeyspace/sdk/HoneyScreen;)V

    const/4 v10, 0x2

    const/4 v11, 0x0

    move-object v6, v0

    move-object v7, p1

    invoke-static/range {v6 .. v11}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->show$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;ZLum/f;ILjava/lang/Object;)V

    invoke-interface {v0, v5}, Lcom/honeyspace/sdk/HoneyScreen;->preShown(Z)V

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p0

    if-ne p0, v2, :cond_5

    invoke-virtual {v3}, Ljava/util/AbstractCollection;->clear()V

    :cond_5
    invoke-virtual {v3, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->onShown()V

    :cond_6
    return-void
.end method

.method public final gotoScreenWithAnimation(Lcom/honeyspace/sdk/HoneyState;FZZZZZJF)V
    .locals 21

    move-object/from16 v7, p0

    move-object/from16 v15, p1

    move/from16 v14, p2

    move/from16 v8, p3

    move/from16 v9, p4

    move/from16 v10, p5

    move/from16 v0, p6

    move/from16 v13, p7

    move-wide/from16 v11, p8

    const-string v1, "honeyState"

    invoke-static {v15, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lr8/n;->getScreenStackIsEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "gotoScreenWithAnimation : screen stack is empty"

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "gotoScreenWithAnimation honeyState="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " progress="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " ongoing="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " forward="

    const-string v3, " cancelOpen="

    invoke-static {v1, v8, v2, v9, v3}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    const-string v2, " cancelOnging="

    const-string v3, " isPositiveDirection="

    invoke-static {v1, v10, v2, v0, v3}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " duration="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v6, Lcom/honeyspace/sdk/HomeScreen$WidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$WidgetList;

    invoke-static {v15, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iput-boolean v2, v7, Lr8/n;->o:Z

    :cond_1
    iget-object v5, v7, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreen;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v2

    :goto_0
    invoke-static {v1, v15}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "cancel transitionAnimator"

    invoke-static {v7, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v7, Lr8/n;->n:Landroid/animation/AnimatorSet;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_3
    iput-object v2, v7, Lr8/n;->n:Landroid/animation/AnimatorSet;

    :cond_4
    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/HoneyState;->getScreenName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v4

    iget-object v1, v7, Lr8/n;->h:Ljava/util/HashMap;

    if-eqz v0, :cond_5

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object v2, v7, Lr8/n;->k:Lr8/o;

    iget-object v2, v2, Lr8/o;->c:Lcom/honeyspace/sdk/HoneyScreen;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, v7, Lr8/n;->k:Lr8/o;

    iget-object v0, v0, Lr8/o;->d:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_5
    invoke-virtual {v5}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/sdk/HoneyScreen;

    const/4 v0, 0x1

    if-eqz v3, :cond_a

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    iget-object v2, v7, Lr8/n;->k:Lr8/o;

    iget-object v2, v2, Lr8/o;->d:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v2

    xor-int/2addr v2, v0

    goto :goto_1

    :cond_6
    move v2, v0

    :goto_1
    if-eqz v2, :cond_a

    const-wide/16 v1, 0x0

    cmp-long v1, v11, v1

    if-eqz v1, :cond_7

    goto :goto_2

    :cond_7
    const/4 v0, 0x0

    :goto_2
    move v2, v0

    new-instance v5, Lr8/f;

    invoke-direct {v5, v7, v3}, Lr8/f;-><init>(Lr8/n;Lcom/honeyspace/sdk/HoneyScreen;)V

    move-object v0, v3

    move-object/from16 v1, p1

    move-object/from16 v16, v3

    move/from16 v3, p2

    move/from16 v4, p5

    invoke-interface/range {v0 .. v5}, Lcom/honeyspace/sdk/HoneyScreen;->changeState(Lcom/honeyspace/sdk/HoneyState;ZFZLum/f;)V

    invoke-interface/range {v16 .. v16}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    invoke-interface/range {v16 .. v16}, Lcom/honeyspace/sdk/HoneyScreen;->getContextHash()I

    move-result v1

    invoke-static {v0, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-static {v15, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual/range {p0 .. p0}, Lr8/n;->b()Lcom/honeyspace/sdk/BackgroundManager;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/BackgroundManager$PropertyType;->WALLPAPER_BLUR:Lcom/honeyspace/sdk/BackgroundManager$PropertyType;

    invoke-virtual/range {p0 .. p0}, Lr8/n;->b()Lcom/honeyspace/sdk/BackgroundManager;

    move-result-object v3

    invoke-interface {v3, v15}, Lcom/honeyspace/sdk/BackgroundManager;->getBlurFactor(Lcom/honeyspace/sdk/HoneyState;)F

    move-result v3

    invoke-interface {v0, v1, v2, v3}, Lcom/honeyspace/sdk/BackgroundManager;->forceUpdateLastProperty(ILcom/honeyspace/sdk/BackgroundManager$PropertyType;F)V

    :cond_8
    return-void

    :cond_9
    move-object/from16 v16, v3

    invoke-interface/range {v16 .. v16}, Lcom/honeyspace/sdk/HoneyScreen;->cancelState()V

    :cond_a
    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v6, :cond_21

    const/16 v16, 0x0

    if-nez v8, :cond_c

    cmpg-float v1, v14, v16

    if-nez v1, :cond_b

    move v1, v0

    goto :goto_3

    :cond_b
    const/4 v1, 0x0

    :goto_3
    if-eqz v1, :cond_c

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "wrong go to screen with "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_c
    iget-boolean v1, v7, Lr8/n;->t:Z

    if-nez v1, :cond_d

    invoke-virtual/range {p0 .. p0}, Lr8/n;->b()Lcom/honeyspace/sdk/BackgroundManager;

    move-result-object v0

    invoke-interface {v6}, Lcom/honeyspace/sdk/HoneyScreen;->getContextHash()I

    move-result v1

    const/4 v3, 0x0

    const/16 v17, 0x0

    const/16 v18, 0xc

    const/16 v19, 0x0

    move-object/from16 v2, p1

    move-object/from16 v20, v4

    move/from16 v4, v17

    move-object/from16 v17, v5

    move/from16 v5, v18

    move-object v14, v6

    move-object/from16 v6, v19

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/sdk/BackgroundManager$DefaultImpls;->updateProperties$default(Lcom/honeyspace/sdk/BackgroundManager;ILcom/honeyspace/sdk/HoneyBackground;ZZILjava/lang/Object;)V

    invoke-interface {v14, v15, v11, v12}, Lcom/honeyspace/sdk/HoneyScreen;->onPlayStarted(Lcom/honeyspace/sdk/HoneyState;J)V

    invoke-virtual/range {v17 .. v17}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v0, v15, v11, v12}, Lcom/honeyspace/sdk/HoneyScreen;->onPlayStarted(Lcom/honeyspace/sdk/HoneyState;J)V

    const/4 v0, 0x1

    iput-boolean v0, v7, Lr8/n;->t:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "start state transition: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :cond_d
    move-object/from16 v20, v4

    move-object/from16 v17, v5

    move-object v14, v6

    :goto_4
    move v6, v0

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, v14

    move-object/from16 v1, p1

    move/from16 v2, p3

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->show$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;ZLum/f;ILjava/lang/Object;)V

    iget-object v0, v7, Lr8/n;->j:Landroid/view/animation/LinearInterpolator;

    if-eqz v8, :cond_1c

    iget-object v1, v7, Lr8/n;->k:Lr8/o;

    iget-object v1, v1, Lr8/o;->c:Lcom/honeyspace/sdk/HoneyScreen;

    invoke-static {v14, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    const-string v0, "gotoScreenWithAnimation shouldOpen return"

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_e
    if-nez v10, :cond_f

    if-eqz v9, :cond_f

    move v8, v6

    goto :goto_5

    :cond_f
    const/4 v1, 0x0

    move v8, v1

    :goto_5
    const/high16 v1, -0x40800000    # -1.0f

    cmpg-float v1, p10, v1

    if-nez v1, :cond_10

    move v1, v6

    goto :goto_6

    :cond_10
    const/4 v1, 0x0

    :goto_6
    if-eqz v1, :cond_11

    goto :goto_7

    :cond_11
    invoke-static/range {p10 .. p10}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_12

    iget-object v0, v7, Lr8/n;->v:Lr8/a;

    goto :goto_7

    :cond_12
    iget-object v0, v7, Lr8/n;->u:Lr8/a;

    :goto_7
    iget-object v1, v7, Lr8/n;->k:Lr8/o;

    iget-object v1, v1, Lr8/o;->d:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v1

    if-ne v1, v6, :cond_13

    move v1, v6

    goto :goto_8

    :cond_13
    const/4 v1, 0x0

    :goto_8
    if-eqz v1, :cond_15

    iget-object v1, v7, Lr8/n;->k:Lr8/o;

    iput-object v14, v1, Lr8/o;->c:Lcom/honeyspace/sdk/HoneyScreen;

    iget-object v1, v1, Lr8/o;->d:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_14

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v1

    sget-object v2, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-virtual {v2, v1}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result v1

    move/from16 v16, v1

    :cond_14
    move/from16 v1, v16

    goto :goto_9

    :cond_15
    move/from16 v1, p2

    :goto_9
    iget-object v2, v7, Lr8/n;->k:Lr8/o;

    iget-object v2, v2, Lr8/o;->d:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_16

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_16
    const/4 v2, 0x2

    new-array v2, v2, [F

    if-eqz v8, :cond_17

    goto :goto_a

    :cond_17
    sget-object v3, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-virtual {v3, v1}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result v1

    :goto_a
    const/4 v9, 0x0

    aput v1, v2, v9

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, v2, v6

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v6

    invoke-virtual {v6, v11, v12}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {v6, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v11, Lr8/b;

    move-object v0, v11

    move-object v1, v6

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move v4, v8

    move/from16 v5, p7

    move-object v12, v6

    move-object v6, v14

    invoke-direct/range {v0 .. v6}, Lr8/b;-><init>(Landroid/animation/ValueAnimator;Lr8/n;Lcom/honeyspace/sdk/HoneyState;ZZLcom/honeyspace/sdk/HoneyScreen;)V

    invoke-virtual {v12, v11}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    if-eqz v8, :cond_19

    new-instance v0, Lr8/i;

    move-object/from16 v1, v20

    invoke-direct {v0, v7, v1, v15, v14}, Lr8/i;-><init>(Lr8/n;Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyScreen;)V

    invoke-virtual {v12, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, Lr8/h;

    invoke-direct {v0, v7, v1, v9, v14}, Lr8/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v12, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual/range {v17 .. v17}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v14}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    invoke-virtual/range {v17 .. v17}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v0, :cond_18

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->preHide()V

    :cond_18
    invoke-interface {v14, v13}, Lcom/honeyspace/sdk/HoneyScreen;->preShown(Z)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "show "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_b

    :cond_19
    move-object/from16 v1, v20

    new-instance v0, Lr8/j;

    invoke-direct {v0, v9, v7, v1}, Lr8/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v12, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-interface {v14}, Lcom/honeyspace/sdk/HoneyScreen;->hide()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "hide "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_b
    new-instance v0, Lr8/o;

    xor-int/lit8 v2, v10, 0x1

    if-eqz v8, :cond_1a

    move-object v6, v14

    goto :goto_c

    :cond_1a
    invoke-virtual/range {v17 .. v17}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/HoneyScreen;

    :goto_c
    invoke-direct {v0, v2, v13, v6, v12}, Lr8/o;-><init>(ZZLcom/honeyspace/sdk/HoneyScreen;Landroid/animation/ValueAnimator;)V

    iput-object v0, v7, Lr8/n;->k:Lr8/o;

    iget-object v0, v0, Lr8/o;->d:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_1b
    sget-object v0, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_21

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "[HS] OpenScreen::"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v1, v7, Lr8/n;->s:I

    invoke-static {v0, v1}, Landroid/os/Trace;->beginAsyncSection(Ljava/lang/String;I)V

    goto/16 :goto_e

    :cond_1c
    const/4 v1, 0x0

    iget-object v2, v7, Lr8/n;->k:Lr8/o;

    iget-object v3, v2, Lr8/o;->c:Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v3, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ignore gotoScreenWithAnimation!  animationScreen is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v7, Lr8/n;->k:Lr8/o;

    iget-object v0, v0, Lr8/o;->d:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    :cond_1d
    return-void

    :cond_1e
    iget-object v2, v2, Lr8/o;->d:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_1f

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v2

    if-ne v2, v6, :cond_1f

    goto :goto_d

    :cond_1f
    move v6, v1

    :goto_d
    if-eqz v6, :cond_20

    iget-object v2, v7, Lr8/n;->k:Lr8/o;

    iget-object v2, v2, Lr8/o;->d:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_20

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_20
    invoke-virtual/range {v17 .. v17}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "screenStack.peek()"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/sdk/HoneyScreen;

    move/from16 v2, p2

    move-object v3, v14

    invoke-virtual {v0, v2}, Landroid/view/animation/LinearInterpolator;->getInterpolation(F)F

    move-result v10

    const/4 v12, 0x0

    const/4 v4, 0x0

    const/16 v14, 0x18

    const/4 v5, 0x0

    move-object/from16 v9, p1

    move/from16 v11, p7

    move-object v13, v4

    move-object v15, v5

    invoke-static/range {v8 .. v15}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->play$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;FZZLum/g;ILjava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/view/animation/LinearInterpolator;->getInterpolation(F)F

    move-result v2

    const/4 v4, 0x0

    new-instance v5, Lr8/g;

    invoke-direct {v5, v7, v3, v1}, Lr8/g;-><init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;I)V

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v0, v3

    move-object/from16 v1, p1

    move/from16 v3, p7

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->play$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;FZZLum/g;ILjava/lang/Object;)V

    :cond_21
    :goto_e
    return-void
.end method

.method public final isAddWidgetState()Z
    .locals 3

    invoke-virtual {p0}, Lr8/n;->getScreenStackIsEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object p0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$AddWidget;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$AddWidget;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/AppScreen$AddWidget;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$AddWidget;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/AppScreen$AddWidgetPopupFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$AddWidgetPopupFolder;

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public final isAppTransitioning()Z
    .locals 0

    iget-object p0, p0, Lr8/n;->n:Landroid/animation/AnimatorSet;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isDexAppsPanelOpen()Z
    .locals 0

    iget-boolean p0, p0, Lr8/n;->m:Z

    return p0
.end method

.method public final isEditHomescreen()Z
    .locals 1

    invoke-virtual {p0}, Lr8/n;->getScreenStackIsEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object p0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final isFinalStateTo(Lcom/honeyspace/sdk/HoneyState;)Z
    .locals 2

    const-string v0, "state"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p0

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final isNormalHomescreen()Z
    .locals 1

    invoke-virtual {p0}, Lr8/n;->getScreenStackIsEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object p0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentHoneyState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final isOnGoingAnimationRunning()Z
    .locals 2

    iget-object p0, p0, Lr8/n;->k:Lr8/o;

    iget-object p0, p0, Lr8/o;->d:Landroid/animation/ValueAnimator;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method

.method public final isOnStateTransition()Z
    .locals 0

    iget-boolean p0, p0, Lr8/n;->t:Z

    return p0
.end method

.method public final isOpenFolderMode()Z
    .locals 2

    iget-object p0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    instance-of p0, p0, Lcom/honeyspace/sdk/OpenFolderMode;

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method public final isSearchable()Z
    .locals 2

    invoke-virtual {p0}, Lr8/n;->getScreenStackIsEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-boolean v0, p0, Lr8/n;->o:Z

    if-eqz v0, :cond_1

    iput-boolean v1, p0, Lr8/n;->o:Z

    return v1

    :cond_1
    iget-object p0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneyScreen;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object p0

    instance-of p0, p0, Lcom/honeyspace/sdk/SearchableMode;

    return p0
.end method

.method public final playContentAnimation(Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;Landroid/animation/ValueAnimator;ZLandroid/animation/AnimatorSet;)V
    .locals 6

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "animator"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lr8/n;->getScreenStackIsEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p4, :cond_1

    new-instance v0, Lm6/s;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lm6/s;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p4, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_0

    :cond_1
    const/4 p4, 0x0

    :goto_0
    iput-object p4, p0, Lr8/n;->n:Landroid/animation/AnimatorSet;

    iget-object p4, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {p4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p4

    move-object v2, p4

    check-cast v2, Lcom/honeyspace/sdk/HoneyScreen;

    sget-object p4, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppClose:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    if-ne p1, p4, :cond_2

    if-eqz p3, :cond_2

    const-string p4, "Close floating task bar"

    invoke-static {p0, p4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p4, p0, Lr8/n;->r:Lum/a;

    if-eqz p4, :cond_2

    invoke-interface {p4}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_2
    new-instance v1, Lkotlin/jvm/internal/v;

    invoke-direct {v1}, Lkotlin/jvm/internal/v;-><init>()V

    new-instance p4, Lr8/c;

    const/4 v0, 0x0

    invoke-direct {p4, v2, p1, p3, v0}, Lr8/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;ZI)V

    invoke-virtual {p2, p4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance p4, Lm6/s;

    const/4 v0, 0x2

    invoke-direct {p4, v0, v1}, Lm6/s;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, p4}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance p4, Lr8/k;

    move-object v0, p4

    move-object v3, p1

    move v4, p3

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Lr8/k;-><init>(Lkotlin/jvm/internal/v;Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;ZLr8/n;)V

    invoke-virtual {p2, p4}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public final playQuickSwitchAnimation(FZ)V
    .locals 8

    invoke-virtual {p0}, Lr8/n;->getScreenStackIsEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {p0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "screenStack.peek()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreen;

    sget-object v2, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->QuickSwitch:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move v3, p1

    move v4, p2

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->playContentAnimator$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;FZZILjava/lang/Object;)V

    return-void
.end method

.method public final registerScreen(Lcom/honeyspace/sdk/HoneyScreen;)V
    .locals 8

    const-string v0, "screen"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "registerScreen "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lr8/n;->h:Ljava/util/HashMap;

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p1, "registerScreen already registered!"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    sget-object v1, Lr8/d;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    invoke-virtual {p0}, Lr8/n;->getScreenStackIsEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lr8/n;->b()Lcom/honeyspace/sdk/BackgroundManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreen;->getContextHash()I

    move-result v3

    sget-object v4, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/sdk/BackgroundManager$DefaultImpls;->checkAndUpdateBackgroundEffect$default(Lcom/honeyspace/sdk/BackgroundManager;Landroid/content/res/Resources;ILcom/honeyspace/sdk/HoneyBackground;ZILjava/lang/Object;)V

    :cond_1
    iget-object p0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {p0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void
.end method

.method public final resetState()V
    .locals 3

    iget-object v0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyScreen;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    sget-object v2, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-eq v0, v2, :cond_3

    iget-object v0, p0, Lr8/n;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    goto :goto_2

    :cond_2
    const-string p0, "spaceInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    :goto_1
    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    :goto_2
    iput-object v0, p0, Lr8/n;->p:Lcom/honeyspace/sdk/HoneyState;

    :cond_4
    return-void
.end method

.method public final setCloseFloatingTaskbar(Lum/a;)V
    .locals 1

    const-string v0, "action"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lr8/n;->r:Lum/a;

    return-void
.end method

.method public final setDexAppsPanelOpen(Z)V
    .locals 0

    iput-boolean p1, p0, Lr8/n;->m:Z

    return-void
.end method

.method public final setDimAndBlurAnimEnabled(Z)V
    .locals 0

    return-void
.end method

.method public final setOnStateTransition(Z)V
    .locals 0

    iput-boolean p1, p0, Lr8/n;->t:Z

    return-void
.end method

.method public final setPreviousState(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 1

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lr8/n;->p:Lcom/honeyspace/sdk/HoneyState;

    return-void
.end method

.method public final setSettingsValue(Z)V
    .locals 0

    iput-boolean p1, p0, Lr8/n;->q:Z

    return-void
.end method

.method public final setWillGoToWidgetList(Z)V
    .locals 0

    iput-boolean p1, p0, Lr8/n;->o:Z

    return-void
.end method

.method public final unRegisterScreen(Lcom/honeyspace/sdk/HoneyScreen;)V
    .locals 3

    const-string v0, "screen"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unRegisterScreen "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lr8/n;->k:Lr8/o;

    iget-object v0, v0, Lr8/o;->c:Lcom/honeyspace/sdk/HoneyScreen;

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lr8/n;->k:Lr8/o;

    iget-object v0, v0, Lr8/o;->d:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    iget-object v0, p0, Lr8/n;->h:Ljava/util/HashMap;

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreen;->getName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lr8/n;->i:Ljava/util/Stack;

    invoke-virtual {p0, p1}, Ljava/util/AbstractCollection;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public final updateBackground(Lcom/honeyspace/sdk/HoneyState;Z)V
    .locals 9

    const-string v0, "state"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lr8/n;->h:Ljava/util/HashMap;

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyState;->getScreenName()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "updateBackground, state: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lr8/m;

    invoke-direct {v6, p0, v1}, Lr8/m;-><init>(Lr8/n;Lcom/honeyspace/sdk/HoneyScreen;)V

    const/16 v7, 0xc

    const/4 v8, 0x0

    move-object v2, p1

    move v3, p2

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->changeState$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;ZFZLum/f;ILjava/lang/Object;)V

    :cond_0
    return-void
.end method
