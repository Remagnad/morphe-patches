.class public final Ltl/c;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/sec/android/app/launcher/search/dex/SearchService;

.field public final synthetic i:Lkotlin/jvm/internal/z;

.field public final synthetic j:Lcom/honeyspace/sdk/HoneySpaceManager;


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/search/dex/SearchService;Lkotlin/jvm/internal/z;Lcom/honeyspace/sdk/HoneySpaceManager;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ltl/c;->h:Lcom/sec/android/app/launcher/search/dex/SearchService;

    iput-object p2, p0, Ltl/c;->i:Lkotlin/jvm/internal/z;

    iput-object p3, p0, Ltl/c;->j:Lcom/honeyspace/sdk/HoneySpaceManager;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Ltl/c;

    iget-object v0, p0, Ltl/c;->i:Lkotlin/jvm/internal/z;

    iget-object v1, p0, Ltl/c;->j:Lcom/honeyspace/sdk/HoneySpaceManager;

    iget-object p0, p0, Ltl/c;->h:Lcom/sec/android/app/launcher/search/dex/SearchService;

    invoke-direct {p1, p0, v0, v1, p2}, Ltl/c;-><init>(Lcom/sec/android/app/launcher/search/dex/SearchService;Lkotlin/jvm/internal/z;Lcom/honeyspace/sdk/HoneySpaceManager;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltl/c;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ltl/c;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ltl/c;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 32

    move-object/from16 v7, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    iget v0, v7, Ltl/c;->e:I

    const/4 v9, 0x0

    iget-object v10, v7, Ltl/c;->i:Lkotlin/jvm/internal/z;

    const/4 v11, 0x1

    const/4 v12, 0x0

    iget-object v13, v7, Ltl/c;->h:Lcom/sec/android/app/launcher/search/dex/SearchService;

    if-eqz v0, :cond_1

    if-ne v0, v11, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string v0, "display"

    invoke-virtual {v13, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.hardware.display.DisplayManager"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const-string v1, "com.samsung.android.hardware.display.category.DESKTOP"

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplays(Ljava/lang/String;)[Landroid/view/Display;

    move-result-object v0

    const-string v1, "displays"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v1, v0

    if-nez v1, :cond_2

    move v1, v11

    goto :goto_0

    :cond_2
    move v1, v12

    :goto_0
    xor-int/2addr v1, v11

    const-string v2, "null cannot be cast to non-null type android.view.WindowManager"

    const-string v3, "window"

    if-eqz v1, :cond_4

    iget-object v1, v13, Lcom/sec/android/app/launcher/search/dex/SearchService;->o:Ly3/c;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ly3/c;->b()Z

    move-result v1

    if-ne v1, v11, :cond_3

    move v1, v11

    goto :goto_1

    :cond_3
    move v1, v12

    :goto_1
    if-eqz v1, :cond_4

    aget-object v1, v0, v12

    invoke-virtual {v13, v1}, Landroid/content/Context;->createDisplayContext(Landroid/view/Display;)Landroid/content/Context;

    move-result-object v1

    const/16 v4, 0x7f6

    invoke-virtual {v1, v4, v9}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v1

    const-string v4, "createDisplayContext(dis\u2026ull\n                    )"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v10, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    aget-object v0, v0, v12

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    iget-object v0, v10, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, v13, Lcom/sec/android/app/launcher/search/dex/SearchService;->p:Landroid/view/WindowManager;

    goto :goto_2

    :cond_4
    invoke-virtual {v13, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, v13, Lcom/sec/android/app/launcher/search/dex/SearchService;->p:Landroid/view/WindowManager;

    :goto_2
    iget-object v0, v7, Ltl/c;->j:Lcom/honeyspace/sdk/HoneySpaceManager;

    iget-object v1, v10, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->FINDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    iput v11, v7, Ltl/c;->e:I

    move-object/from16 v4, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/sdk/HoneySpaceManager$DefaultImpls;->createHoneyList$default(Lcom/honeyspace/sdk/HoneySpaceManager;Landroid/content/Context;Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_5

    return-object v8

    :cond_5
    :goto_3
    check-cast v0, Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onCreate: getHoneyList="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v13}, Lcom/samsung/android/app/SemUiSupportService;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v10, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    const v2, 0x7f140223

    invoke-virtual {v1, v2}, Landroid/content/Context;->setTheme(I)V

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    sget-object v2, Lmm/n;->a:Lmm/n;

    if-eqz v1, :cond_6

    const-string v0, "honeyList is empty"

    invoke-static {v13, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v10, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    new-instance v1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v14, v1

    const/16 v15, -0x65

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->FINDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v16

    const/16 v17, -0x65

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x7ff8

    const/16 v31, 0x0

    invoke-direct/range {v14 .. v31}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v3, v7, Ltl/c;->j:Lcom/honeyspace/sdk/HoneySpaceManager;

    invoke-interface {v3, v0, v1}, Lcom/honeyspace/sdk/HoneySpaceManager;->createAloneHoney(Landroid/content/Context;Lcom/honeyspace/sdk/database/entity/ItemGroupData;)Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    iput-object v0, v13, Lcom/sec/android/app/launcher/search/dex/SearchService;->m:Lcom/honeyspace/sdk/Honey;

    if-nez v0, :cond_7

    const-string v0, "SearchScreen is null"

    invoke-static {v13, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v2

    :cond_6
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/Honey;

    iput-object v0, v13, Lcom/sec/android/app/launcher/search/dex/SearchService;->m:Lcom/honeyspace/sdk/Honey;

    :cond_7
    iget-object v0, v13, Lcom/sec/android/app/launcher/search/dex/SearchService;->m:Lcom/honeyspace/sdk/Honey;

    if-eqz v0, :cond_d

    move-object v1, v0

    check-cast v1, Lr9/n;

    const/4 v3, 0x3

    iput v3, v1, Lr9/n;->J:I

    iget-object v3, v13, Lcom/sec/android/app/launcher/search/dex/SearchService;->r:Lcl/j;

    const-string v4, "<set-?>"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, v1, Lr9/n;->G:Ljava/lang/Runnable;

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v3

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/common/log/LogTag;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "honey : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v4

    const-string v5, "<this>"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Ly0/d1;

    invoke-direct {v5, v4, v9}, Ly0/d1;-><init>(Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    new-instance v4, Ly0/b1;

    const/4 v6, 0x4

    invoke-direct {v4, v6, v5}, Ly0/b1;-><init>(ILjava/lang/Object;)V

    new-instance v5, Lz4/a;

    const/4 v6, 0x5

    invoke-direct {v5, v6, v4}, Lz4/a;-><init>(ILjava/lang/Object;)V

    const/16 v4, 0x10

    invoke-static {v5, v4, v12}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/function/Supplier;IZ)Ljava/util/stream/Stream;

    move-result-object v4

    const-string v5, "stream({ Spliterators.sp\u2026literator.ORDERED, false)"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v5, Lof/f1;->H:Lof/f1;

    new-instance v6, Lbf/c;

    const/4 v7, 0x6

    invoke-direct {v6, v7, v5}, Lbf/c;-><init>(ILjava/lang/Object;)V

    invoke-interface {v4, v6}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v4

    const-string v5, "SearchHoneyPot"

    if-eqz v4, :cond_b

    const-string v6, "register searchServiceController"

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v4}, Ljava/util/Optional;->isPresent()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-virtual {v4}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v4

    const-string v6, "null cannot be cast to non-null type com.honeyspace.search.ui.honeypot.presentation.control.GestureControlView"

    invoke-static {v4, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;

    iput-object v4, v13, Lcom/sec/android/app/launcher/search/dex/SearchService;->n:Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;

    invoke-virtual {v4}, Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;->getGestureController()Ly9/a;

    move-result-object v4

    if-nez v4, :cond_8

    goto :goto_4

    :cond_8
    iget-object v6, v13, Lcom/sec/android/app/launcher/search/dex/SearchService;->s:Ltl/d;

    iput-object v6, v4, Ly9/a;->n:Ltl/d;

    :goto_4
    iget-object v4, v13, Lcom/sec/android/app/launcher/search/dex/SearchService;->n:Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;

    if-nez v4, :cond_9

    goto :goto_5

    :cond_9
    invoke-virtual {v4, v12}, Landroid/view/View;->setVisibility(I)V

    :goto_5
    iget-object v4, v13, Lcom/sec/android/app/launcher/search/dex/SearchService;->n:Lcom/honeyspace/search/ui/honeypot/presentation/control/GestureControlView;

    if-eqz v4, :cond_b

    const v6, 0x7f080287

    invoke-virtual {v4, v6}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_6

    :cond_a
    const-string v4, "Optional is not present"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    :cond_b
    :goto_6
    iget-object v4, v10, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v4, Landroid/content/Context;

    invoke-static {v13, v4}, Lcom/sec/android/app/launcher/search/dex/SearchService;->d(Lcom/sec/android/app/launcher/search/dex/SearchService;Landroid/content/Context;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v12}, Landroid/view/View;->setVisibility(I)V

    iget-object v6, v13, Lcom/sec/android/app/launcher/search/dex/SearchService;->p:Landroid/view/WindowManager;

    if-eqz v6, :cond_c

    const-string v7, "windowManager.addView"

    invoke-static {v5, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v6, v3, v4}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_c
    move-object v14, v0

    check-cast v14, Lcom/honeyspace/sdk/HoneyScreen;

    sget-object v15, Lcom/honeyspace/sdk/FinderScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/FinderScreen$Normal;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x6

    const/16 v19, 0x0

    invoke-static/range {v14 .. v19}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->show$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;ZLum/f;ILjava/lang/Object;)V

    invoke-virtual {v1, v11}, Lr9/n;->preShown(Z)V

    invoke-virtual {v1}, Lr9/n;->onShown()V

    :cond_d
    iget-object v0, v13, Lcom/sec/android/app/launcher/search/dex/SearchService;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    if-eqz v0, :cond_e

    invoke-virtual {v13}, Lcom/samsung/android/app/SemUiSupportService;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    const-string v3, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v13}, Lcom/sec/android/app/launcher/search/dex/SearchService;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v3

    invoke-interface {v0, v13, v1, v3}, Lcom/honeyspace/sdk/BackgroundManager;->addViews(Landroid/content/Context;Landroid/view/ViewGroup;Landroidx/lifecycle/Lifecycle;)V

    return-object v2

    :cond_e
    const-string v0, "backgroundManager"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9
.end method
