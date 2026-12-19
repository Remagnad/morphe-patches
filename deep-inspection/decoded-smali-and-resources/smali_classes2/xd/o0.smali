.class public final Lxd/o0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:I

.field public final synthetic h:Lxd/r0;


# direct methods
.method public constructor <init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxd/o0;->h:Lxd/r0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lxd/o0;

    iget-object p0, p0, Lxd/o0;->h:Lxd/r0;

    invoke-direct {v0, p0, p2}, Lxd/o0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    iput p0, v0, Lxd/o0;->e:I

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lxd/o0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxd/o0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxd/o0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p1, p0, Lxd/o0;->e:I

    const-string v0, "update layout state = "

    invoke-static {v0, p1}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lxd/o0;->h:Lxd/r0;

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    const/16 v2, 0x3f

    invoke-static {p0, v0, v0, v2}, Lxd/r0;->s(Lxd/r0;IZI)V

    invoke-virtual {p0}, Lxd/r0;->r()V

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->k()V

    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v2

    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->J:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-ne v3, v1, :cond_1

    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Y:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->e0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-ne v3, v1, :cond_1

    iget-boolean v3, v2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->h0:Z

    if-eqz v3, :cond_1

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->p:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    move v2, v0

    :goto_1
    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x0

    const/16 v5, 0x8

    const-string v6, "taskbarContainer"

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Lxd/r0;->k()Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_3

    const-string p1, "stash enable. don\'t update taskbar state"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz p0, :cond_2

    invoke-virtual {p0, v5}, Landroid/view/View;->setVisibility(I)V

    return-object v3

    :cond_2
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_3
    const/4 v2, 0x0

    if-eqz p1, :cond_6

    iget-object v5, p0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    const-string v7, "navigationBarButtonsLayout"

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_6

    iget-object v5, p0, Lxd/r0;->F:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Landroid/view/View;->getAlpha()F

    move-result v5

    cmpl-float v5, v5, v2

    if-lez v5, :cond_6

    invoke-virtual {p0, v0}, Lxd/r0;->i(Z)V

    goto :goto_2

    :cond_4
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_5
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_6
    :goto_2
    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz p1, :cond_15

    iget-object v7, p0, Lxd/r0;->L:Lyd/c;

    if-eqz v7, :cond_16

    check-cast v7, Lyd/b;

    iget-object v8, v7, Lyd/c;->j:Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    invoke-virtual {v8, v0}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->getProperty(I)Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;

    move-result-object v8

    invoke-virtual {v8, v5}, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->setValue(F)V

    invoke-virtual {v7}, Lyd/b;->d()Z

    move-result v8

    iget-object v9, v7, Lyd/c;->l:Lyd/d;

    iget-object v10, v7, Lyd/b;->q:Landroid/content/SharedPreferences;

    iget-object v11, v7, Lyd/b;->o:Landroid/content/Context;

    iget-object v12, v7, Lyd/b;->m:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    if-eqz v8, :cond_10

    invoke-virtual {v7}, Lyd/b;->c()Z

    move-result v8

    if-nez v8, :cond_10

    invoke-virtual {v12}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v8

    invoke-interface {v8}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_7

    goto/16 :goto_6

    :cond_7
    iget-boolean v8, v7, Lyd/b;->r:Z

    if-eqz v8, :cond_8

    const-string v0, "Already Taskbar Tips is shown."

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_8
    move-object v8, v9

    check-cast v8, Lgl/q;

    invoke-virtual {v8}, Lgl/q;->getHoneySystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/HoneySystemController;->getActivityData()Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    move-result-object v8

    if-eqz v8, :cond_9

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getActivity()Ljava/lang/ref/WeakReference;

    move-result-object v8

    if-eqz v8, :cond_9

    invoke-virtual {v8}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/Activity;

    goto :goto_3

    :cond_9
    move-object v8, v4

    :goto_3
    if-eqz v8, :cond_a

    move v0, v1

    :cond_a
    if-nez v0, :cond_b

    const-string v0, "Launcher was not created."

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_b
    iget-object v0, v7, Lyd/c;->e:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v8, 0x20

    if-ne v0, v8, :cond_c

    move v0, v1

    goto :goto_4

    :cond_c
    const/4 v0, 0x0

    :goto_4
    if-eqz v0, :cond_e

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_d

    const v0, 0x7f120005

    goto :goto_5

    :cond_d
    const v0, 0x7f120003

    goto :goto_5

    :cond_e
    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_f

    const v0, 0x7f120004

    goto :goto_5

    :cond_f
    const v0, 0x7f120002

    :goto_5
    move-object v8, v9

    check-cast v8, Lgl/q;

    iget-object v8, v8, Lgl/q;->O1:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/ui/common/tips/TaskbarTips;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->initResources()Lcom/honeyspace/ui/common/tips/TaskbarTips;

    move-result-object v8

    invoke-virtual {v8, v0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->setAnimation(I)Lcom/honeyspace/ui/common/tips/TaskbarTips;

    move-result-object v0

    const v8, 0x7f1303e3

    invoke-virtual {v11, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-string v13, "context.getString(R.string.taskbar_tips1_title)"

    invoke-static {v8, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->setTitle(Ljava/lang/String;)Lcom/honeyspace/ui/common/tips/TaskbarTips;

    move-result-object v0

    const v8, 0x7f1303e2

    invoke-virtual {v11, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-string v13, "context.getString(R.string.taskbar_tips1_contents)"

    invoke-static {v8, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->setContents(Ljava/lang/String;)Lcom/honeyspace/ui/common/tips/TaskbarTips;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->show()V

    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v8, "is_task_bar_tips_shown"

    invoke-interface {v0, v8, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iput-boolean v1, v7, Lyd/b;->r:Z

    :cond_10
    :goto_6
    move-object v0, v9

    check-cast v0, Lgl/q;

    iget-object v0, v0, Lgl/q;->B1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->isNavigationGesture()Z

    move-result v0

    if-nez v0, :cond_11

    goto/16 :goto_8

    :cond_11
    iget-boolean v0, v7, Lyd/b;->t:Z

    if-nez v0, :cond_16

    iget-boolean v0, v7, Lyd/b;->s:Z

    if-nez v0, :cond_16

    invoke-virtual {v7}, Lyd/b;->d()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {v12}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_8

    :cond_12
    iget v0, v7, Lyd/b;->u:I

    const/16 v8, 0xa

    if-ge v0, v8, :cond_13

    add-int/2addr v0, v1

    iput v0, v7, Lyd/b;->u:I

    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v8, "enter_app_count"

    iget v7, v7, Lyd/b;->u:I

    invoke-interface {v0, v8, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_8

    :cond_13
    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_14

    const v0, 0x7f120007

    goto :goto_7

    :cond_14
    const v0, 0x7f120006

    :goto_7
    check-cast v9, Lgl/q;

    iget-object v8, v9, Lgl/q;->O1:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/ui/common/tips/TaskbarTips;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->initResources()Lcom/honeyspace/ui/common/tips/TaskbarTips;

    move-result-object v8

    invoke-virtual {v8, v0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->setAnimation(I)Lcom/honeyspace/ui/common/tips/TaskbarTips;

    move-result-object v0

    const v8, 0x7f1303e5

    invoke-virtual {v11, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "context.getString(R.string.taskbar_tips2_title)"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->setTitle(Ljava/lang/String;)Lcom/honeyspace/ui/common/tips/TaskbarTips;

    move-result-object v0

    const v8, 0x7f1303e4

    invoke-virtual {v11, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "context.getString(R.string.taskbar_tips2_contents)"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->setContents(Ljava/lang/String;)Lcom/honeyspace/ui/common/tips/TaskbarTips;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->show()V

    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v8, "is_task_bar_hide_tips_shown"

    invoke-interface {v0, v8, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iput-boolean v1, v7, Lyd/b;->s:Z

    goto :goto_8

    :cond_15
    iget-object v0, p0, Lxd/r0;->L:Lyd/c;

    if-eqz v0, :cond_16

    check-cast v0, Lyd/b;

    iget-object v7, v0, Lyd/c;->l:Lyd/d;

    check-cast v7, Lgl/q;

    iget-object v7, v7, Lgl/q;->O1:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/ui/common/tips/TaskbarTips;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->hide()V

    invoke-virtual {v0}, Lyd/c;->a()Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->hide()V

    iget-object v0, v0, Lyd/c;->l:Lyd/d;

    check-cast v0, Lgl/q;

    iget-object v0, v0, Lgl/q;->P1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->hide()V

    :cond_16
    :goto_8
    invoke-virtual {p0}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Z:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-static {p0}, Lxd/r0;->a(Lxd/r0;)I

    move-result p1

    iget-object v0, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v0, :cond_17

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;->i:Z

    iget-object p0, p0, Lxd/r0;->m:Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    invoke-interface {p0, p1, v0}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->updateTaskbarState(IZ)V

    goto/16 :goto_d

    :cond_17
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_18
    iget-object v0, p0, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz v0, :cond_22

    new-instance v6, Lxd/i0;

    invoke-direct {v6, p0, p1}, Lxd/i0;-><init>(Lxd/r0;Z)V

    iget-object p0, p0, Lxd/r0;->o:Lxd/f1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p1, p0, Lxd/f1;->p:Z

    if-eqz p1, :cond_19

    iget-object p1, p0, Lxd/f1;->h:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_19

    const-string p1, "skip animation because of stash"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_d

    :cond_19
    iget-object p1, p0, Lxd/f1;->n:Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_1a

    invoke-interface {p1}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result p1

    if-ne p1, v1, :cond_1a

    move p1, v1

    goto :goto_9

    :cond_1a
    const/4 p1, 0x0

    :goto_9
    if-nez p1, :cond_20

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result p1

    cmpg-float p1, p1, v2

    if-nez p1, :cond_1b

    move p1, v1

    goto :goto_a

    :cond_1b
    const/4 p1, 0x0

    :goto_a
    if-eqz p1, :cond_1c

    invoke-virtual {p0}, Lxd/f1;->b()Z

    move-result p1

    if-eqz p1, :cond_1e

    :cond_1c
    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result p1

    cmpg-float p1, p1, v5

    if-nez p1, :cond_1d

    move p1, v1

    goto :goto_b

    :cond_1d
    const/4 p1, 0x0

    :goto_b
    if-eqz p1, :cond_20

    invoke-virtual {p0}, Lxd/f1;->b()Z

    move-result p1

    if-eqz p1, :cond_20

    :cond_1e
    invoke-virtual {p0}, Lxd/f1;->b()Z

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "already task bar state "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lxd/f1;->b()Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 p0, 0x0

    goto :goto_c

    :cond_1f
    const/16 p0, 0x8

    :goto_c
    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_d

    :cond_20
    invoke-virtual {p0}, Lxd/f1;->b()Z

    move-result p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "animation start. task bar state "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lxd/f1;->n:Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_21

    invoke-interface {p1}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-static {p1, v4, v1, v4}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_21
    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lxd/e1;

    invoke-direct {v10, p0, v6, v0, v4}, Lxd/e1;-><init>(Lxd/f1;Ljava/lang/Runnable;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lxd/f1;->n:Lkotlinx/coroutines/Job;

    :goto_d
    return-object v3

    :cond_22
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method
