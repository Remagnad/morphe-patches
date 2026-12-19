.class public final Lhl/e;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;

.field public final synthetic i:Lcom/honeyspace/sdk/HoneySpaceManager;

.field public final synthetic j:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;Lcom/honeyspace/sdk/HoneySpaceManager;Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhl/e;->h:Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;

    iput-object p2, p0, Lhl/e;->i:Lcom/honeyspace/sdk/HoneySpaceManager;

    iput-object p3, p0, Lhl/e;->j:Landroid/os/Bundle;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lhl/e;

    iget-object v0, p0, Lhl/e;->i:Lcom/honeyspace/sdk/HoneySpaceManager;

    iget-object v1, p0, Lhl/e;->j:Landroid/os/Bundle;

    iget-object p0, p0, Lhl/e;->h:Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;

    invoke-direct {p1, p0, v0, v1, p2}, Lhl/e;-><init>(Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;Lcom/honeyspace/sdk/HoneySpaceManager;Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhl/e;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhl/e;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhl/e;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lhl/e;->e:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-eq v2, v3, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v4, v2

    const/16 v5, -0x68

    sget-object v6, Lcom/honeyspace/sdk/HoneyType;->APPS_PICKER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v6

    const/16 v7, -0x68

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x7ff8

    const/16 v21, 0x0

    invoke-direct/range {v4 .. v21}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v4, v0, Lhl/e;->i:Lcom/honeyspace/sdk/HoneySpaceManager;

    iget-object v5, v0, Lhl/e;->h:Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;

    invoke-interface {v4, v5, v2}, Lcom/honeyspace/sdk/HoneySpaceManager;->createAloneHoney(Landroid/content/Context;Lcom/honeyspace/sdk/database/entity/ItemGroupData;)Lcom/honeyspace/sdk/Honey;

    move-result-object v2

    iput-object v2, v5, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->k:Lcom/honeyspace/sdk/Honey;

    iget-object v4, v0, Lhl/e;->j:Landroid/os/Bundle;

    const/4 v6, 0x0

    if-eqz v4, :cond_4

    instance-of v4, v2, Lxa/l;

    if-eqz v4, :cond_2

    check-cast v2, Lxa/l;

    goto :goto_0

    :cond_2
    move-object v2, v6

    :goto_0
    if-eqz v2, :cond_3

    iget-object v4, v2, Lxa/l;->o:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v7

    iget-object v7, v7, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->r:Ljava/util/LinkedHashMap;

    invoke-interface {v4, v7}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    xor-int/2addr v4, v3

    if-eqz v4, :cond_3

    invoke-virtual {v2}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->r:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->clear()V

    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v4

    iget-boolean v4, v4, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->s:Z

    iput-boolean v4, v2, Lxa/l;->t:Z

    invoke-virtual {v2}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->t:Ljava/lang/String;

    iput-object v4, v2, Lxa/l;->u:Ljava/lang/String;

    :cond_4
    iget-object v2, v5, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->k:Lcom/honeyspace/sdk/Honey;

    if-eqz v2, :cond_8

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "honey : "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f07006c

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    invoke-virtual {v5}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v8

    iget v8, v8, Landroid/content/res/Configuration;->orientation:I

    const/4 v9, 0x2

    const-string v10, "window"

    const/4 v11, 0x0

    if-ne v8, v9, :cond_6

    sget-object v8, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/SystemUIControlUtils;

    invoke-virtual {v5}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v9

    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->hideStatusBar(Landroid/view/Window;)V

    sget-object v8, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-virtual {v5}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f07006d

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    invoke-virtual {v4, v7, v11, v11, v11}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_1

    :cond_5
    invoke-virtual {v4, v7, v11, v7, v11}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_1

    :cond_6
    sget-object v7, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/SystemUIControlUtils;

    invoke-virtual {v5}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v8

    invoke-static {v8, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->showStatusBar(Landroid/view/Window;)V

    if-eqz v4, :cond_7

    invoke-virtual {v4, v11, v11, v11, v11}, Landroid/view/View;->setPadding(IIII)V

    :cond_7
    :goto_1
    invoke-virtual {v5}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v7

    const-string v8, "window.decorView"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v4, v2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    const-string v4, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v2, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/view/ViewGroup;

    new-instance v4, Lx4/e;

    invoke-direct {v4, v5, v3}, Lx4/e;-><init>(Landroidx/activity/i;I)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    :cond_8
    iget-object v2, v5, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->componentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    const-string v4, "componentManager"

    if-eqz v2, :cond_b

    invoke-interface {v2}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->getVersionState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    iget-object v7, v5, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->componentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    if-eqz v7, :cond_a

    invoke-interface {v7}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->getVersionState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    new-instance v6, Lk2/d;

    const/16 v7, 0xb

    invoke-direct {v6, v7, v2, v5}, Lk2/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput v3, v0, Lhl/e;->e:I

    invoke-interface {v4, v6, v0}, Lkotlinx/coroutines/flow/SharedFlow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_9

    return-object v1

    :cond_9
    :goto_2
    new-instance v0, Landroidx/fragment/app/y;

    invoke-direct {v0}, Landroidx/fragment/app/y;-><init>()V

    throw v0

    :cond_a
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_b
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6
.end method
