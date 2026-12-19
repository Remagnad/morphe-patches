.class public final Lxd/m0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lxd/r0;


# direct methods
.method public constructor <init>(Lxd/r0;)V
    .locals 0

    iput-object p1, p0, Lxd/m0;->e:Lxd/r0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent;

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$SystemUiStateChanged;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const-string v6, "navigationBarButtonsLayout"

    const-string v7, "navigationBarGesturesLayout"

    const-string v8, "navigationBarContextualLayout"

    if-eqz v2, :cond_e

    iget-object v2, v0, Lxd/m0;->e:Lxd/r0;

    iget-object v2, v2, Lxd/r0;->L:Lyd/c;

    const-wide/16 v9, 0x0

    if-eqz v2, :cond_2

    move-object v11, v1

    check-cast v11, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$SystemUiStateChanged;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$SystemUiStateChanged;->getStateFlags()J

    move-result-wide v11

    check-cast v2, Lyd/b;

    const-wide/16 v13, 0x804

    and-long/2addr v11, v13

    cmp-long v11, v11, v9

    if-eqz v11, :cond_0

    invoke-virtual {v2}, Lyd/c;->a()Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    move-result-object v11

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->isShowing()Z

    move-result v11

    if-eqz v11, :cond_2

    const-string v11, "hide taskbar stash tips by power off"

    invoke-static {v2, v11}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v2}, Lyd/c;->a()Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    move-result-object v11

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->hide()V

    iput-boolean v4, v2, Lyd/b;->v:Z

    goto :goto_0

    :cond_0
    iget-boolean v11, v2, Lyd/b;->v:Z

    if-eqz v11, :cond_2

    invoke-virtual {v2}, Lyd/b;->c()Z

    move-result v11

    if-nez v11, :cond_1

    iget-object v11, v2, Lyd/c;->i:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    invoke-virtual {v11}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->j()Z

    move-result v11

    if-nez v11, :cond_1

    const-string v11, "show taskbar stash tips by power on"

    invoke-static {v2, v11}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v2}, Lyd/c;->a()Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    move-result-object v11

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->show()V

    :cond_1
    iput-boolean v3, v2, Lyd/b;->v:Z

    :cond_2
    :goto_0
    iget-object v2, v0, Lxd/m0;->e:Lxd/r0;

    iget-object v2, v2, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz v2, :cond_d

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->c()V

    iget-object v2, v0, Lxd/m0;->e:Lxd/r0;

    iget-object v2, v2, Lxd/r0;->J:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    if-eqz v2, :cond_c

    sget-wide v6, Lzl/b;->h:J

    const-wide/16 v11, 0x100

    and-long/2addr v11, v6

    cmp-long v11, v11, v9

    if-eqz v11, :cond_3

    move v11, v4

    goto :goto_1

    :cond_3
    move v11, v3

    :goto_1
    iput-boolean v11, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->s:Z

    const-wide/16 v11, 0x80

    and-long/2addr v11, v6

    cmp-long v11, v11, v9

    if-eqz v11, :cond_4

    move v11, v4

    goto :goto_2

    :cond_4
    move v11, v3

    :goto_2
    iput-boolean v11, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->r:Z

    const-wide/32 v11, 0x400000

    and-long/2addr v6, v11

    cmp-long v6, v6, v9

    if-eqz v6, :cond_5

    move v6, v4

    goto :goto_3

    :cond_5
    move v6, v3

    :goto_3
    iput-boolean v6, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->t:Z

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->n()V

    iget-object v2, v0, Lxd/m0;->e:Lxd/r0;

    iget-object v2, v2, Lxd/r0;->G:Lxd/d;

    if-eqz v2, :cond_b

    invoke-virtual {v2}, Lxd/d;->g()V

    iget-object v2, v0, Lxd/m0;->e:Lxd/r0;

    invoke-virtual {v2}, Lxd/r0;->u()V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$SystemUiStateChanged;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$SystemUiStateChanged;->getStateFlags()J

    move-result-wide v6

    const-wide/16 v11, 0x2

    and-long/2addr v6, v11

    cmp-long v2, v6, v9

    if-eqz v2, :cond_6

    iget-object v2, v0, Lxd/m0;->e:Lxd/r0;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Lxd/l0;

    iget-object v2, v0, Lxd/m0;->e:Lxd/r0;

    invoke-direct {v14, v2, v5}, Lxd/l0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_6
    iget-object v2, v0, Lxd/m0;->e:Lxd/r0;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$SystemUiStateChanged;->getStateFlags()J

    move-result-wide v5

    invoke-virtual {v2}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v7

    iget-object v7, v7, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->S:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-virtual {v2}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v8

    iget-object v8, v8, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->U:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v8}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    iget-object v2, v2, Lxd/r0;->m:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    invoke-interface {v2, v5, v6, v7, v8}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->onIMEWindowStatusChanged(JII)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$SystemUiStateChanged;->getStateFlags()J

    move-result-wide v5

    const-wide/16 v7, 0x4

    and-long/2addr v5, v7

    cmp-long v2, v5, v9

    if-eqz v2, :cond_7

    iget-object v2, v0, Lxd/m0;->e:Lxd/r0;

    invoke-virtual {v2, v3, v4}, Lxd/r0;->p(IZ)V

    :cond_7
    iget-object v0, v0, Lxd/m0;->e:Lxd/r0;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$SystemUiStateChanged;->getStateFlags()J

    move-result-wide v1

    iget-wide v5, v0, Lxd/r0;->U:J

    const-wide/32 v7, 0x10000000

    and-long/2addr v5, v7

    cmp-long v5, v5, v9

    if-eqz v5, :cond_8

    move v5, v4

    goto :goto_4

    :cond_8
    move v5, v3

    :goto_4
    and-long v6, v1, v7

    cmp-long v6, v6, v9

    if-eqz v6, :cond_9

    goto :goto_5

    :cond_9
    move v4, v3

    :goto_5
    if-eqz v4, :cond_a

    if-nez v5, :cond_a

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    iget-object v5, v0, Lxd/r0;->A:Ltd/a;

    invoke-virtual {v5, v4}, Ltd/a;->c(F)V

    const/16 v4, 0x3f

    invoke-static {v0, v3, v3, v4}, Lxd/r0;->s(Lxd/r0;IZI)V

    :cond_a
    iput-wide v1, v0, Lxd/r0;->U:J

    goto/16 :goto_29

    :cond_b
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_c
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_d
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_e
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$NavButtonsDarkIntensityChanged;

    if-eqz v2, :cond_1a

    iget-object v2, v0, Lxd/m0;->e:Lxd/r0;

    iget-object v2, v2, Lxd/r0;->L:Lyd/c;

    const/high16 v6, 0x437f0000    # 255.0f

    if-eqz v2, :cond_12

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$NavButtonsDarkIntensityChanged;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$NavButtonsDarkIntensityChanged;->getDarkIntensity()F

    move-result v7

    check-cast v2, Lyd/b;

    iget-object v2, v2, Lyd/c;->h:Lud/a;

    iget-object v9, v2, Lud/a;->m:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    invoke-virtual {v9, v7}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->b(F)V

    iget-object v2, v2, Lud/a;->h:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    instance-of v9, v2, Landroid/graphics/drawable/LayerDrawable;

    if-eqz v9, :cond_f

    check-cast v2, Landroid/graphics/drawable/LayerDrawable;

    goto :goto_6

    :cond_f
    move-object v2, v5

    :goto_6
    if-eqz v2, :cond_12

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    if-nez v9, :cond_10

    goto :goto_7

    :cond_10
    sget-object v10, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-virtual {v10, v7}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result v10

    mul-float/2addr v10, v6

    float-to-int v10, v10

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :goto_7
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    if-nez v9, :cond_11

    goto :goto_8

    :cond_11
    mul-float/2addr v7, v6

    float-to-int v7, v7

    invoke-virtual {v9, v7}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :goto_8
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_12
    iget-object v2, v0, Lxd/m0;->e:Lxd/r0;

    iget-object v2, v2, Lxd/r0;->G:Lxd/d;

    if-eqz v2, :cond_19

    check-cast v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$NavButtonsDarkIntensityChanged;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$NavButtonsDarkIntensityChanged;->getDarkIntensity()F

    move-result v7

    invoke-virtual {v2, v7}, Lxd/d;->f(F)V

    iget-object v2, v0, Lxd/m0;->e:Lxd/r0;

    iget-object v2, v2, Lxd/r0;->n:Lxd/x0;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$NavButtonsDarkIntensityChanged;->getDarkIntensity()F

    move-result v7

    iput v7, v2, Lxd/x0;->c:F

    iget-object v7, v2, Lxd/x0;->e:Ljava/util/PriorityQueue;

    invoke-virtual {v7}, Ljava/util/PriorityQueue;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_9
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_13

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ltd/f;

    iget-object v8, v8, Ltd/f;->d:Landroid/view/View;

    invoke-virtual {v2, v8}, Lxd/x0;->a(Landroid/view/View;)V

    goto :goto_9

    :cond_13
    iget-object v7, v2, Lxd/x0;->f:Ljava/util/PriorityQueue;

    invoke-virtual {v7}, Ljava/util/PriorityQueue;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_a
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_14

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ltd/f;

    iget-object v8, v8, Ltd/f;->d:Landroid/view/View;

    invoke-virtual {v2, v8}, Lxd/x0;->a(Landroid/view/View;)V

    goto :goto_a

    :cond_14
    iget-object v0, v0, Lxd/m0;->e:Lxd/r0;

    iget-object v0, v0, Lxd/r0;->E:Landroid/widget/ImageView;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v2, v0, Landroid/graphics/drawable/LayerDrawable;

    if-eqz v2, :cond_15

    move-object v5, v0

    check-cast v5, Landroid/graphics/drawable/LayerDrawable;

    :cond_15
    if-eqz v5, :cond_5f

    invoke-virtual {v5, v3}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_16

    goto :goto_b

    :cond_16
    int-to-float v2, v4

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$NavButtonsDarkIntensityChanged;->getDarkIntensity()F

    move-result v3

    sub-float/2addr v2, v3

    mul-float/2addr v2, v6

    float-to-int v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :goto_b
    invoke-virtual {v5, v4}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_17

    goto :goto_c

    :cond_17
    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$NavButtonsDarkIntensityChanged;->getDarkIntensity()F

    move-result v1

    mul-float/2addr v1, v6

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :goto_c
    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    goto/16 :goto_29

    :cond_18
    const-string v0, "allAppsButton"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_19
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_1a
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$HandleNavigationBarEvent;

    if-eqz v2, :cond_57

    iget-object v0, v0, Lxd/m0;->e:Lxd/r0;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$HandleNavigationBarEvent;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$HandleNavigationBarEvent;->getEventData()Lcom/android/systemui/shared/navigationbar/NavBarEvents;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getEventType()Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    move-result-object v2

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "HandleNavigationBarEvent: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getEventType()Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    move-result-object v2

    if-nez v2, :cond_1b

    const/4 v2, -0x1

    goto :goto_d

    :cond_1b
    sget-object v9, Lxd/o;->a:[I

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v2, v9, v2

    :goto_d
    const/16 v9, 0x80

    const/16 v10, 0x66

    const-string v11, "taskbarIconResourceMapper"

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_29

    :pswitch_1
    invoke-virtual {v1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getInsetsBundle()Landroid/os/Bundle;

    move-result-object v2

    const/16 v3, 0x4e

    if-eqz v2, :cond_1c

    const-string v4, "leftWidth"

    invoke-virtual {v2, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_e

    :cond_1c
    move v2, v3

    :goto_e
    invoke-virtual {v1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getInsetsBundle()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_1d

    const-string v3, "rightWidth"

    invoke-virtual {v1, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    :cond_1d
    iget-object v0, v0, Lxd/r0;->t:Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;->onTaskbarSideBackGestureInsetsChanged(II)V

    goto/16 :goto_29

    :pswitch_2
    invoke-virtual {v1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getTransientShowing()Z

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "updateTaskbarTransient transientShowing:"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v2

    iput-boolean v1, v2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->i0:Z

    if-eqz v1, :cond_1e

    move v3, v10

    :cond_1e
    invoke-virtual {v0, v3, v4}, Lxd/r0;->p(IZ)V

    goto/16 :goto_29

    :pswitch_3
    invoke-virtual {v1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getPluginBundle()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_5f

    iget-object v2, v0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz v2, :cond_34

    iget-object v6, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->l:Ltd/b;

    if-eqz v6, :cond_33

    const-string v5, "pin"

    invoke-virtual {v1, v5, v3}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_1f

    invoke-virtual {v6, v1, v5}, Ltd/b;->b(Landroid/os/Bundle;Ljava/lang/String;)V

    :cond_1f
    move v7, v4

    :goto_f
    const-string v10, "extra"

    const/4 v12, 0x6

    if-ge v7, v12, :cond_21

    invoke-static {v10, v7}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    iget-object v12, v6, Ltd/b;->b:Ljava/util/HashMap;

    invoke-virtual {v12, v10}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "_LIGHT"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v12

    if-eqz v12, :cond_20

    invoke-virtual {v6, v1, v10}, Ltd/b;->b(Landroid/os/Bundle;Ljava/lang/String;)V

    :cond_20
    add-int/lit8 v7, v7, 0x1

    goto :goto_f

    :cond_21
    iget-object v6, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->r:Ljava/util/List;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_10
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_22

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    iget-object v13, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->m:Ljava/util/LinkedHashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v13, v7}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    :cond_22
    const-string v6, "order"

    invoke-virtual {v1, v6}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v7

    if-nez v7, :cond_23

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    :cond_23
    new-array v12, v12, [Z

    iput-object v12, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->x:[Z

    iput v3, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->y:I

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move/from16 v21, v9

    move v9, v4

    move v4, v3

    :goto_11
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2f

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v15, v12

    check-cast v15, Ljava/lang/String;

    iget-object v12, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->x:[Z

    invoke-static {v15, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v13, Ltd/c;->i:Ltd/c;

    if-nez v13, :cond_24

    new-instance v13, Ltd/c;

    invoke-direct {v13}, Ltd/c;-><init>()V

    sput-object v13, Ltd/c;->i:Ltd/c;

    :cond_24
    invoke-virtual {v13}, Ltd/c;->isTablet()Z

    move-result v13

    if-eqz v13, :cond_25

    const-string v13, "recenthomeback"

    invoke-static {v13, v15, v3}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v13

    if-nez v13, :cond_25

    const/4 v13, 0x1

    goto :goto_12

    :cond_25
    move v13, v3

    :goto_12
    aput-boolean v13, v12, v4

    iget-object v12, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->x:[Z

    aget-boolean v12, v12, v4

    if-eqz v12, :cond_2c

    iget-object v12, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->m:Ljava/util/LinkedHashMap;

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-static {v14}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v14

    move-object/from16 p0, v6

    const v6, 0x7f0d0096

    invoke-virtual {v14, v6, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    const-string v6, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarKeyButtonView"

    invoke-static {v3, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    invoke-interface {v12, v13, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->m:Ljava/util/LinkedHashMap;

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v3, :cond_2b

    iget-object v6, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->l:Ltd/b;

    if-eqz v6, :cond_2a

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Ltd/b;->a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/16 v16, 0x0

    iget-object v13, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->h:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    if-eqz v13, :cond_29

    iget-object v12, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->i:Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    if-eqz v12, :cond_28

    move-object/from16 p1, v7

    iget-object v7, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->j:Lcom/honeyspace/ui/common/util/VibratorUtil;

    if-eqz v7, :cond_27

    move-object/from16 p2, v10

    iget-object v10, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->k:Lxd/m;

    if-eqz v10, :cond_26

    move-object/from16 v18, v12

    move-object v12, v3

    move-object/from16 v17, v13

    move/from16 v13, v21

    move-object/from16 v22, v15

    move v15, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v10

    invoke-virtual/range {v12 .. v20}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->b(ILandroid/graphics/drawable/Drawable;IILcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Lcom/honeyspace/ui/common/util/VibratorUtil;Lxd/m;)V

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;->setRipple(Z)V

    goto :goto_13

    :cond_26
    const-string v0, "taskbarNavButtonController"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_27
    const/4 v0, 0x0

    const-string v1, "vibratorUtil"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_28
    const/4 v0, 0x0

    const-string v1, "taskbarRecentTips"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_29
    const/4 v0, 0x0

    const-string v1, "taskbarTips"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2a
    const/4 v0, 0x0

    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2b
    move-object/from16 p1, v7

    move-object/from16 p2, v10

    move-object/from16 v22, v15

    :goto_13
    mul-int/lit8 v21, v21, 0x2

    add-int/lit8 v9, v9, 0x1

    iget v3, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->y:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->y:I

    goto :goto_14

    :cond_2c
    move-object/from16 p0, v6

    move-object/from16 p1, v7

    move-object/from16 p2, v10

    move-object/from16 v22, v15

    :goto_14
    add-int/lit8 v4, v4, 0x1

    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->hashCode()I

    move-result v3

    const v6, 0x2e04e7

    if-eq v3, v6, :cond_2d

    goto :goto_15

    :cond_2d
    const-string v3, "back"

    move-object/from16 v12, v22

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->x:[Z

    const/4 v6, 0x0

    aput-boolean v6, v3, v4

    add-int/lit8 v4, v4, 0x1

    :cond_2e
    :goto_15
    const/4 v3, 0x0

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v10, p2

    goto/16 :goto_11

    :cond_2f
    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->f()V

    iget-object v0, v0, Lxd/r0;->G:Lxd/d;

    if-eqz v0, :cond_32

    :try_start_0
    iget-object v2, v0, Lxd/d;->x:Ljava/util/LinkedHashMap;

    const/16 v3, 0x1000

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v2, :cond_30

    iget-object v3, v0, Lxd/d;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_30
    const/4 v2, 0x0

    invoke-virtual {v1, v5, v2}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lxd/d;->A:Z

    if-eqz v1, :cond_31

    iget-boolean v1, v0, Lxd/d;->B:Z

    if-nez v1, :cond_31

    invoke-virtual {v0}, Lxd/d;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_31
    iget v1, v0, Lxd/d;->y:F

    invoke-virtual {v0, v1}, Lxd/d;->f(F)V

    goto/16 :goto_29

    :cond_32
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_33
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_34
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :pswitch_4
    invoke-virtual {v1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getRemoteViewBundle()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_5f

    const-string v2, "requestClass"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "bundle.getString(\"requestClass\", \"\")"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "remoteViews"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/widget/RemoteViews;

    const-string v4, "position"

    invoke-virtual {v1, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "priority"

    invoke-virtual {v1, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    if-nez v3, :cond_35

    const/4 v5, 0x1

    goto :goto_16

    :cond_35
    const/4 v5, 0x0

    :goto_16
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "    requestClass: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", null: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", position: "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", priority: "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v5, v0, Lxd/r0;->n:Lxd/x0;

    if-eqz v3, :cond_3b

    new-instance v6, Ltd/f;

    iget-object v7, v5, Lxd/x0;->a:Landroid/content/Context;

    invoke-direct {v6, v7, v2, v3, v1}, Ltd/f;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/widget/RemoteViews;I)V

    iget-object v1, v6, Ltd/f;->b:Ljava/lang/String;

    invoke-virtual {v5, v4, v1}, Lxd/x0;->e(ILjava/lang/String;)V

    if-eqz v1, :cond_36

    const-string v2, "honeyboard"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_37

    move v1, v2

    goto :goto_17

    :cond_36
    const/4 v2, 0x1

    const/4 v3, 0x0

    :cond_37
    move v1, v2

    move v2, v3

    :goto_17
    if-eqz v2, :cond_38

    move v4, v3

    :cond_38
    if-eqz v4, :cond_3a

    if-eq v4, v1, :cond_39

    goto :goto_18

    :cond_39
    iget-object v1, v5, Lxd/x0;->f:Ljava/util/PriorityQueue;

    invoke-virtual {v1, v6}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_3a
    iget-object v1, v5, Lxd/x0;->e:Ljava/util/PriorityQueue;

    invoke-virtual {v1, v6}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    :goto_18
    iget-object v1, v6, Ltd/f;->d:Landroid/view/View;

    invoke-virtual {v5, v1}, Lxd/x0;->a(Landroid/view/View;)V

    goto :goto_19

    :cond_3b
    invoke-virtual {v5, v4, v2}, Lxd/x0;->e(ILjava/lang/String;)V

    :goto_19
    invoke-virtual {v0}, Lxd/r0;->u()V

    goto/16 :goto_29

    :pswitch_5
    invoke-virtual {v1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getIconBitmapBundle()Landroid/os/Bundle;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v2, v0, Lxd/r0;->l:Ltd/b;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "defaultIcon"

    invoke-virtual {v1, v4}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    iget-object v4, v2, Ltd/b;->c:[Ljava/lang/String;

    array-length v5, v4

    move v9, v3

    :goto_1a
    if-ge v9, v5, :cond_3c

    aget-object v10, v4, v9

    invoke-virtual {v2, v1, v10}, Ltd/b;->b(Landroid/os/Bundle;Ljava/lang/String;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_1a

    :cond_3c
    invoke-virtual {v2}, Ltd/b;->d()V

    iget-object v1, v0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz v1, :cond_47

    iget-object v2, v1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->l:Ltd/b;

    if-eqz v2, :cond_46

    iget-object v4, v2, Ltd/b;->e:[Ljava/lang/Integer;

    array-length v4, v4

    move v5, v3

    :goto_1b
    iget-object v6, v1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->m:Ljava/util/LinkedHashMap;

    if-ge v5, v4, :cond_3e

    iget-object v9, v2, Ltd/b;->e:[Ljava/lang/Integer;

    aget-object v9, v9, v5

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iget-object v10, v2, Ltd/b;->c:[Ljava/lang/String;

    aget-object v10, v10, v5

    invoke-virtual {v2, v10}, Ltd/b;->a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    if-eqz v10, :cond_3d

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v6, :cond_3d

    invoke-virtual {v6, v10}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_3d
    add-int/lit8 v5, v5, 0x1

    goto :goto_1b

    :cond_3e
    iget-object v4, v2, Ltd/b;->f:[Ljava/lang/Integer;

    array-length v5, v4

    move v9, v3

    :goto_1c
    if-ge v9, v5, :cond_40

    aget-object v10, v4, v9

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iget-object v12, v2, Ltd/b;->d:[Ljava/lang/String;

    aget-object v12, v12, v9

    invoke-virtual {v2, v12}, Ltd/b;->a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    if-eqz v12, :cond_3f

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v10, :cond_3f

    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_3f
    add-int/lit8 v9, v9, 0x1

    goto :goto_1c

    :cond_40
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->f()V

    iget v2, v1, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->z:F

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;->b(F)V

    iget-object v1, v0, Lxd/r0;->G:Lxd/d;

    if-eqz v1, :cond_45

    iget-object v2, v1, Lxd/d;->s:Ltd/b;

    if-eqz v2, :cond_44

    iget-object v4, v2, Ltd/b;->h:[Ljava/lang/Integer;

    array-length v4, v4

    :goto_1d
    if-ge v3, v4, :cond_42

    iget-object v5, v2, Ltd/b;->h:[Ljava/lang/Integer;

    aget-object v5, v5, v3

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v6, v2, Ltd/b;->g:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-virtual {v2, v6}, Ltd/b;->a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    if-eqz v6, :cond_41

    iget-object v8, v1, Lxd/d;->x:Ljava/util/LinkedHashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarKeyButtonView;

    if-eqz v5, :cond_41

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_41
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    :cond_42
    invoke-virtual {v1}, Lxd/d;->k()V

    iget v2, v1, Lxd/d;->y:F

    invoke-virtual {v1, v2}, Lxd/d;->f(F)V

    iget-object v0, v0, Lxd/r0;->J:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    if-eqz v0, :cond_43

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->g()V

    goto/16 :goto_29

    :cond_43
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_44
    const/4 v0, 0x0

    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_45
    const/4 v0, 0x0

    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_46
    const/4 v0, 0x0

    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_47
    const/4 v0, 0x0

    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :pswitch_6
    invoke-virtual {v1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getRotationLocked()Z

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "rotationLocked: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Ltd/c;->i:Ltd/c;

    if-nez v0, :cond_48

    new-instance v0, Ltd/c;

    invoke-direct {v0}, Ltd/c;-><init>()V

    sput-object v0, Ltd/c;->i:Ltd/c;

    :cond_48
    move-object v2, v0

    invoke-virtual {v1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getRotationLocked()Z

    move-result v1

    :try_start_1
    iput-boolean v1, v2, Ltd/c;->e:Z

    iget-object v0, v2, Ltd/c;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/function/Consumer;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1e

    :catch_1
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to run onRotationLockedChanged() rotationLocked : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto/16 :goto_29

    :pswitch_7
    invoke-virtual {v0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v2

    iget-boolean v2, v2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->i0:Z

    if-eqz v2, :cond_49

    goto/16 :goto_29

    :cond_49
    invoke-virtual {v1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getAppearance()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "updateAppearance appearance:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v4, v0, Lxd/r0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v5, "RecentShowing"

    invoke-static {v4, v5}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    if-eqz v4, :cond_4a

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_4a

    const/4 v4, 0x1

    goto :goto_1f

    :cond_4a
    move v4, v3

    :goto_1f
    and-int/lit8 v5, v2, 0x40

    if-eqz v5, :cond_4b

    goto :goto_23

    :cond_4b
    and-int/lit16 v5, v2, 0x80

    if-eqz v5, :cond_4c

    goto :goto_22

    :cond_4c
    and-int/lit8 v5, v2, 0x2

    if-eqz v5, :cond_4d

    invoke-virtual {v0}, Lxd/r0;->q()V

    goto :goto_25

    :cond_4d
    and-int/lit16 v2, v2, 0x100

    if-eqz v2, :cond_51

    if-nez v4, :cond_51

    sget-object v2, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATIONBAR_USE_THEME_DEFAULT()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v2

    iget-object v4, v0, Lxd/r0;->q:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v4, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_4e

    goto :goto_20

    :cond_4e
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_4f

    const/4 v2, 0x1

    goto :goto_21

    :cond_4f
    :goto_20
    move v2, v3

    :goto_21
    if-eqz v2, :cond_50

    :goto_22
    const/16 v2, 0x33

    move v4, v3

    goto :goto_24

    :cond_50
    invoke-virtual {v0}, Lxd/r0;->q()V

    goto :goto_25

    :cond_51
    move v10, v3

    :goto_23
    const/4 v2, 0x1

    move v4, v2

    move v2, v10

    :goto_24
    invoke-virtual {v0, v2, v4}, Lxd/r0;->p(IZ)V

    :goto_25
    invoke-virtual {v1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->getAppearance()I

    move-result v1

    and-int/lit8 v2, v1, 0x40

    if-nez v2, :cond_53

    and-int/2addr v1, v9

    if-eqz v1, :cond_52

    goto :goto_26

    :cond_52
    move v1, v3

    goto :goto_27

    :cond_53
    :goto_26
    const/4 v1, 0x1

    :goto_27
    invoke-virtual {v0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->K:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_5f

    iget-object v2, v0, Lxd/r0;->n:Lxd/x0;

    iget-object v2, v2, Lxd/x0;->e:Ljava/util/PriorityQueue;

    invoke-virtual {v2}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ltd/f;

    if-eqz v2, :cond_54

    const-string v3, "com.samsung.android.game.gametools"

    iget-object v2, v2, Ltd/f;->b:Ljava/lang/String;

    invoke-static {v3, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    :cond_54
    if-eqz v3, :cond_5f

    sget-object v2, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getENABLED_GAME_DOUBLE_SWIPE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v3

    iget-object v0, v0, Lxd/r0;->q:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v0, v3}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-nez v3, :cond_55

    goto :goto_28

    :cond_55
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_5f

    :goto_28
    invoke-virtual {v2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getSHOW_GAME_FLOATING_ICON()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v3

    invoke-interface {v0, v3}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-nez v3, :cond_56

    goto/16 :goto_29

    :cond_56
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez v3, :cond_5f

    if-eqz v1, :cond_5f

    invoke-virtual {v2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getSHOW_GAME_FLOATING_ICON()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    goto/16 :goto_29

    :cond_57
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;

    if-eqz v2, :cond_59

    iget-object v0, v0, Lxd/m0;->e:Lxd/r0;

    iget-object v0, v0, Lxd/r0;->G:Lxd/d;

    if-eqz v0, :cond_58

    check-cast v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->getRotation()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->isValid()Z

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onRotationProposal() rotation: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", isValid: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, v0, Lxd/d;->u:Lcom/android/systemui/shared/rotation/RotationButtonController;

    invoke-virtual {v3, v2, v1}, Lcom/android/systemui/shared/rotation/RotationButtonController;->onRotationProposal(IZ)V

    iget v0, v0, Lxd/d;->y:F

    invoke-virtual {v3, v0}, Lcom/android/systemui/shared/rotation/RotationButtonController;->setDarkIntensity(F)V

    goto :goto_29

    :cond_58
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_59
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$NotifyPayInfo;

    if-eqz v2, :cond_5b

    iget-object v0, v0, Lxd/m0;->e:Lxd/r0;

    iget-object v0, v0, Lxd/r0;->J:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    if-eqz v0, :cond_5a

    check-cast v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$NotifyPayInfo;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$NotifyPayInfo;->isShowing()Z

    move-result v1

    iput-boolean v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->q:Z

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->n()V

    goto :goto_29

    :cond_5a
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_5b
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;

    if-eqz v2, :cond_5d

    iget-object v0, v0, Lxd/m0;->e:Lxd/r0;

    iget-object v0, v0, Lxd/r0;->G:Lxd/d;

    if-eqz v0, :cond_5c

    check-cast v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$Disable;->getDisable2()I

    move-result v1

    iget-object v0, v0, Lxd/d;->u:Lcom/android/systemui/shared/rotation/RotationButtonController;

    invoke-virtual {v0, v1}, Lcom/android/systemui/shared/rotation/RotationButtonController;->onDisable2FlagChanged(I)V

    goto :goto_29

    :cond_5c
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_5d
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;

    if-eqz v2, :cond_5f

    iget-object v0, v0, Lxd/m0;->e:Lxd/r0;

    iget-object v0, v0, Lxd/r0;->G:Lxd/d;

    if-eqz v0, :cond_5e

    check-cast v1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->getDisplayId()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnSystemBarAttributesChanged;->getBehavior()I

    move-result v1

    iget-object v0, v0, Lxd/d;->u:Lcom/android/systemui/shared/rotation/RotationButtonController;

    invoke-virtual {v0, v2, v1}, Lcom/android/systemui/shared/rotation/RotationButtonController;->onBehaviorChanged(II)V

    goto :goto_29

    :cond_5e
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_5f
    :goto_29
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
