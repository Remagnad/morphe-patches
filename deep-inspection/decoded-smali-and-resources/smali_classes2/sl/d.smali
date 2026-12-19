.class public final Lsl/d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/sdk/HoneySpaceManager;

.field public final synthetic i:Lcom/sec/android/app/launcher/search/SearchActivity;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/HoneySpaceManager;Lcom/sec/android/app/launcher/search/SearchActivity;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lsl/d;->h:Lcom/honeyspace/sdk/HoneySpaceManager;

    iput-object p2, p0, Lsl/d;->i:Lcom/sec/android/app/launcher/search/SearchActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lsl/d;

    iget-object v0, p0, Lsl/d;->h:Lcom/honeyspace/sdk/HoneySpaceManager;

    iget-object p0, p0, Lsl/d;->i:Lcom/sec/android/app/launcher/search/SearchActivity;

    invoke-direct {p1, v0, p0, p2}, Lsl/d;-><init>(Lcom/honeyspace/sdk/HoneySpaceManager;Lcom/sec/android/app/launcher/search/SearchActivity;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lsl/d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lsl/d;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lsl/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 28

    move-object/from16 v7, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    iget v0, v7, Lsl/d;->e:I

    const/4 v9, 0x1

    if-eqz v0, :cond_1

    if-ne v0, v9, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v0, v7, Lsl/d;->h:Lcom/honeyspace/sdk/HoneySpaceManager;

    iget-object v1, v7, Lsl/d;->i:Lcom/sec/android/app/launcher/search/SearchActivity;

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->FINDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    iput v9, v7, Lsl/d;->e:I

    move-object/from16 v4, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/sdk/HoneySpaceManager$DefaultImpls;->createHoneyList$default(Lcom/honeyspace/sdk/HoneySpaceManager;Landroid/content/Context;Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_2

    return-object v8

    :cond_2
    :goto_0
    check-cast v0, Ljava/util/List;

    iget-object v1, v7, Lsl/d;->i:Lcom/sec/android/app/launcher/search/SearchActivity;

    iget-object v2, v1, Lcom/sec/android/app/launcher/search/SearchActivity;->k:Lr9/n;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onCreate: getHoneyList="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    const-string v0, "honeyList is empty"

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v10, v0

    const/16 v11, -0x65

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->FINDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v12

    const/16 v13, -0x65

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x7ff8

    const/16 v27, 0x0

    invoke-direct/range {v10 .. v27}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v2, v7, Lsl/d;->h:Lcom/honeyspace/sdk/HoneySpaceManager;

    invoke-interface {v2, v1, v0}, Lcom/honeyspace/sdk/HoneySpaceManager;->createAloneHoney(Landroid/content/Context;Lcom/honeyspace/sdk/database/entity/ItemGroupData;)Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    if-nez v0, :cond_3

    return-object v3

    :cond_3
    const-string v2, "SearchHoneyPot is created"

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    check-cast v0, Lr9/n;

    iput-object v0, v1, Lcom/sec/android/app/launcher/search/SearchActivity;->k:Lr9/n;

    goto :goto_1

    :cond_4
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr9/n;

    iput-object v0, v1, Lcom/sec/android/app/launcher/search/SearchActivity;->k:Lr9/n;

    :goto_1
    iget-object v0, v1, Lcom/sec/android/app/launcher/search/SearchActivity;->k:Lr9/n;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "onCreate: searchHoney "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    const-string v6, "window.decorView"

    invoke-static {v4, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v2, v5}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lcl/j;

    const/4 v4, 0x2

    invoke-direct {v2, v4, v1}, Lcl/j;-><init>(ILjava/lang/Object;)V

    iput-object v2, v0, Lr9/n;->G:Ljava/lang/Runnable;

    const-string v2, "<set-?>"

    iget-object v1, v1, Lcom/sec/android/app/launcher/search/SearchActivity;->s:Landroidx/fragment/app/n0;

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lr9/n;->D:Laa/a;

    sget-object v11, Lcom/honeyspace/sdk/FinderScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/FinderScreen$Normal;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x6

    const/4 v15, 0x0

    move-object v10, v0

    invoke-static/range {v10 .. v15}, Lcom/honeyspace/sdk/HoneyScreen$DefaultImpls;->show$default(Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyState;ZLum/f;ILjava/lang/Object;)V

    invoke-virtual {v0, v9}, Lr9/n;->preShown(Z)V

    invoke-virtual {v0}, Lr9/n;->onShown()V

    :cond_5
    return-object v3
.end method
