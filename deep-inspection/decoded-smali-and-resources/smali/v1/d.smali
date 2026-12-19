.class public final synthetic Lv1/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lv1/d;->e:I

    iput-object p2, p0, Lv1/d;->h:Ljava/lang/Object;

    iput-object p3, p0, Lv1/d;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;Landroidx/picker/loader/select/SelectableItem;)V
    .locals 1

    .line 2
    const/4 v0, 0x4

    iput v0, p0, Lv1/d;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv1/d;->i:Ljava/lang/Object;

    iput-object p2, p0, Lv1/d;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v9, v0, Lv1/d;->e:I

    const-string v10, "android.speech.action.RECOGNIZE_SPEECH"

    const-string v11, "voiceResultLauncher"

    const-string v12, "$this_apply"

    const-string v13, "it"

    const-string v14, "$this_with"

    const-string v15, "click chip "

    const-string v4, ""

    const-string v2, "context"

    const-string v5, "v"

    const-string v6, "$cardItem"

    const-string v8, "$this_run"

    const-string v3, "this$0"

    iget-object v7, v0, Lv1/d;->i:Ljava/lang/Object;

    iget-object v0, v0, Lv1/d;->h:Ljava/lang/Object;

    packed-switch v9, :pswitch_data_0

    goto/16 :goto_23

    :pswitch_0
    check-cast v0, Landroid/widget/ImageView;

    check-cast v7, Loj/k;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v1, :cond_0

    sget-object v3, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->hideKeyboard(Landroid/content/Context;Landroid/view/View;)V

    :cond_0
    iget-object v0, v7, Loj/k;->u:Landroidx/activity/result/d;

    if-eqz v0, :cond_1

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroidx/activity/result/d;->a(Ljava/lang/Object;)V

    return-void

    :cond_1
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :pswitch_1
    check-cast v0, Lwh/d;

    check-cast v7, Lth/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v7, Lth/d;->c:Ljava/lang/String;

    iget-object v0, v0, Lwh/d;->e:Landroidx/picker/widget/g;

    iget-object v2, v0, Landroidx/picker/widget/g;->h:Ljava/lang/Object;

    check-cast v2, Lwh/c;

    iget-object v0, v0, Landroidx/picker/widget/g;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/g;

    iget-object v2, v2, Lwh/c;->i:Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/systemui/shared/condition/d;

    const/16 v4, 0x8

    invoke-direct {v3, v4, v1}, Lcom/android/systemui/shared/condition/d;-><init>(ILjava/lang/Object;)V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    iget-object v2, v0, Landroidx/picker/widget/g;->h:Ljava/lang/Object;

    check-cast v2, Ln0/f;

    iget-object v0, v0, Landroidx/picker/widget/g;->i:Ljava/lang/Object;

    check-cast v0, Lrh/a;

    iget-object v0, v0, Lrh/a;->a:Ljava/lang/String;

    new-instance v3, Lsh/f;

    invoke-direct {v3, v1}, Lsh/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v3}, Ln0/f;->d(Ljava/lang/String;Lsh/c;)V

    return-void

    :pswitch_2
    check-cast v0, Lof/n2;

    check-cast v7, Llf/i0;

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$app"

    invoke-static {v7, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v3

    sget-object v5, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-eq v3, v5, :cond_2

    const-string v1, "onAppClick() skip click item screen is not in Home"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_2
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v1, "onAppClick() skip click item state is in transition"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_3
    sget-object v3, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v1, "onAppClick() skip click item quickoption is showing"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_4
    iget-object v3, v0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/HomeScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v1, "onAppClick() skip click item in drag state"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_5
    iget-object v5, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->d0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_6

    const/4 v5, 0x1

    goto :goto_0

    :cond_6
    const/4 v5, 0x0

    :goto_0
    if-eqz v5, :cond_7

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->toggleCheckBox()V

    invoke-virtual {v7}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v2, v1}, Lof/n2;->w(IZ)V

    const-string v1, "onAppClick() skip click item while multi select mode"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_7
    invoke-virtual {v7}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v5

    instance-of v5, v5, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v5, :cond_a

    invoke-virtual {v7}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v5

    instance-of v6, v5, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v6, :cond_8

    check-cast v5, Lcom/honeyspace/sdk/source/entity/IconItem;

    goto :goto_1

    :cond_8
    const/4 v5, 0x0

    :goto_1
    if-eqz v5, :cond_9

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    if-eqz v5, :cond_9

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/entity/IconState;

    if-eqz v5, :cond_9

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/IconState;->isGrayOrDimState()Z

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_9

    const/4 v5, 0x1

    goto :goto_2

    :cond_9
    const/4 v5, 0x0

    :goto_2
    if-eqz v5, :cond_a

    goto/16 :goto_6

    :cond_a
    invoke-virtual {v7}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "onAppClick() id: "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", event "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v5, "icon"

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v5, v7, Llf/e0;

    iget-object v6, v0, Lof/n2;->k:Lcom/honeyspace/sdk/HoneyActionController;

    if-eqz v5, :cond_10

    move-object v5, v7

    check-cast v5, Llf/e0;

    iget-object v5, v5, Llf/e0;->m:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v8

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_b
    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    sget-object v12, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v11

    invoke-virtual {v12, v13, v11}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiWindow(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v11

    const/4 v12, 0x1

    xor-int/2addr v11, v12

    if-eqz v11, :cond_b

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_c
    new-instance v8, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v9, v10}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v8, v10}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_d

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getLabel()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_d
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-interface {v6}, Lcom/honeyspace/sdk/HoneyActionController;->getStartPairActivity()Lum/f;

    move-result-object v4

    const/4 v6, 0x3

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static {v5, v8, v8, v6, v9}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->createStartIntentMessage$default(Lcom/honeyspace/sdk/source/entity/PairAppsItem;ZZILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    invoke-interface {v4, v6, v5, v1}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_e
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    instance-of v1, v1, Landroid/app/Activity;

    if-eqz v1, :cond_f

    new-instance v1, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;

    invoke-direct {v1}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;-><init>()V

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v1, v5, v8}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->setMessage(Landroid/content/Context;Ljava/util/List;)Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;

    move-result-object v1

    new-instance v5, Li1/a;

    const/16 v6, 0x1c

    invoke-direct {v5, v6, v0, v7}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v5}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->setCallback(Lum/a;)Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;

    move-result-object v1

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {v5, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroid/app/Activity;

    invoke-virtual {v5}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v5

    invoke-virtual {v1, v5, v4}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    goto :goto_5

    :cond_f
    const-string v1, "parentHoney context is not activity"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_5

    :cond_10
    invoke-interface {v6}, Lcom/honeyspace/sdk/HoneyActionController;->getStartShellTransition()Lum/e;

    move-result-object v4

    invoke-virtual {v7}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v5

    invoke-interface {v4, v5, v1}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_5
    iget-object v1, v0, Lof/n2;->E:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/log/SALogging;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v7}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    const-string v5, "101"

    const-string v6, "1"

    invoke-virtual {v1, v2, v5, v6, v4}, Lcom/honeyspace/common/log/SALogging;->loggingForLaunchingIcon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    invoke-virtual {v7}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    instance-of v1, v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v1, :cond_11

    invoke-static {v3}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    new-instance v11, Lof/f2;

    const/4 v1, 0x0

    invoke-direct {v11, v0, v7, v1}, Lof/f2;-><init>(Lof/n2;Llf/i0;Lkotlin/coroutines/Continuation;)V

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_11
    :goto_6
    return-void

    :pswitch_3
    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;

    check-cast v7, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    sget v1, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->x:I

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "package:"

    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz v7, :cond_12

    invoke-static {v7}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->f(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)Ljava/lang/String;

    move-result-object v3

    goto :goto_7

    :cond_12
    const/4 v3, 0x0

    :goto_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const v1, 0x10008000

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v3, Ln0/g;->a:Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lo0/a;->b(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Bundle;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_9

    :catch_0
    if-eqz v7, :cond_13

    invoke-static {v7}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->f(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)Ljava/lang/String;

    move-result-object v7

    goto :goto_8

    :cond_13
    const/4 v7, 0x0

    :goto_8
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Details Setting not found : package +"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_9
    return-void

    :pswitch_4
    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    check-cast v7, Landroid/content/Context;

    invoke-static {v0, v7, v1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->a(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Landroid/content/Context;Landroid/view/View;)V

    return-void

    :pswitch_5
    check-cast v0, Lgf/q;

    check-cast v7, Lef/q;

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v7, Lef/q;->n:Lcom/honeyspace/ui/common/widget/WidgetListData;

    iget-object v2, v0, Lgf/q;->e:Ljava/util/ArrayList;

    invoke-static {v2, v1}, Lnm/m;->K0(Ljava/util/ArrayList;Ljava/lang/Object;)I

    move-result v1

    iget-object v3, v0, Lgf/q;->h:Lef/g0;

    iget-object v5, v3, Lef/g0;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListRecyclerView;

    const-string v6, "listViewBinding.listRecyclerView"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v8, 0x0

    :goto_a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v10, v8, 0x1

    if-ltz v8, :cond_19

    check-cast v9, Lcom/honeyspace/ui/common/widget/WidgetListData;

    if-eq v1, v8, :cond_18

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getType()I

    move-result v11

    const/4 v12, 0x4

    if-eq v11, v12, :cond_14

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getType()I

    move-result v11

    const/4 v12, 0x3

    if-eq v11, v12, :cond_14

    goto :goto_d

    :cond_14
    iget-object v11, v3, Lef/g0;->n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    if-eqz v11, :cond_15

    iget-object v11, v11, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    if-eqz v11, :cond_15

    invoke-virtual {v11}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    goto :goto_b

    :cond_15
    const/4 v11, 0x0

    :goto_b
    invoke-static {v11, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_17

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getType()I

    move-result v11

    const/4 v12, 0x3

    if-ne v11, v12, :cond_16

    const/4 v11, 0x2

    goto :goto_c

    :cond_16
    const/4 v11, 0x1

    goto :goto_c

    :cond_17
    const/4 v11, 0x0

    :goto_c
    invoke-virtual {v9, v11}, Lcom/honeyspace/ui/common/widget/WidgetListData;->setType(I)V

    invoke-virtual {v0, v8}, Landroidx/recyclerview/widget/k1;->notifyItemChanged(I)V

    invoke-virtual {v5, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_18
    :goto_d
    move v8, v10

    goto :goto_a

    :cond_19
    invoke-static {}, Luh/a;->k0()V

    const/4 v0, 0x0

    throw v0

    :cond_1a
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/widget/WidgetListData;

    iget-object v3, v3, Lef/g0;->n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    if-eqz v3, :cond_1b

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    if-eqz v3, :cond_1b

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    goto :goto_e

    :cond_1b
    const/4 v3, 0x0

    :goto_e
    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1c

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1c

    const/4 v3, 0x3

    goto :goto_f

    :cond_1c
    const/4 v3, 0x4

    :goto_f
    invoke-virtual {v5, v3}, Lcom/honeyspace/ui/common/widget/WidgetListData;->setType(I)V

    iget-object v3, v7, Lef/q;->o:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    if-eqz v3, :cond_1d

    iput v1, v3, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "widgetListData[indexOfData]"

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v3, v2}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->h(Lcom/honeyspace/ui/common/widget/WidgetListData;)V

    :cond_1d
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/k1;->notifyItemChanged(I)V

    return-void

    :pswitch_6
    check-cast v0, Lgf/p;

    check-cast v7, Lef/q;

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v7, Lef/q;->o:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    if-eqz v1, :cond_23

    iget-object v2, v7, Lef/q;->n:Lcom/honeyspace/ui/common/widget/WidgetListData;

    iget-object v3, v0, Lgf/p;->e:Ljava/util/ArrayList;

    invoke-static {v3, v2}, Lnm/m;->K0(Ljava/util/ArrayList;Ljava/lang/Object;)I

    move-result v2

    iget v4, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_1e

    add-int/lit8 v6, v2, 0x1

    if-eq v4, v6, :cond_1e

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget v4, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/k1;->notifyItemRemoved(I)V

    iget v4, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    add-int/2addr v4, v5

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/k1;->notifyItemChanged(I)V

    iput v5, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    :cond_1e
    iget v4, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    add-int/lit8 v6, v2, 0x1

    const-string v8, "widgetListData[indexOfDa\u2026componentName.packageName"

    iget-object v9, v7, Lef/q;->i:Landroid/view/View;

    iget-object v10, v7, Lef/q;->m:Lef/y;

    if-ne v4, v6, :cond_21

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget v4, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/k1;->notifyItemRemoved(I)V

    iput v5, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    iget-object v1, v10, Lef/y;->h:Lcom/honeyspace/ui/common/widget/WidgetListData;

    if-nez v1, :cond_1f

    const/4 v4, 0x0

    goto :goto_10

    :cond_1f
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Lcom/honeyspace/ui/common/widget/WidgetListData;->setType(I)V

    :goto_10
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eq v6, v1, :cond_20

    invoke-virtual {v9, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_20
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v4}, Lgf/p;->d(Ljava/lang/String;Z)V

    goto :goto_11

    :cond_21
    iget-object v4, v7, Lef/q;->n:Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v0, v4, v1}, Lgf/p;->c(Lcom/honeyspace/ui/common/widget/WidgetListData;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    iget v4, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v10, v4}, Lef/y;->c(Lcom/honeyspace/ui/common/widget/WidgetListData;)V

    iget-object v4, v0, Lgf/p;->h:Lef/e0;

    iget-object v4, v4, Lef/e0;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListRecyclerView;

    invoke-virtual {v7}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v5

    const-string v6, "it.root"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v1, v1, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->H:I

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x3f400000    # 0.75f

    mul-float/2addr v6, v7

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v5

    int-to-float v5, v5

    cmpg-float v5, v6, v5

    if-gez v5, :cond_22

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v5

    const-string v6, "null cannot be cast to non-null type androidx.recyclerview.widget.LinearLayoutManager"

    invoke-static {v5, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    const/4 v6, 0x2

    div-int/2addr v4, v6

    invoke-virtual {v5, v1, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;->k1(II)V

    :cond_22
    const/16 v1, 0x8

    invoke-virtual {v9, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lgf/p;->d(Ljava/lang/String;Z)V

    :goto_11
    iget-object v0, v10, Lef/y;->e:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->toggle()V

    :cond_23
    return-void

    :pswitch_7
    move-object v2, v0

    check-cast v2, Lee/b;

    check-cast v7, Lse/w;

    invoke-static {v2, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v2, Lee/b;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    iget-object v3, v7, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const/4 v4, 0x1

    if-ne v1, v4, :cond_24

    iget-object v1, v7, Lse/w;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    iget-object v4, v7, Lse/w;->o:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iget-boolean v5, v2, Lee/b;->d:Z

    invoke-static {v0, v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isRunningFreeForm(Ljava/util/List;Z)Z

    move-result v0

    new-instance v5, Lse/f;

    const/4 v6, 0x4

    invoke-direct {v5, v6, v3}, Lse/f;-><init>(ILcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    const/4 v6, 0x0

    move-object v3, v4

    move v4, v0

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;->b(Lee/b;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ZLse/f;Z)V

    goto :goto_12

    :cond_24
    invoke-virtual {v3}, Landroid/view/View;->performClick()Z

    :goto_12
    return-void

    :pswitch_8
    check-cast v0, Lee/b;

    check-cast v7, Lse/j;

    invoke-static {v0, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lee/b;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_25

    invoke-virtual {v7}, Landroidx/recyclerview/widget/t2;->getBindingAdapterPosition()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v3, Lse/g;

    invoke-direct {v3, v7, v0, v2}, Lse/g;-><init>(Lse/j;Lee/b;I)V

    iget-object v0, v7, Lse/j;->q:Lum/e;

    invoke-interface {v0, v1, v3}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_13

    :cond_25
    iget-object v0, v7, Lse/j;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    :goto_13
    return-void

    :pswitch_9
    check-cast v0, Lpe/f;

    check-cast v7, Lpe/g;

    sget v1, Lpe/f;->j:I

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$taskMenuItem"

    invoke-static {v7, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    invoke-virtual {v7}, Lpe/g;->g()V

    return-void

    :pswitch_a
    check-cast v0, Landroid/view/View;

    check-cast v7, Lhc/v2;

    const-string v1, "$itemView"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lyc/g;

    iget-object v1, v1, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    iget-object v3, v7, Lhc/v2;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    if-eqz v1, :cond_26

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lyc/g;

    iget v2, v4, Lyc/g;->o:I

    invoke-virtual {v3, v2, v0, v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->e(ILandroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_26

    sget-object v1, Lcom/honeyspace/common/data/PanelState;->CLOSE:Lcom/honeyspace/common/data/PanelState;

    iget-object v2, v3, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->q:Lcc/c;

    invoke-virtual {v2, v0, v1}, Lcc/c;->b(Landroid/view/View;Lcom/honeyspace/common/data/PanelState;)Lkotlinx/coroutines/Job;

    :cond_26
    sget-object v0, Lcom/honeyspace/common/data/PanelState;->CLOSE:Lcom/honeyspace/common/data/PanelState;

    invoke-virtual {v3, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->f(Lcom/honeyspace/common/data/PanelState;)V

    return-void

    :pswitch_b
    check-cast v0, Leb/r2;

    check-cast v7, Lcb/n;

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$iconItem"

    invoke-static {v7, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v7}, Leb/r2;->e(Landroid/view/View;Lcb/n;)V

    return-void

    :pswitch_c
    check-cast v0, Leb/o0;

    check-cast v7, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v2

    instance-of v3, v2, Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v3, :cond_27

    check-cast v2, Lcom/honeyspace/sdk/HoneyScreen;

    goto :goto_14

    :cond_27
    const/4 v2, 0x0

    :goto_14
    if-eqz v2, :cond_28

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyScreen;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v2

    goto :goto_15

    :cond_28
    const/4 v2, 0x0

    :goto_15
    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2a

    sget-object v3, Lcom/honeyspace/sdk/AppScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Drag;

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    goto :goto_16

    :cond_29
    const/4 v2, 0x0

    goto :goto_17

    :cond_2a
    :goto_16
    const/4 v2, 0x1

    :goto_17
    invoke-virtual {v0}, Leb/o0;->n()Lhb/i0;

    move-result-object v3

    invoke-virtual {v3}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "folder icon clicked "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Leb/o0;->n()Lhb/i0;

    move-result-object v3

    iget v3, v3, Lhb/i0;->P:I

    if-eqz v3, :cond_2b

    invoke-virtual {v0}, Leb/o0;->n()Lhb/i0;

    move-result-object v3

    iget v3, v3, Lhb/i0;->P:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2c

    :cond_2b
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/HoneyScreenManager;->isAppTransitioning()Z

    move-result v3

    if-eqz v3, :cond_2c

    const/4 v8, 0x1

    goto :goto_18

    :cond_2c
    const/4 v8, 0x0

    :goto_18
    if-eqz v8, :cond_2d

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/HoneyScreenManager;->clearAppTransition()V

    invoke-static {v1, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    iget-object v5, v0, Leb/o0;->j:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v6, 0x0

    new-instance v7, Leb/s;

    const/4 v3, 0x0

    invoke-direct {v7, v0, v1, v2, v3}, Leb/s;-><init>(Leb/o0;Landroid/view/View;ZLkotlin/coroutines/Continuation;)V

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_19

    :cond_2d
    invoke-static {v1, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Leb/o0;->e(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_2e

    const/4 v1, 0x7

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-static {v0, v5, v3, v2, v1}, Leb/o0;->x(Leb/o0;ILcom/honeyspace/sdk/HoneyState;ZI)V

    :cond_2e
    :goto_19
    return-void

    :pswitch_d
    const/4 v5, 0x0

    check-cast v0, Lva/a;

    check-cast v7, Lxa/l;

    invoke-static {v7, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lva/a;->m:Landroidx/appcompat/widget/SearchView;

    const/4 v6, 0x1

    invoke-virtual {v1, v4, v6}, Landroidx/appcompat/widget/SearchView;->u(Ljava/lang/String;Z)V

    iput-boolean v5, v7, Lxa/l;->t:Z

    iget-object v1, v0, Lva/a;->n:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v0, Lva/a;->o:Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v0, Lva/a;->m:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {v0, v6}, Landroidx/appcompat/widget/SearchView;->setIconified(Z)V

    return-void

    :pswitch_e
    const/4 v6, 0x1

    check-cast v0, Lba/e;

    check-cast v7, Landroid/view/View;

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Lba/e;->d(Z)Z

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v2, v0, Lba/e;->e:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_2f

    const-string v2, "pref_data_confirm"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "key_data_confirm_not_show_again"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_1a

    :cond_2f
    const/4 v3, 0x0

    :goto_1a
    invoke-virtual {v0, v3}, Lba/e;->c(Z)V

    iget-object v0, v0, Lba/e;->g:Lr9/h;

    if-eqz v0, :cond_36

    iget-object v0, v0, Lr9/h;->e:Lr9/n;

    invoke-virtual {v0}, Lr9/n;->k()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-virtual {v0}, Lr9/n;->g()Le9/d;

    move-result-object v1

    iget-object v1, v1, Le9/d;->c:Ljava/lang/Runnable;

    if-eqz v1, :cond_30

    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_30
    invoke-virtual {v0}, Lr9/n;->g()Le9/d;

    move-result-object v1

    iget-object v1, v1, Le9/d;->a:Ljava/lang/Runnable;

    if-eqz v1, :cond_31

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    :cond_31
    invoke-virtual {v0}, Lr9/n;->g()Le9/d;

    move-result-object v0

    const/4 v1, 0x0

    iput-object v1, v0, Le9/d;->a:Ljava/lang/Runnable;

    goto :goto_1c

    :cond_32
    const/4 v1, 0x0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_34

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_34

    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_33

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setRootView(Landroid/view/View;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0}, Lr9/n;->p()V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v1

    iget-object v2, v0, Lr9/n;->q:Lr9/q;

    invoke-virtual {v2, v1}, Lr9/q;->b(Z)V

    invoke-virtual {v0}, Lr9/n;->onShown()V

    :cond_33
    sget-object v7, Lmm/n;->a:Lmm/n;

    goto :goto_1b

    :cond_34
    const/4 v7, 0x0

    :goto_1b
    if-nez v7, :cond_35

    const-string v1, "onPrivacyPassed spaceRootView is null"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_35
    :goto_1c
    return-void

    :cond_36
    const-string v0, "privacyCallback"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :pswitch_f
    check-cast v0, Ly9/b;

    check-cast v7, Laa/g;

    const-string v2, "$sipController"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ly9/b;->a(Z)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "it.context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lf9/o;->a()Z

    move-result v1

    const-string v2, "free_form"

    const-string v3, "android.speech.extra.LANGUAGE_MODEL"

    const-wide/32 v4, 0x10000

    if-nez v1, :cond_38

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    new-instance v6, Landroid/content/Intent;

    invoke-direct {v6, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {v4, v5}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    move-result-object v8

    invoke-virtual {v1, v6, v8}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    if-nez v1, :cond_37

    goto :goto_1d

    :cond_37
    const/4 v1, 0x0

    goto :goto_1e

    :cond_38
    :goto_1d
    const/4 v1, 0x1

    :goto_1e
    if-eqz v1, :cond_3a

    new-instance v1, Landroid/content/Intent;

    iget-object v2, v7, Laa/g;->e:Ljava/lang/String;

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v7, Laa/g;->h:Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-static {v4, v5}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Landroid/content/pm/ResolveInfo;

    move-result-object v2

    if-nez v2, :cond_39

    goto :goto_1f

    :cond_39
    new-instance v2, Lmm/f;

    new-instance v3, Laa/f;

    const/4 v4, 0x1

    invoke-direct {v3, v7, v0, v4}, Laa/f;-><init>(Laa/g;Landroid/content/Context;I)V

    invoke-direct {v2, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_20

    :cond_3a
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-static {v4, v5}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Landroid/content/pm/ResolveInfo;

    move-result-object v2

    if-nez v2, :cond_3b

    :goto_1f
    const/4 v2, 0x0

    goto :goto_20

    :cond_3b
    new-instance v2, Lmm/f;

    new-instance v3, Laa/f;

    const/4 v4, 0x0

    invoke-direct {v3, v7, v0, v4}, Laa/f;-><init>(Laa/g;Landroid/content/Context;I)V

    invoke-direct {v2, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_20
    const-string v1, "Request voice recognition "

    if-nez v2, :cond_3c

    goto :goto_21

    :cond_3c
    :try_start_1
    iget-object v3, v2, Lmm/f;->e:Ljava/lang/Object;

    invoke-static {v0}, Laa/g;->c(Landroid/content/Context;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v7, Laa/g;->p:Lr9/h;

    if-eqz v0, :cond_3d

    iget-object v0, v0, Lr9/h;->e:Lr9/n;

    iget-object v0, v0, Lr9/n;->D:Laa/a;

    if-eqz v0, :cond_3d

    check-cast v3, Landroid/content/Intent;

    iget-object v1, v2, Lmm/f;->h:Ljava/lang/Object;

    check-cast v1, Lum/c;

    check-cast v0, Landroidx/fragment/app/n0;

    invoke-virtual {v0, v3, v1}, Landroidx/fragment/app/n0;->c(Landroid/content/Intent;Lum/c;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_21

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_21

    :catch_2
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3d
    :goto_21
    return-void

    :pswitch_10
    check-cast v0, Lu9/a;

    check-cast v7, Lu9/c;

    sget v2, Lu9/a;->l:I

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "action to go "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v7, Lu9/c;->g:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v7, Lu9/c;->y:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v2, 0x1

    xor-int/2addr v0, v2

    if-eqz v0, :cond_3e

    iget-object v0, v7, Lu9/c;->y:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lu9/s;

    iget-object v0, v0, Lu9/s;->c:Lum/c;

    if-eqz v0, :cond_3e

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3e
    return-void

    :pswitch_11
    check-cast v0, Lu9/a;

    check-cast v7, Lu9/c;

    sget v2, Lu9/a;->l:I

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v7, Lu9/c;->d:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v7, Lu9/c;->v:Lum/e;

    if-eqz v0, :cond_3f

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1, v7}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3f
    return-void

    :pswitch_12
    check-cast v0, Lu9/a;

    check-cast v7, Lu9/c;

    sget v2, Lu9/a;->l:I

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v7, Lu9/c;->d:Ljava/lang/String;

    if-eqz v2, :cond_40

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_22

    :cond_40
    const/4 v2, 0x0

    :goto_22
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v7, Lu9/c;->v:Lum/e;

    if-eqz v0, :cond_41

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1, v7}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_41
    return-void

    :pswitch_13
    check-cast v0, Lx6/o;

    check-cast v7, Landroid/view/View$OnClickListener;

    sget-object v2, Lx6/o;->v:[I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v7, v1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lx6/m;->a(I)V

    return-void

    :pswitch_14
    check-cast v0, Landroidx/picker/loader/select/SelectableItem;

    check-cast v7, Landroidx/picker/features/composable/widget/ComposableSwitchViewHolder;

    invoke-static {v0, v7, v1}, Landroidx/picker/features/composable/widget/ComposableSwitchViewHolder;->b(Landroidx/picker/loader/select/SelectableItem;Landroidx/picker/features/composable/widget/ComposableSwitchViewHolder;Landroid/view/View;)V

    return-void

    :pswitch_15
    check-cast v0, Landroidx/picker/features/composable/widget/ComposableExpanderViewHolder;

    check-cast v7, Lt1/c;

    invoke-static {v0, v7, v1}, Landroidx/picker/features/composable/widget/ComposableExpanderViewHolder;->b(Landroidx/picker/features/composable/widget/ComposableExpanderViewHolder;Lt1/c;Landroid/view/View;)V

    return-void

    :pswitch_16
    check-cast v7, Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;

    check-cast v0, Landroidx/picker/loader/select/SelectableItem;

    invoke-static {v7, v0, v1}, Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;->c(Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;Landroidx/picker/loader/select/SelectableItem;Landroid/view/View;)V

    return-void

    :pswitch_17
    check-cast v0, Lum/c;

    check-cast v7, Lp2/h;

    invoke-static {v0, v7, v1}, Landroidx/picker/features/composable/widget/ComposableActionViewHolder;->c(Lum/c;Lp2/h;Landroid/view/View;)V

    return-void

    :pswitch_18
    check-cast v0, Landroidx/picker/loader/select/SelectableItem;

    check-cast v7, Landroidx/picker/features/composable/left/ComposableRadioButtonViewHolder;

    invoke-static {v0, v7, v1}, Landroidx/picker/features/composable/left/ComposableRadioButtonViewHolder;->c(Landroidx/picker/loader/select/SelectableItem;Landroidx/picker/features/composable/left/ComposableRadioButtonViewHolder;Landroid/view/View;)V

    return-void

    :pswitch_19
    check-cast v0, Landroidx/picker/loader/select/SelectableItem;

    check-cast v7, Landroidx/picker/features/composable/left/ComposableCheckBoxViewHolder;

    invoke-static {v0, v7, v1}, Landroidx/picker/features/composable/left/ComposableCheckBoxViewHolder;->b(Landroidx/picker/loader/select/SelectableItem;Landroidx/picker/features/composable/left/ComposableCheckBoxViewHolder;Landroid/view/View;)V

    return-void

    :pswitch_1a
    check-cast v0, Landroidx/picker/loader/select/SelectableItem;

    check-cast v7, Lv1/e;

    const-string v1, "$selectableItem"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v7, Lv1/e;->o:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/picker/features/observable/ObservableProperty;->setValue(Ljava/lang/Object;)V

    return-void

    :goto_23
    check-cast v0, Landroid/widget/ImageView;

    check-cast v7, Lqk/c;

    sget-object v4, Lqk/c;->u:[Lbn/o;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v1, :cond_42

    sget-object v3, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->hideKeyboard(Landroid/content/Context;Landroid/view/View;)V

    :cond_42
    iget-object v0, v7, Lqk/c;->s:Landroidx/activity/result/d;

    if-eqz v0, :cond_43

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroidx/activity/result/d;->a(Ljava/lang/Object;)V

    return-void

    :cond_43
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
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
