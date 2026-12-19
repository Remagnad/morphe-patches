.class public final synthetic Landroidx/picker/widget/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p3, p0, Landroidx/picker/widget/o;->e:I

    iput-object p1, p0, Landroidx/picker/widget/o;->h:Ljava/lang/Object;

    iput-object p2, p0, Landroidx/picker/widget/o;->i:Ljava/lang/Object;

    iput-object p4, p0, Landroidx/picker/widget/o;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 40

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Landroidx/picker/widget/o;->e:I

    const/4 v3, 0x1

    const-string v4, "this$0"

    const/4 v5, 0x0

    iget-object v6, v0, Landroidx/picker/widget/o;->j:Ljava/lang/Object;

    iget-object v7, v0, Landroidx/picker/widget/o;->i:Ljava/lang/Object;

    iget-object v0, v0, Landroidx/picker/widget/o;->h:Ljava/lang/Object;

    const/4 v8, 0x0

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_6

    :pswitch_0
    check-cast v0, Lka/q;

    check-cast v7, Lha/e;

    check-cast v6, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$appListItem"

    invoke-static {v7, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$iconItem"

    invoke-static {v6, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lka/q;->s:Lla/a;

    if-eqz v2, :cond_1

    const-string v3, "icon"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v1, v7}, Lla/a;->a(Landroid/view/View;Lha/e;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-static {v1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lka/j;

    invoke-direct {v12, v0, v6, v8}, Lka/j;-><init>(Lka/q;Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v1, v0, Lka/q;->m:Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v2, v0, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-object v0, v0, Lka/q;->l:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v2, v0, v1}, Lcom/honeyspace/ui/common/dex/DexSupportKt;->toggleAppsForDex(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;)V

    :goto_0
    return-void

    :cond_1
    const-string v0, "appListClickAction"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :pswitch_1
    check-cast v0, Lx6/o;

    check-cast v7, Landroid/content/Context;

    check-cast v6, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-static {v0, v7, v6, v1}, Lcom/honeyspace/ui/common/util/EditLockPopup;->a(Lx6/o;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;)V

    return-void

    :pswitch_2
    check-cast v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    check-cast v7, Ly9/b;

    check-cast v6, Laa/g;

    const-string v1, "$inputViewModel"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$sipController"

    invoke-static {v7, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->a()Z

    const-wide/16 v0, 0x64

    invoke-virtual {v7, v0, v1}, Ly9/b;->c(J)V

    invoke-virtual {v6}, Laa/g;->b()V

    return-void

    :pswitch_3
    check-cast v0, Lu9/h;

    check-cast v7, Lu9/c;

    check-cast v6, Lum/e;

    sget v2, Lu9/h;->i:I

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$cardItem"

    invoke-static {v7, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$clickAction"

    invoke-static {v6, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "click to go "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v7, Lu9/c;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v7, Lu9/c;->c:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v0, "v"

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v6, v1, v7}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_4
    check-cast v0, Landroidx/picker/widget/u;

    check-cast v7, Lp2/h;

    check-cast v6, Lv1/m;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v7, Lp2/c;

    invoke-virtual {v7}, Lp2/c;->f()Ln2/c;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/picker/widget/u;->e(Ln2/c;)Ln2/b;

    move-result-object v1

    if-nez v1, :cond_2

    goto/16 :goto_5

    :cond_2
    iget-object v2, v0, Landroidx/picker/widget/u;->m:Landroidx/picker/widget/a;

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ln2/b;->f()Ln2/c;

    move-result-object v0

    check-cast v2, Landroidx/picker/widget/g;

    iget-object v1, v2, Landroidx/picker/widget/g;->h:Ljava/lang/Object;

    check-cast v1, Landroidx/picker/widget/SeslAppPickerSelectLayout;

    iget-object v2, v2, Landroidx/picker/widget/g;->i:Ljava/lang/Object;

    check-cast v2, Landroid/content/Context;

    iget-object v4, v1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    invoke-virtual {v4}, Landroidx/picker/widget/m;->b()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ln2/d;

    invoke-interface {v6}, Ln2/b;->f()Ln2/c;

    move-result-object v7

    invoke-virtual {v7, v0}, Ln2/c;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    iget-object v4, v1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    iget-object v4, v4, Landroidx/picker/widget/u;->j:Ly1/a;

    invoke-virtual {v4, v0}, Ly1/a;->b(Ln2/c;)Lp2/h;

    move-result-object v0

    instance-of v4, v0, Ln2/f;

    if-nez v4, :cond_4

    goto :goto_1

    :cond_4
    check-cast v0, Ln2/f;

    invoke-interface {v0}, Ln2/f;->n()Landroidx/picker/loader/select/SelectableItem;

    move-result-object v0

    if-eqz v0, :cond_5

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v4}, Landroidx/picker/features/observable/ObservableProperty;->setValue(Ljava/lang/Object;)V

    :cond_5
    :goto_1
    const-string v0, "accessibility"

    invoke-virtual {v2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f1302b2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-interface {v6}, Ln2/d;->getLabel()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    invoke-virtual {v1, v0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    goto :goto_5

    :cond_6
    instance-of v1, v6, Lv1/b;

    if-eqz v1, :cond_b

    check-cast v6, Lv1/b;

    iget-object v1, v6, Lv1/b;->j:Ljava/util/ArrayList;

    const-class v2, Landroidx/picker/features/composable/ActionableComposableViewHolder;

    invoke-static {v1, v2}, Lnm/m;->F0(Ljava/util/List;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroidx/picker/features/composable/ActionableComposableViewHolder;

    invoke-virtual {v4}, Landroidx/picker/features/composable/ActionableComposableViewHolder;->getDoAction()Lx0/h;

    move-result-object v4

    if-eqz v4, :cond_8

    invoke-interface {v4}, Lx0/h;->get()Ljava/lang/Object;

    move-result-object v4

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v4, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    goto :goto_2

    :cond_8
    move v4, v5

    :goto_2
    if-eqz v4, :cond_7

    goto :goto_3

    :cond_9
    move-object v2, v8

    :goto_3
    check-cast v2, Landroidx/picker/features/composable/ActionableComposableViewHolder;

    if-eqz v2, :cond_a

    goto :goto_4

    :cond_a
    move v3, v5

    :goto_4
    if-eqz v3, :cond_b

    goto :goto_5

    :cond_b
    iget-object v1, v0, Landroidx/picker/widget/u;->m:Landroidx/picker/widget/a;

    if-nez v1, :cond_c

    invoke-virtual {v0, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_c
    :goto_5
    return-void

    :goto_6
    check-cast v0, Lhc/h0;

    move-object v11, v7

    check-cast v11, Landroid/view/View;

    check-cast v6, Lfc/i;

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$itemView"

    invoke-static {v11, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$item"

    invoke-static {v6, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-boolean v4, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    iget-object v7, v0, Lhc/h0;->m:Lcom/honeyspace/sdk/HoneyScreenManager;

    if-nez v4, :cond_d

    invoke-interface {v7}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v4

    sget-object v9, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-eq v4, v9, :cond_d

    const-string v1, "onAppClick() skip click item screen is not in Home"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_10

    :cond_d
    invoke-interface {v7}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result v4

    if-eqz v4, :cond_e

    const-string v1, "onAppClick() skip click item state is in transition"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_10

    :cond_e
    iget-object v4, v0, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getDragging()Z

    move-result v4

    if-eqz v4, :cond_f

    const-string v1, "onAppClick() skip click item in drag state"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_10

    :cond_f
    invoke-virtual {v2, v11}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->w(Landroid/view/View;)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->v()V

    sget-object v4, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v4

    iget-object v7, v0, Lhc/h0;->r:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    if-eqz v4, :cond_10

    const-string v1, "onAppClick() skip click item quickoption is showing"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_28

    iget-object v0, v0, Lhc/h0;->i:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->close()V

    goto/16 :goto_10

    :cond_10
    instance-of v4, v6, Lfc/d;

    iget-object v9, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q:Landroidx/lifecycle/MutableLiveData;

    const-string v10, "itemView.context"

    const-string v12, "onAppClick() skip click item while multi select mode"

    iget-object v15, v0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v4, :cond_14

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v1, :cond_11

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v1

    if-ne v1, v3, :cond_11

    goto :goto_7

    :cond_11
    move v3, v5

    :goto_7
    if-eqz v3, :cond_12

    invoke-static {v0, v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_10

    :cond_12
    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->S()Z

    move-result v1

    if-eqz v1, :cond_13

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_TASKBAR()Z

    move-result v1

    if-eqz v1, :cond_13

    iget-boolean v1, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v1, :cond_13

    sget-object v9, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v2, 0x14

    const/16 v16, 0x0

    move-object v10, v1

    move-object v4, v15

    move v15, v2

    invoke-static/range {v9 .. v16}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->show$default(Lcom/honeyspace/common/utils/OverlayAppsHelper;Landroid/content/Context;Landroid/view/View;[IIIILjava/lang/Object;)V

    invoke-virtual {v0}, Lhc/h0;->h()Lcom/honeyspace/common/log/SALogging;

    move-result-object v17

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v18

    const-string v19, "900"

    const-string v20, "9014"

    const-wide/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x38

    const/16 v26, 0x0

    invoke-static/range {v17 .. v26}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto/16 :goto_10

    :cond_13
    move-object v4, v15

    iget-object v1, v0, Lhc/h0;->m:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v28, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    const/16 v29, 0x0

    const/16 v30, 0x1

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const-wide/16 v35, 0xc8

    const/16 v37, 0x0

    const/16 v38, 0x17a

    const/16 v39, 0x0

    move-object/from16 v27, v1

    invoke-static/range {v27 .. v39}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    invoke-static {v11}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    new-instance v15, Lhc/n;

    invoke-direct {v15, v0, v8}, Lhc/n;-><init>(Lhc/h0;Lkotlin/coroutines/Continuation;)V

    const/16 v16, 0x3

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v0}, Lhc/h0;->h()Lcom/honeyspace/common/log/SALogging;

    move-result-object v18

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v19

    const-string v20, "101"

    const-string v21, "1010"

    const-wide/16 v22, 0x0

    const-string v24, "3"

    const/16 v25, 0x0

    const/16 v26, 0x28

    const/16 v27, 0x0

    invoke-static/range {v18 .. v27}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto/16 :goto_10

    :cond_14
    move-object v4, v15

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v9, :cond_15

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v9

    if-ne v9, v3, :cond_15

    move v9, v3

    goto :goto_8

    :cond_15
    move v9, v5

    :goto_8
    if-eqz v9, :cond_16

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->toggleCheckBox()V

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v2, v1}, Lhc/h0;->s(Lcom/honeyspace/sdk/source/entity/IconItem;Z)Lmm/n;

    invoke-static {v0, v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_10

    :cond_16
    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v9

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Item Click event "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v9

    instance-of v9, v9, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v9, :cond_1f

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v9

    instance-of v12, v9, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v12, :cond_17

    move-object v12, v9

    goto :goto_9

    :cond_17
    move-object v12, v8

    :goto_9
    if-eqz v12, :cond_18

    invoke-interface {v12}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v12

    if-eqz v12, :cond_18

    invoke-virtual {v12}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/sdk/source/entity/IconState;

    if-eqz v12, :cond_18

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/IconState;->isGrayOrDimState()Z

    move-result v12

    if-ne v12, v3, :cond_18

    move v12, v3

    goto :goto_a

    :cond_18
    move v12, v5

    :goto_a
    if-eqz v12, :cond_19

    goto/16 :goto_10

    :cond_19
    const-string v12, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem"

    invoke-static {v9, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v12, v9

    check-cast v12, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v13

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_b
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_1b

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v16, v15

    check-cast v16, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    sget-object v5, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v18, v10

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v10

    invoke-virtual {v5, v8, v10}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiWindow(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v5

    xor-int/2addr v5, v3

    if-eqz v5, :cond_1a

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1a
    move-object/from16 v10, v18

    const/4 v5, 0x0

    const/4 v8, 0x0

    goto :goto_b

    :cond_1b
    new-instance v5, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v14, v8}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v5, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_c
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getLabel()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_1c
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1d

    iget-object v5, v0, Lhc/h0;->n:Lcom/honeyspace/sdk/HoneyActionController;

    invoke-interface {v5}, Lcom/honeyspace/sdk/HoneyActionController;->getStartPairActivity()Lum/f;

    move-result-object v5

    iget-boolean v8, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    const/4 v10, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static {v12, v8, v13, v10, v14}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->createStartIntentMessage$default(Lcom/honeyspace/sdk/source/entity/PairAppsItem;ZZILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    invoke-interface {v5, v8, v9, v11}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    :cond_1d
    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v8

    instance-of v8, v8, Landroid/app/Activity;

    if-eqz v8, :cond_1e

    new-instance v8, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;

    invoke-direct {v8}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;-><init>()V

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v8, v9, v5}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->setMessage(Landroid/content/Context;Ljava/util/List;)Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;

    move-result-object v5

    new-instance v8, Li1/a;

    const/16 v9, 0x13

    invoke-direct {v8, v9, v0, v6}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v8}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->setCallback(Lum/a;)Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;

    move-result-object v5

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v8

    const-string v9, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {v8, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Landroid/app/Activity;

    invoke-virtual {v8}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v8

    const-string v9, ""

    invoke-virtual {v5, v8, v9}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    goto :goto_d

    :cond_1e
    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v9

    const-string v10, "com.sec.android.app.launcher.taskbar.RemovePairAppsActivity"

    invoke-virtual {v8, v9, v10}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v8

    const-string v9, "Intent().setClassName(pa\u2026TASKBAR_REMOVE_PAIR_APPS)"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const v9, 0x10008000

    invoke-virtual {v8, v9}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v5, "remove_pair_apps_list"

    invoke-virtual {v8, v5, v9}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5, v8}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static {v11}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    new-instance v15, Lhc/w;

    const/4 v5, 0x0

    invoke-direct {v15, v0, v6, v5}, Lhc/w;-><init>(Lhc/h0;Lfc/i;Lkotlin/coroutines/Continuation;)V

    const/16 v16, 0x3

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1f
    :goto_d
    sget-object v5, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    const-string v8, "it"

    invoke-static {v1, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    iget-object v9, v0, Lhc/h0;->j:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-virtual {v5, v8, v9}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->notifyCloseOverlayApps(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->S()Z

    move-result v5

    if-eqz v5, :cond_20

    sget-object v5, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_TASKBAR()Z

    move-result v5

    if-eqz v5, :cond_20

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-nez v5, :cond_20

    iget-object v5, v0, Lhc/h0;->q:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->hide()V

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->T(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->performHapticFeedback(I)Z

    goto/16 :goto_f

    :cond_20
    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "onAppClick() id: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    const-string v8, "item"

    invoke-static {v5, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v8, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v8

    invoke-interface {v8}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_23

    instance-of v8, v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v8, :cond_22

    move-object v8, v5

    check-cast v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/AppItem;->isRunning()Z

    move-result v9

    if-eqz v9, :cond_22

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    iget-object v9, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->F:Lcc/c;

    if-le v8, v3, :cond_21

    const-string v3, "itemClick(multi window preview)"

    invoke-static {v2, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v3, Lcom/honeyspace/common/data/PanelState;->OPEN:Lcom/honeyspace/common/data/PanelState;

    invoke-virtual {v9, v1, v3}, Lcc/c;->b(Landroid/view/View;Lcom/honeyspace/common/data/PanelState;)Lkotlinx/coroutines/Job;

    goto :goto_e

    :cond_21
    iput-boolean v3, v9, Lcc/c;->g:Z

    sget-object v3, Lcom/honeyspace/common/data/PanelState;->CLOSE:Lcom/honeyspace/common/data/PanelState;

    const/4 v8, 0x0

    invoke-virtual {v9, v8, v3}, Lcc/c;->b(Landroid/view/View;Lcom/honeyspace/common/data/PanelState;)Lkotlinx/coroutines/Job;

    invoke-virtual {v2, v1, v5}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->T(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V

    goto :goto_e

    :cond_22
    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v1, v5}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->T(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V

    goto :goto_e

    :cond_23
    instance-of v3, v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v3, :cond_24

    move-object v3, v5

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v8

    iget-object v9, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->x:Lcc/f;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8}, Lcc/f;->e(I)Z

    move-result v8

    if-eqz v8, :cond_24

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v1

    invoke-static {}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->minimizeTaskById(I)Z

    goto :goto_e

    :cond_24
    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->n:Lcom/honeyspace/sdk/HoneyActionController;

    invoke-interface {v3}, Lcom/honeyspace/sdk/HoneyActionController;->getStartShellTransition()Lum/e;

    move-result-object v3

    invoke-interface {v3, v5, v1}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_e
    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    instance-of v1, v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v1, :cond_25

    invoke-static {v2}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    new-instance v11, Lhc/o;

    const/4 v1, 0x0

    invoke-direct {v11, v0, v6, v1}, Lhc/o;-><init>(Lhc/h0;Lfc/i;Lkotlin/coroutines/Continuation;)V

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_25
    :goto_f
    invoke-virtual {v7}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-virtual {v0}, Lhc/h0;->h()Lcom/honeyspace/common/log/SALogging;

    move-result-object v7

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v8

    const-string v9, "900"

    const-string v10, "D081"

    invoke-virtual {v6}, Lfc/i;->c()I

    move-result v11

    const-string v12, "HotseatLocation"

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v13

    invoke-virtual/range {v7 .. v13}, Lcom/honeyspace/common/log/SALogging;->loggingForLaunchingIconDeX(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    goto :goto_10

    :cond_26
    invoke-virtual {v0}, Lhc/h0;->h()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    const-string v7, "101"

    const-string v8, "2"

    invoke-virtual {v1, v3, v7, v8, v5}, Lcom/honeyspace/common/log/SALogging;->loggingForLaunchingIcon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    iget-boolean v1, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v1, :cond_28

    invoke-virtual {v6}, Lfc/i;->isFolderItem()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-virtual {v0}, Lhc/h0;->h()Lcom/honeyspace/common/log/SALogging;

    move-result-object v7

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v8

    const-string v9, "900"

    const-string v10, "9013"

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x38

    const/16 v16, 0x0

    invoke-static/range {v7 .. v16}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto :goto_10

    :cond_27
    invoke-virtual {v0}, Lhc/h0;->h()Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "900"

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    const-string v4, "Hotseat"

    invoke-virtual {v6}, Lfc/i;->c()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/common/log/SALogging;->loggingForLaunchingTaskbarIcon(Landroid/content/Context;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;Ljava/lang/String;Ljava/lang/String;)V

    :cond_28
    :goto_10
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
