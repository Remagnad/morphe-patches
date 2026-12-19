.class public final synthetic Lxb/g0;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I


# direct methods
.method public constructor <init>(ILxb/m0;)V
    .locals 13

    iput p1, p0, Lxb/g0;->e:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    const/4 v2, 0x1

    const-class v4, Lxb/m0;

    const-string v5, "updateMinusOnePageVisibility"

    const-string v6, "updateMinusOnePageVisibility(F)V"

    move-object v1, p0

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v8, 0x1

    const-class v10, Lxb/m0;

    const-string v11, "isTapVacantCell"

    const-string v12, "isTapVacantCell(Landroid/graphics/PointF;)Z"

    move-object v7, p0

    move-object v9, p2

    invoke-direct/range {v7 .. v12}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v1, 0x1

    const-class v3, Lxb/m0;

    const-string v4, "getScrollableFlag"

    const-string v5, "getScrollableFlag(Landroid/graphics/PointF;)I"

    move-object v0, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    const/4 v7, 0x1

    const-class v9, Lxb/m0;

    const-string v10, "onStateChangeToHomeOrMinusOne"

    const-string v11, "onStateChangeToHomeOrMinusOne(Z)V"

    move-object v6, p0

    move-object v8, p2

    invoke-direct/range {v6 .. v11}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    const/4 v1, 0x1

    const-class v3, Lxb/m0;

    const-string v4, "resetMove"

    const-string v5, "resetMove(Z)V"

    move-object v0, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    const/4 v7, 0x1

    const-class v9, Lxb/m0;

    const-string v10, "onOverlayScrollChanged"

    const-string v11, "onOverlayScrollChanged(F)V"

    move-object v6, p0

    move-object v8, p2

    invoke-direct/range {v6 .. v11}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(F)V
    .locals 4

    iget v0, p0, Lxb/g0;->e:I

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lxb/m0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    iget-object p0, p0, Lxb/m0;->p:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->updateMinusOnePageVisibility(Z)V

    return-void

    :goto_1
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lxb/m0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    move v0, v2

    goto :goto_2

    :cond_1
    move v0, v3

    :goto_2
    iget-object v1, p0, Lxb/m0;->p:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->updateMinusOnePageVisibility(Z)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    if-ne v0, v2, :cond_2

    move v0, v2

    goto :goto_3

    :cond_2
    move v0, v3

    :goto_3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    mul-float/2addr p1, v1

    if-eqz v0, :cond_3

    const/4 v0, -0x1

    goto :goto_4

    :cond_3
    move v0, v2

    :goto_4
    int-to-float v0, v0

    mul-float/2addr p1, v0

    iget-object v0, p0, Lxb/m0;->x:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    if-eqz v0, :cond_6

    invoke-virtual {v0, p1}, Landroid/view/View;->setX(F)V

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-nez p1, :cond_4

    goto :goto_5

    :cond_4
    move v2, v3

    :goto_5
    if-eqz v2, :cond_5

    invoke-virtual {p0}, Lxb/m0;->f()Lcom/honeyspace/ui/common/SPayHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/SPayHandler;->updateSpayHandler()V

    :cond_5
    return-void

    :cond_6
    const-string p0, "homeView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lxb/g0;->e:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, "p0"

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 16
    :pswitch_0
    check-cast p1, Landroid/graphics/PointF;

    .line 17
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lxb/m0;

    .line 19
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getChild(Ljava/lang/String;)Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    instance-of v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v0, :cond_0

    move-object v3, p0

    check-cast v3, Lcom/honeyspace/ui/common/entity/HoneyPot;

    :cond_0
    if-eqz v3, :cond_1

    invoke-virtual {v3, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getScrollableStatus(Landroid/graphics/PointF;)I

    move-result v2

    .line 21
    :cond_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 22
    :pswitch_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lxb/g0;->invoke(Z)V

    return-object v0

    .line 23
    :pswitch_2
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lxb/g0;->invoke(Z)V

    return-object v0

    .line 24
    :pswitch_3
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lxb/g0;->a(F)V

    return-object v0

    .line 25
    :pswitch_4
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lxb/g0;->a(F)V

    return-object v0

    .line 26
    :goto_0
    check-cast p1, Landroid/graphics/PointF;

    .line 27
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lxb/m0;

    .line 29
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getChild(Ljava/lang/String;)Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v1, :cond_2

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    goto :goto_1

    :cond_2
    move-object v0, v3

    :goto_1
    const/4 v1, 0x1

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->isTapVacantCellEvent(Landroid/graphics/PointF;)Z

    move-result v0

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    if-eqz v0, :cond_6

    .line 31
    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getChild(Ljava/lang/String;)Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    instance-of v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v0, :cond_4

    move-object v3, p0

    check-cast v3, Lcom/honeyspace/ui/common/entity/HoneyPot;

    :cond_4
    if-eqz v3, :cond_5

    invoke-virtual {v3, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->isTapVacantCellEvent(Landroid/graphics/PointF;)Z

    move-result p0

    goto :goto_3

    :cond_5
    move p0, v1

    :goto_3
    if-eqz p0, :cond_6

    move v2, v1

    .line 32
    :cond_6
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Z)V
    .locals 8

    iget v0, p0, Lxb/g0;->e:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 1
    :pswitch_0
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lxb/m0;

    if-eqz p1, :cond_0

    .line 2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    .line 3
    :cond_0
    iget-object p1, p0, Lxb/m0;->x:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    const-string v0, "homeView"

    if-eqz p1, :cond_2

    const/4 v2, 0x0

    .line 4
    invoke-virtual {p1, v2}, Landroid/view/View;->setX(F)V

    .line 5
    iget-object p0, p0, Lxb/m0;->x:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    if-eqz p0, :cond_1

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    :goto_0
    return-void

    :cond_1
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    .line 6
    :cond_2
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    .line 7
    :goto_1
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lxb/m0;

    if-eqz p1, :cond_3

    .line 8
    sget-object p1, Lmm/n;->a:Lmm/n;

    .line 9
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 10
    new-instance v5, Lxb/p;

    const-string v0, "InvalidateWorkspace"

    invoke-direct {v5, p0, v0, p1, v1}, Lxb/p;-><init>(Lxb/m0;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_2

    .line 11
    :cond_3
    iget-object p1, p0, Lxb/m0;->e:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "GetWorkspaceLayoutParameter"

    .line 12
    invoke-static {p1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 13
    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    if-eqz p1, :cond_4

    const-string v0, "IsDiscoverPageTotallyShown"

    const/4 v1, 0x1

    .line 14
    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string p1, "is totally in discover page"

    .line 15
    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_4
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method
