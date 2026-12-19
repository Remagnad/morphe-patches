.class public final synthetic Le2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Le2/a;->e:I

    iput-object p2, p0, Le2/a;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Le2/a;->e:I

    const/4 v3, 0x0

    const-string v4, "it"

    const-string v5, "v"

    const/4 v6, 0x1

    const-string v7, "this$0"

    const/4 v8, 0x0

    iget-object v0, v0, Le2/a;->h:Ljava/lang/Object;

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_d

    :pswitch_0
    check-cast v0, Loj/b;

    sget v2, Loj/b;->t:I

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f0a0617

    iget-object v4, v0, Loj/b;->h:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-ne v1, v2, :cond_2

    iget-object v1, v0, Loj/b;->m:Landroid/widget/RadioButton;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v6}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :goto_0
    iget-object v0, v0, Loj/b;->n:Landroid/widget/RadioButton;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :goto_1
    sget-object v0, Lki/a;->g:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v4, v0, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    goto :goto_4

    :cond_2
    const v2, 0x7f0a05cf

    if-ne v1, v2, :cond_5

    iget-object v1, v0, Loj/b;->n:Landroid/widget/RadioButton;

    if-nez v1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v1, v6}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :goto_2
    iget-object v0, v0, Loj/b;->m:Landroid/widget/RadioButton;

    if-nez v0, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v0, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :goto_3
    sget-object v0, Lki/a;->g:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v4, v0, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    :cond_5
    :goto_4
    return-void

    :pswitch_1
    check-cast v0, Lhj/r0;

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lhj/r0;->n:Lni/a;

    if-eqz v0, :cond_7

    check-cast v0, Lhj/h;

    iget-object v0, v0, Lhj/h;->a:Lkotlin/jvm/internal/k;

    if-eqz v0, :cond_7

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v3, :cond_6

    move-object v8, v2

    check-cast v8, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    :cond_6
    if-eqz v8, :cond_7

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v8, v2}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    return-void

    :pswitch_2
    check-cast v0, Lni/d;

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lni/d;->m:Lni/a;

    if-eqz v0, :cond_9

    check-cast v0, Lhj/h;

    iget-object v0, v0, Lhj/h;->a:Lkotlin/jvm/internal/k;

    if-eqz v0, :cond_9

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v3, :cond_8

    move-object v8, v2

    check-cast v8, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    :cond_8
    if-eqz v8, :cond_9

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v8, v2}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    return-void

    :pswitch_3
    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-static {v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->d(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)V

    return-void

    :pswitch_4
    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;

    sget v1, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->x:I

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->h()V

    return-void

    :pswitch_5
    check-cast v0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;

    invoke-static {v0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;->a(Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;)V

    return-void

    :pswitch_6
    check-cast v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    sget v1, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->v:I

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onClick, tasks = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.ScrollListener"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lie/k0;

    check-cast v1, Lie/f;

    iget-boolean v1, v1, Lie/f;->n:Z

    if-eqz v1, :cond_a

    const-string v1, "onClick, touch blocked"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_5

    :cond_a
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getRecentsView()Lie/f;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-virtual {v1, v0}, Lie/f;->p(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    :cond_b
    :goto_5
    return-void

    :pswitch_7
    check-cast v0, Lie/q1;

    sget-object v1, Lie/q1;->F:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "dismissAllTask()"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lie/q1;->f()Lie/u0;

    move-result-object v1

    new-instance v2, Lie/i1;

    invoke-direct {v2, v0, v3}, Lie/i1;-><init>(Lie/q1;I)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v1, Lie/u0;->E:Landroid/animation/AnimatorSet;

    if-eqz v4, :cond_c

    invoke-virtual {v4}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v4

    if-ne v4, v6, :cond_c

    move v4, v6

    goto :goto_6

    :cond_c
    move v4, v3

    :goto_6
    if-eqz v4, :cond_d

    goto/16 :goto_9

    :cond_d
    new-instance v4, Landroid/animation/AnimatorSet;

    invoke-direct {v4}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v4, v1, Lie/u0;->E:Landroid/animation/AnimatorSet;

    iget-object v5, v1, Lie/u0;->p:Landroidx/recyclerview/widget/RecyclerView;

    const-string v7, "recentsView"

    if-eqz v5, :cond_16

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    move v9, v3

    move v10, v9

    :goto_7
    if-ge v9, v5, :cond_13

    iget-object v11, v1, Lie/u0;->p:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v11, :cond_12

    invoke-virtual {v11, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    if-nez v11, :cond_e

    goto :goto_8

    :cond_e
    iget-object v12, v1, Lie/u0;->p:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v12, :cond_11

    invoke-virtual {v12, v11}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v12

    iget-object v13, v1, Lie/u0;->o:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v14

    if-le v14, v12, :cond_f

    const/4 v14, -0x1

    if-eq v12, v14, :cond_f

    invoke-virtual {v13, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lee/b;

    iget-object v12, v12, Lee/b;->c:Lw8/h0;

    iget-object v12, v12, Lw8/h0;->a:Ljava/lang/Object;

    check-cast v12, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v12}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v12

    sget-object v13, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v12, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_f

    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    :cond_f
    iget-object v12, v1, Lie/u0;->p:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v12, :cond_10

    invoke-static {v12, v11}, Lk9/a;->r(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)Landroid/animation/ObjectAnimator;

    move-result-object v11

    invoke-virtual {v4, v11}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :goto_8
    add-int/lit8 v9, v9, 0x1

    goto :goto_7

    :cond_10
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_11
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_12
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_13
    new-instance v9, Lr3/o;

    const/4 v11, 0x4

    invoke-direct {v9, v1, v2, v11}, Lr3/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v4, v9}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object v1, v1, Lie/u0;->p:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_15

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "recentsView.context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v2, v6, [Ljava/lang/Object;

    sub-int/2addr v5, v10

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v3

    new-instance v3, Ltf/d;

    invoke-direct {v3, v1}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance v1, Ltf/a;

    invoke-direct {v1}, Ltf/a;-><init>()V

    const-string v5, "Close all"

    iput-object v5, v1, Ltf/a;->a:Ljava/lang/String;

    iput-object v2, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v3, v1}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    invoke-virtual {v4}, Landroid/animation/AnimatorSet;->start()V

    :goto_9
    iget-object v0, v0, Lie/q1;->vibrator:Lre/g;

    if-eqz v0, :cond_14

    sget v1, Lre/g;->l:I

    invoke-virtual {v0, v1}, Lre/g;->e(I)V

    return-void

    :cond_14
    const-string v0, "vibrator"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_15
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_16
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :pswitch_8
    check-cast v0, Lxd/r0;

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lxd/r0;->j()V

    return-void

    :pswitch_9
    check-cast v0, Lhc/k3;

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lhc/k3;->d()Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    move-result-object v2

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v9, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->p:Lcom/honeyspace/common/log/SALogging;

    iget-object v10, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->e:Landroid/content/Context;

    const-string v11, "900"

    const-string v12, "D071"

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x38

    const/16 v18, 0x0

    invoke-static/range {v9 .. v18}, Lcom/honeyspace/common/log/SALogging;->insertEventLogDeX$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    invoke-static {v2}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v19

    const/16 v20, 0x0

    const/16 v21, 0x0

    new-instance v3, Ljc/p1;

    invoke-direct {v3, v2, v1, v0, v8}, Ljc/p1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Landroid/view/View;Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlin/coroutines/Continuation;)V

    const/16 v23, 0x3

    const/16 v24, 0x0

    move-object/from16 v22, v3

    invoke-static/range {v19 .. v24}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object v0, Lcom/honeyspace/common/data/PanelState;->CLOSE:Lcom/honeyspace/common/data/PanelState;

    iget-object v1, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->q:Lcc/c;

    invoke-virtual {v1, v8, v0}, Lcc/c;->b(Landroid/view/View;Lcom/honeyspace/common/data/PanelState;)Lkotlinx/coroutines/Job;

    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->r:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->close()V

    :cond_17
    return-void

    :pswitch_a
    check-cast v0, Lwb/c;

    sget v2, Lwb/c;->i:I

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lwb/c;->onClick(Landroid/view/View;)V

    invoke-virtual {v0}, Lwb/c;->getManager()Lwb/d;

    move-result-object v1

    invoke-virtual {v0}, Lwb/c;->getClickEventId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "eventId"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v1, Lwb/d;->b:Lcom/honeyspace/common/log/SALogging;

    iget-object v3, v1, Lwb/d;->a:Landroid/content/Context;

    const-string v4, "601"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_b
    check-cast v0, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;

    invoke-static {v0}, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;->a(Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;)V

    return-void

    :pswitch_c
    check-cast v0, Lcom/honeyspace/ui/common/tips/TaskbarTips;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->a(Lcom/honeyspace/ui/common/tips/TaskbarTips;Landroid/view/View;)V

    return-void

    :pswitch_d
    check-cast v0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;->a(Lcom/honeyspace/ui/common/tips/TaskbarStashTips;Landroid/view/View;)V

    return-void

    :pswitch_e
    check-cast v0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;->b(Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;Landroid/view/View;)V

    return-void

    :pswitch_f
    check-cast v0, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->a(Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;Landroid/view/View;)V

    return-void

    :pswitch_10
    check-cast v0, Laa/g;

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Landroid/view/ContextThemeWrapper;

    const v4, 0x7f140389

    invoke-direct {v3, v2, v4}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    new-instance v4, Landroidx/appcompat/widget/f2;

    const v5, 0x800005

    invoke-direct {v4, v3, v1, v5}, Landroidx/appcompat/widget/f2;-><init>(Landroid/view/ContextThemeWrapper;Landroid/view/View;I)V

    new-instance v1, Lj/k;

    invoke-direct {v1, v3}, Lj/k;-><init>(Landroid/content/Context;)V

    iget-object v3, v4, Landroidx/appcompat/widget/f2;->a:Lk/l;

    const v5, 0x7f0f0006

    invoke-virtual {v1, v5, v3}, Lj/k;->inflate(ILandroid/view/Menu;)V

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f0705c3

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f0705c4

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v4, v1, v3}, Landroidx/appcompat/widget/f2;->c(II)V

    new-instance v1, Lq4/p0;

    const/4 v3, 0x2

    invoke-direct {v1, v4, v0, v3, v2}, Lq4/p0;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object v1, v4, Landroidx/appcompat/widget/f2;->d:Landroidx/appcompat/widget/e2;

    invoke-virtual {v4}, Landroidx/appcompat/widget/f2;->d()V

    sget-object v0, Li9/c;->e:Li9/c;

    const-string v1, "0"

    invoke-virtual {v0, v1}, Li9/c;->d(Ljava/lang/String;)V

    return-void

    :pswitch_11
    check-cast v0, Lu9/s;

    sget v2, Lu9/a;->l:I

    const-string v2, "$quickAction"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lu9/s;->c:Lum/c;

    if-eqz v0, :cond_18

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_18
    return-void

    :pswitch_12
    check-cast v0, Lt9/a;

    sget v2, Lt9/m;->i:I

    const-string v2, "$card"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lt9/a;->j:Lum/c;

    if-eqz v0, :cond_19

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    return-void

    :pswitch_13
    check-cast v0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;

    invoke-static {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;->a(Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoard;Landroid/view/View;)V

    return-void

    :pswitch_14
    check-cast v0, La7/r;

    iget-object v1, v0, La7/r;->f:Landroid/widget/EditText;

    if-nez v1, :cond_1a

    goto :goto_b

    :cond_1a
    invoke-virtual {v1}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v1

    iget-object v2, v0, La7/r;->f:Landroid/widget/EditText;

    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Landroid/widget/TextView;->getTransformationMethod()Landroid/text/method/TransformationMethod;

    move-result-object v2

    instance-of v2, v2, Landroid/text/method/PasswordTransformationMethod;

    if-eqz v2, :cond_1b

    move v3, v6

    :cond_1b
    if-eqz v3, :cond_1c

    iget-object v2, v0, La7/r;->f:Landroid/widget/EditText;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    goto :goto_a

    :cond_1c
    iget-object v2, v0, La7/r;->f:Landroid/widget/EditText;

    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    :goto_a
    if-ltz v1, :cond_1d

    iget-object v2, v0, La7/r;->f:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1d
    invoke-virtual {v0}, La7/m;->q()V

    :goto_b
    return-void

    :pswitch_15
    check-cast v0, La7/i;

    invoke-virtual {v0}, La7/i;->u()V

    return-void

    :pswitch_16
    check-cast v0, La7/d;

    iget-object v1, v0, La7/d;->e:Landroid/widget/EditText;

    if-nez v1, :cond_1e

    goto :goto_c

    :cond_1e
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    if-eqz v1, :cond_1f

    invoke-interface {v1}, Landroid/text/Editable;->clear()V

    :cond_1f
    invoke-virtual {v0}, La7/m;->q()V

    :goto_c
    return-void

    :pswitch_17
    check-cast v0, Lcom/google/android/material/chip/SeslExpandableContainer;

    iget-boolean v1, v0, Lcom/google/android/material/chip/SeslExpandableContainer;->k:Z

    xor-int/2addr v1, v6

    iput-boolean v1, v0, Lcom/google/android/material/chip/SeslExpandableContainer;->k:Z

    invoke-virtual {v0}, Lcom/google/android/material/chip/SeslExpandableContainer;->a()V

    new-instance v1, Lm6/r;

    invoke-direct {v1, v0, v6}, Lm6/r;-><init>(Lcom/google/android/material/chip/SeslExpandableContainer;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_18
    check-cast v0, Lcom/android/systemui/shared/rotation/RotationButtonController;

    invoke-static {v0, v1}, Lcom/android/systemui/shared/rotation/RotationButtonController;->f(Lcom/android/systemui/shared/rotation/RotationButtonController;Landroid/view/View;)V

    return-void

    :pswitch_19
    check-cast v0, Lcom/android/homescreen/settings/RelativeViewPreference;

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/android/homescreen/settings/RelativeViewPreference;->e0:Landroid/content/Intent;

    iget-object v0, v0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    :pswitch_1a
    check-cast v0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    sget v1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->p:I

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->l:Landroid/widget/Switch;

    const-string v2, "darkSwitch"

    if-eqz v1, :cond_21

    invoke-virtual {v1}, Landroid/widget/Switch;->toggle()V

    iget-object v1, v0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->l:Landroid/widget/Switch;

    if-eqz v1, :cond_20

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->b(Z)V

    return-void

    :cond_20
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_21
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :pswitch_1b
    check-cast v0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;

    sget v1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->j:I

    invoke-static {v0, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->onBackInvoked()V

    return-void

    :pswitch_1c
    check-cast v0, Landroidx/picker/features/composable/ActionableComposableViewHolder;

    invoke-static {v0, v1}, Landroidx/picker/features/composable/ActionableComposableViewHolder;->a(Landroidx/picker/features/composable/ActionableComposableViewHolder;Landroid/view/View;)V

    return-void

    :goto_d
    check-cast v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;

    sget-boolean v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgePanels;->A:Z

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhi/a;->x0(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "EG_111"

    const-string v2, "EG_1111"

    invoke-static {v0, v1, v2}, Lgi/k;->O(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
