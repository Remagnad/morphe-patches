.class public final Leb/x;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/f;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, Leb/x;->e:I

    iput-object p1, p0, Leb/x;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p2, p0, Leb/x;->i:Ljava/lang/Object;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    sget-object v1, Lmm/n;->a:Lmm/n;

    const/4 v2, 0x2

    iget v3, v0, Leb/x;->e:I

    const-string v4, "context"

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    iget-object v8, v0, Leb/x;->i:Ljava/lang/Object;

    iget-object v0, v0, Leb/x;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    move-object/from16 v2, p1

    check-cast v2, Landroid/view/View;

    move-object/from16 v3, p2

    check-cast v3, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    move-object/from16 v9, p3

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    const-string v9, "v"

    invoke-static {v2, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Loj/g;

    const-string v2, "onClick"

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v3, :cond_3

    check-cast v8, Landroid/content/Context;

    iget-object v2, v0, Loj/g;->e:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v9, "FavoriteCount"

    invoke-static {v2, v9}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v5

    :goto_0
    const/16 v9, 0x16

    if-lt v2, v9, :cond_1

    move v2, v6

    goto :goto_1

    :cond_1
    move v2, v5

    :goto_1
    if-eqz v2, :cond_2

    invoke-static {v8, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/view/ContextThemeWrapper;

    const v2, 0x103012b

    invoke-direct {v0, v8, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    const v4, 0x7f13015a

    invoke-virtual {v2, v4, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Loj/g;->a()Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

    move-result-object v0

    invoke-virtual {v3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "item"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "onItemClick()"

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    new-instance v11, Lpj/d;

    invoke-direct {v11, v0, v2, v7}, Lpj/d;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;Lcom/honeyspace/sdk/source/entity/IconItem;Lkotlin/coroutines/Continuation;)V

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_3
    :goto_2
    return-object v1

    :pswitch_1
    move-object/from16 v3, p1

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    move-object/from16 v4, p2

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    move-object/from16 v9, p3

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    check-cast v0, Leb/o0;

    iget-object v10, v0, Leb/o0;->n:Lbb/g;

    if-eqz v10, :cond_b

    check-cast v8, Lhb/i0;

    iget-object v11, v10, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object v11

    if-eqz v11, :cond_b

    iget-object v11, v10, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-nez v11, :cond_4

    goto/16 :goto_4

    :cond_4
    iget v12, v8, Lhb/i0;->r:I

    invoke-virtual {v11, v12}, Lcom/honeyspace/sdk/source/entity/FolderItem;->setOptions(I)V

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getColor()Landroidx/lifecycle/MutableLiveData;

    move-result-object v12

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getUseCustomColor()Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    goto :goto_3

    :cond_5
    invoke-virtual {v8}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v13

    invoke-virtual {v13, v3}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColorIndex(I)I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    :goto_3
    invoke-virtual {v12, v13}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getColor()Landroidx/lifecycle/MutableLiveData;

    move-result-object v12

    invoke-virtual {v12}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getOptions()I

    move-result v11

    invoke-virtual {v8}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "setColorUpdater "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v4, :cond_6

    iget-object v3, v10, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-static {v0, v3, v9, v2}, Leb/o0;->D(Leb/o0;Lcom/honeyspace/sdk/source/entity/FolderItem;ZI)V

    :cond_6
    invoke-virtual {v0}, Leb/o0;->p()Leb/w2;

    move-result-object v2

    invoke-virtual {v2}, Leb/w2;->i()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual {v0}, Leb/o0;->p()Leb/w2;

    move-result-object v2

    iget-object v3, v10, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v3, :cond_7

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    if-eqz v3, :cond_7

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Landroid/graphics/drawable/Drawable;

    :cond_7
    iget-object v2, v2, Leb/w2;->h:Leb/u1;

    if-eqz v2, :cond_8

    invoke-interface {v2, v7}, Leb/s1;->b(Landroid/graphics/drawable/Drawable;)V

    :cond_8
    invoke-virtual {v0}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    invoke-virtual {v2}, Lhb/i0;->q0()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual {v0, v10}, Leb/o0;->o(Lbb/g;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v2

    invoke-virtual {v0}, Leb/o0;->n()Lhb/i0;

    move-result-object v3

    iget-object v3, v3, Lhb/i0;->I:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v3, :cond_9

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextColor()I

    move-result v4

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextColor()I

    move-result v3

    if-ne v4, v3, :cond_9

    move v5, v6

    :cond_9
    xor-int/lit8 v3, v5, 0x1

    if-eqz v3, :cond_a

    invoke-virtual {v0}, Leb/o0;->n()Lhb/i0;

    move-result-object v4

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getTextColor()I

    move-result v2

    invoke-virtual {v4, v2}, Lhb/i0;->b1(I)V

    :cond_a
    invoke-virtual {v0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    iget-object v0, v0, Leb/w2;->h:Leb/u1;

    if-eqz v0, :cond_b

    invoke-interface {v0, v3}, Leb/s1;->f(Z)V

    :cond_b
    :goto_4
    return-object v1

    :goto_5
    move-object/from16 v3, p1

    check-cast v3, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    move-object/from16 v9, p2

    check-cast v9, Ljava/lang/String;

    move-object/from16 v10, p3

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    const-string v11, "type"

    invoke-static {v9, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v3, :cond_11

    check-cast v0, Lqk/n;

    check-cast v8, Landroid/content/Context;

    invoke-virtual {v0}, Lqk/n;->b()Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    instance-of v11, v4, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v11, :cond_11

    check-cast v4, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v11

    iget-object v12, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->h:Llk/a;

    check-cast v12, Llk/t;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v13, "component"

    invoke-static {v11, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v14, v12, Llk/t;->n:Lkotlinx/coroutines/CoroutineScope;

    iget-object v15, v12, Llk/t;->o:Lkotlinx/coroutines/CoroutineDispatcher;

    const/16 v16, 0x0

    new-instance v13, Llk/s;

    invoke-direct {v13, v11, v12, v7}, Llk/s;-><init>(Lcom/honeyspace/sdk/source/entity/ComponentKey;Llk/t;Lkotlin/coroutines/Continuation;)V

    const/16 v18, 0x2

    const/16 v19, 0x0

    move-object/from16 v17, v13

    invoke-static/range {v14 .. v19}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v3}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getTaskId()I

    move-result v7

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v11

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "onItemClick taskId="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ", cn="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v11, -0x1

    iget-object v12, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->i:Lgi/a;

    if-le v7, v11, :cond_e

    invoke-virtual {v3}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->getTaskId()I

    move-result v0

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "startActivityByTaskId() taskId="

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v3

    const-string v7, "makeBasic()"

    invoke-static {v3, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {v7}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    invoke-virtual {v7, v3}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setLaunchInFocusedStageRoot(Ljava/lang/Object;)V

    iget-object v7, v12, Lgi/a;->i:Lmi/e;

    iget-object v8, v7, Lmi/e;->b:Lmi/c;

    if-nez v8, :cond_c

    new-instance v8, Lmi/c;

    invoke-direct {v8}, Lmi/c;-><init>()V

    iput-object v8, v7, Lmi/e;->b:Lmi/c;

    :cond_c
    iget-object v7, v7, Lmi/e;->b:Lmi/c;

    invoke-static {v7}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v3}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v3

    if-eqz v3, :cond_d

    const-string v8, "android.pendingIntent.backgroundActivityAllowed"

    invoke-virtual {v3, v8, v6}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_d
    new-array v8, v2, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v8, v5

    const-class v11, Landroid/os/Bundle;

    aput-object v11, v8, v6

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v5

    aput-object v3, v2, v6

    iget-object v0, v7, Lmi/c;->h:Ljava/lang/Object;

    const-string v3, "startActivityFromRecents"

    invoke-virtual {v7, v0, v3, v8, v2}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_f

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    goto :goto_6

    :cond_e
    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v3

    iget v0, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->I:I

    invoke-virtual {v12, v8, v2, v3, v0}, Lgi/a;->e(Landroid/content/Context;Landroid/content/ComponentName;II)V

    :cond_f
    :goto_6
    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "item.component.componentName.packageName"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v3, "application"

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "category"

    invoke-virtual {v2, v0, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-lez v10, :cond_10

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "position"

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    sget-object v11, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    const-string v12, "EG_206"

    const-string v13, "EG_2090"

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v18, 0xc

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v11 .. v19}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V

    :cond_11
    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
