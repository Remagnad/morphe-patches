.class public final Lnl/i;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lkotlin/jvm/internal/z;

.field public h:I

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lnl/m;


# direct methods
.method public constructor <init>(Lnl/m;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lnl/i;->j:Lnl/m;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lnl/i;

    iget-object p0, p0, Lnl/i;->j:Lnl/m;

    invoke-direct {v0, p0, p2}, Lnl/i;-><init>(Lnl/m;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lnl/i;->i:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lnl/i;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lnl/i;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lnl/i;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v7, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    iget v0, v7, Lnl/i;->h:I

    const/4 v9, 0x0

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x1

    iget-object v13, v7, Lnl/i;->j:Lnl/m;

    if-eqz v0, :cond_2

    if-eq v0, v12, :cond_1

    if-ne v0, v10, :cond_0

    iget-object v0, v7, Lnl/i;->i:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v14, v0

    move-object/from16 v0, p1

    goto/16 :goto_4

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, v7, Lnl/i;->e:Lkotlin/jvm/internal/z;

    iget-object v1, v7, Lnl/i;->i:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v15, v0

    move-object v14, v1

    move-object/from16 v0, p1

    goto/16 :goto_1

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v0, v7, Lnl/i;->i:Ljava/lang/Object;

    move-object v14, v0

    check-cast v14, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, v13, Lnl/m;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    new-instance v15, Lkotlin/jvm/internal/z;

    invoke-direct {v15}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-virtual {v13}, Lnl/m;->d()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    iput-object v1, v15, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    const-string v1, "drawAsync() update window bound"

    invoke-static {v13, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v13}, Lnl/m;->c()Lnl/p;

    move-result-object v1

    invoke-virtual {v1}, Lnl/p;->c()Z

    move-result v1

    iget-object v2, v13, Lnl/m;->e:Landroid/content/Context;

    if-nez v1, :cond_3

    if-eq v0, v10, :cond_5

    :cond_3
    invoke-static {v13}, Lnl/m;->a(Lnl/m;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;

    invoke-direct {v0}, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;-><init>()V

    invoke-virtual {v0}, Lcom/honeyspace/common/reflection/WindowManagerLayoutParamReflection;->getTypeNaviPanel()I

    move-result v0

    invoke-virtual {v2, v0, v11}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "appContext.createWindowC\u2026                        )"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {v1, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {v1}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    iput-object v1, v15, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    move-object v1, v0

    goto :goto_0

    :cond_4
    iget-object v0, v15, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v0, v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    :cond_5
    move-object v1, v2

    :goto_0
    invoke-virtual {v13}, Lnl/m;->c()Lnl/p;

    move-result-object v0

    invoke-virtual {v0}, Lnl/p;->c()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iput v12, v0, Landroid/content/res/Configuration;->orientation:I

    :cond_6
    iget-object v0, v13, Lnl/m;->j:Lh8/y2;

    invoke-static {v0, v9, v12, v11}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySpaceManager$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->HOME_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    iput-object v14, v7, Lnl/i;->i:Ljava/lang/Object;

    iput-object v15, v7, Lnl/i;->e:Lkotlin/jvm/internal/z;

    iput v12, v7, Lnl/i;->h:I

    move-object/from16 v4, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/sdk/HoneySpaceManager$DefaultImpls;->createHoneyList$default(Lcom/honeyspace/sdk/HoneySpaceManager;Landroid/content/Context;Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_7

    return-object v8

    :cond_7
    :goto_1
    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v12

    if-eqz v1, :cond_8

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/Honey;

    goto :goto_2

    :cond_8
    move-object v0, v11

    :goto_2
    iput-object v0, v13, Lnl/m;->r:Lcom/honeyspace/sdk/Honey;

    if-eqz v0, :cond_9

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "preview"

    invoke-virtual {v1, v2, v12}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    new-instance v2, Lcom/honeyspace/sdk/HoneyData;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0xb

    const/16 v22, 0x0

    move-object/from16 v16, v2

    move-object/from16 v19, v1

    invoke-direct/range {v16 .. v22}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/Honey;->updateData(Lcom/honeyspace/sdk/HoneyData;)V

    :cond_9
    iget-object v0, v13, Lnl/m;->r:Lcom/honeyspace/sdk/Honey;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->setEnableDrawingMonitor()V

    :cond_a
    iget-object v0, v13, Lnl/m;->r:Lcom/honeyspace/sdk/Honey;

    if-eqz v0, :cond_b

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    goto :goto_3

    :cond_b
    move-object v3, v11

    :goto_3
    new-instance v4, Lkotlin/jvm/internal/x;

    invoke-direct {v4}, Lkotlin/jvm/internal/x;-><init>()V

    iget-object v0, v15, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v0

    iput v0, v4, Lkotlin/jvm/internal/x;->e:I

    new-instance v5, Lkotlin/jvm/internal/x;

    invoke-direct {v5}, Lkotlin/jvm/internal/x;-><init>()V

    iget-object v0, v15, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v0

    iput v0, v5, Lkotlin/jvm/internal/x;->e:I

    iget v1, v4, Lkotlin/jvm/internal/x;->e:I

    iget v2, v13, Lnl/m;->n:I

    iget v6, v13, Lnl/m;->o:I

    const-string v12, "drawAsync "

    const-string v15, " "

    invoke-static {v12, v1, v15, v0, v15}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v0, v2, v15, v6, v15}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v13}, Lnl/m;->c()Lnl/p;

    move-result-object v0

    invoke-virtual {v0}, Lnl/p;->c()Z

    move-result v0

    if-nez v0, :cond_c

    iget v0, v5, Lkotlin/jvm/internal/x;->e:I

    iget v1, v4, Lkotlin/jvm/internal/x;->e:I

    if-ge v0, v1, :cond_c

    iput v1, v5, Lkotlin/jvm/internal/x;->e:I

    iput v0, v4, Lkotlin/jvm/internal/x;->e:I

    :cond_c
    if-eqz v3, :cond_f

    invoke-virtual {v3, v9, v9}, Landroid/view/View;->measure(II)V

    iget v0, v13, Lnl/m;->n:I

    int-to-float v0, v0

    iget v1, v4, Lkotlin/jvm/internal/x;->e:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget v1, v13, Lnl/m;->o:I

    int-to-float v1, v1

    iget v2, v5, Lkotlin/jvm/internal/x;->e:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual {v3, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setScaleY(F)V

    const/4 v2, 0x0

    invoke-virtual {v3, v2}, Landroid/view/View;->setPivotX(F)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setPivotY(F)V

    iget v2, v13, Lnl/m;->n:I

    int-to-float v2, v2

    iget v6, v4, Lkotlin/jvm/internal/x;->e:I

    int-to-float v6, v6

    mul-float/2addr v0, v6

    sub-float/2addr v2, v0

    int-to-float v0, v10

    div-float/2addr v2, v0

    invoke-virtual {v3, v2}, Landroid/view/View;->setTranslationX(F)V

    iget v2, v13, Lnl/m;->o:I

    int-to-float v2, v2

    iget v6, v5, Lkotlin/jvm/internal/x;->e:I

    int-to-float v6, v6

    mul-float/2addr v1, v6

    sub-float/2addr v2, v1

    div-float/2addr v2, v0

    invoke-virtual {v3, v2}, Landroid/view/View;->setTranslationY(F)V

    iget-object v0, v13, Lnl/m;->s:Landroid/view/SurfaceControlViewHost;

    if-eqz v0, :cond_d

    iget v1, v4, Lkotlin/jvm/internal/x;->e:I

    iget v2, v5, Lkotlin/jvm/internal/x;->e:I

    invoke-virtual {v0, v3, v1, v2}, Landroid/view/SurfaceControlViewHost;->setView(Landroid/view/View;II)V

    :cond_d
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    new-instance v9, Lnl/h;

    const/4 v6, 0x0

    move-object v1, v9

    move-object v2, v13

    invoke-direct/range {v1 .. v6}, Lnl/h;-><init>(Lnl/m;Landroid/view/View;Lkotlin/jvm/internal/x;Lkotlin/jvm/internal/x;Lkotlin/coroutines/Continuation;)V

    iput-object v14, v7, Lnl/i;->i:Ljava/lang/Object;

    iput-object v11, v7, Lnl/i;->e:Lkotlin/jvm/internal/z;

    iput v10, v7, Lnl/i;->h:I

    invoke-static {v0, v9, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_e

    return-object v8

    :cond_e
    :goto_4
    check-cast v0, Lmm/n;

    :cond_f
    const/4 v0, 0x1

    invoke-static {v14, v11, v0, v11}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
