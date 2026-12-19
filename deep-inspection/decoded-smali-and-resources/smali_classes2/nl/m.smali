.class public final Lnl/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Landroid/content/Context;

.field public final h:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final i:Lkotlinx/coroutines/CoroutineScope;

.field public final j:Lh8/y2;

.field public final k:Ljava/lang/String;

.field public l:Ljava/lang/String;

.field public m:Landroid/os/IBinder;

.field public n:I

.field public o:I

.field public p:I

.field public q:Z

.field public r:Lcom/honeyspace/sdk/Honey;

.field public s:Landroid/view/SurfaceControlViewHost;

.field public t:Lnl/c;

.field public viewFileUtils:Lnl/p;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineScope;Lh8/y2;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "appContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "applicationScope"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceManagerContainer"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnl/m;->e:Landroid/content/Context;

    iput-object p2, p0, Lnl/m;->h:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p3, p0, Lnl/m;->i:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lnl/m;->j:Lh8/y2;

    const-string p1, "HoneyHomePreview"

    iput-object p1, p0, Lnl/m;->k:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lnl/m;->n:I

    iput p1, p0, Lnl/m;->o:I

    iput p1, p0, Lnl/m;->p:I

    return-void
.end method

.method public static final a(Lnl/m;)Z
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lcom/samsung/android/app/SemMultiWindowManager;

    invoke-direct {p0}, Lcom/samsung/android/app/SemMultiWindowManager;-><init>()V

    invoke-virtual {p0}, Lcom/samsung/android/app/SemMultiWindowManager;->getMode()I

    move-result p0

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public final b()V
    .locals 7

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iget-boolean v1, p0, Lnl/m;->q:Z

    iget-object v2, p0, Lnl/m;->r:Lcom/honeyspace/sdk/Honey;

    iget-object v3, p0, Lnl/m;->t:Lnl/c;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " destroyHoney destroyed="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " homeHoney="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " previewLifecycleObserver="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p0, Lnl/m;->q:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lnl/m;->q:Z

    iget-object v0, p0, Lnl/m;->t:Lnl/c;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lnl/m;->m:Landroid/os/IBinder;

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lnl/m;->m:Landroid/os/IBinder;

    iput-object v0, p0, Lnl/m;->t:Lnl/c;

    iget-object v1, p0, Lnl/m;->i:Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lnl/e;

    invoke-direct {v4, p0, v0}, Lnl/e;-><init>(Lnl/m;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2
    return-void
.end method

.method public final c()Lnl/p;
    .locals 0

    iget-object p0, p0, Lnl/m;->viewFileUtils:Lnl/p;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "viewFileUtils"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final d()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 2

    iget-object p0, p0, Lnl/m;->e:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0
.end method

.method public final e(Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lnl/j;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lnl/j;

    iget v3, v2, Lnl/j;->k:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lnl/j;->k:I

    goto :goto_0

    :cond_0
    new-instance v2, Lnl/j;

    invoke-direct {v2, v0, v1}, Lnl/j;-><init>(Lnl/m;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Lnl/j;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Lnl/j;->k:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x2

    if-eqz v4, :cond_3

    if-eq v4, v7, :cond_2

    if-ne v4, v8, :cond_1

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_e

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v2, Lnl/j;->h:Landroid/os/Bundle;

    iget-object v4, v2, Lnl/j;->e:Lnl/m;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v10, v4

    goto :goto_1

    :cond_3
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, v0, Lnl/m;->j:Lh8/y2;

    invoke-static {v1, v5, v7, v6}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySpaceManager$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object v1

    iput-object v0, v2, Lnl/j;->e:Lnl/m;

    move-object/from16 v4, p1

    iput-object v4, v2, Lnl/j;->h:Landroid/os/Bundle;

    iput v7, v2, Lnl/j;->k:I

    invoke-interface {v1, v2}, Lcom/honeyspace/sdk/HoneySpaceManager;->getCurrentSpace(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_4

    return-object v3

    :cond_4
    move-object v10, v0

    move-object v0, v4

    :goto_1
    check-cast v1, Lcom/honeyspace/sdk/HoneySpace;

    if-eqz v1, :cond_18

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneySpace;->getHomeView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_5

    goto/16 :goto_10

    :cond_5
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v4

    if-eqz v4, :cond_7

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v4

    if-nez v4, :cond_6

    goto :goto_2

    :cond_6
    move-object v11, v1

    goto :goto_3

    :cond_7
    :goto_2
    iget-object v1, v10, Lnl/m;->r:Lcom/honeyspace/sdk/Honey;

    if-eqz v1, :cond_17

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_6

    goto/16 :goto_f

    :goto_3
    if-eqz v0, :cond_8

    const-string v1, "filePath"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v12, v1

    goto :goto_4

    :cond_8
    move-object v12, v6

    :goto_4
    if-eqz v0, :cond_9

    const-string v1, "backupTime"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v0

    move-object v13, v0

    goto :goto_5

    :cond_9
    move-object v13, v6

    :goto_5
    if-eqz v12, :cond_a

    move/from16 v16, v7

    goto :goto_6

    :cond_a
    move/from16 v16, v5

    :goto_6
    invoke-virtual {v10}, Lnl/m;->c()Lnl/p;

    move-result-object v0

    invoke-virtual {v0}, Lnl/p;->b()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_b
    iget-object v0, v10, Lnl/m;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    goto :goto_7

    :cond_c
    move-object v1, v6

    :goto_7
    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_d

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    if-eqz v4, :cond_d

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    goto :goto_8

    :cond_d
    move-object v4, v6

    :goto_8
    if-eqz v1, :cond_e

    iget v9, v1, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v9

    goto :goto_9

    :cond_e
    move-object v9, v6

    :goto_9
    if-eqz v4, :cond_f

    iget v14, v4, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v14

    goto :goto_a

    :cond_f
    move-object v14, v6

    :goto_a
    invoke-static {v9, v14}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_10

    if-nez v16, :cond_10

    const-string v0, "skip as device type for launcher and application context mismatch"

    invoke-static {v10, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_10
    invoke-virtual {v10}, Lnl/m;->c()Lnl/p;

    move-result-object v9

    invoke-virtual {v9}, Lnl/p;->c()Z

    move-result v9

    if-nez v9, :cond_12

    if-eqz v4, :cond_11

    iget v1, v4, Landroid/content/res/Configuration;->orientation:I

    if-ne v1, v7, :cond_11

    move v1, v7

    goto :goto_b

    :cond_11
    move v1, v5

    :goto_b
    if-nez v1, :cond_15

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_12
    if-eqz v4, :cond_13

    iget v4, v4, Landroid/content/res/Configuration;->orientation:I

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_c

    :cond_13
    move-object v4, v6

    :goto_c
    if-eqz v1, :cond_14

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_d

    :cond_14
    move-object v1, v6

    :goto_d
    invoke-static {v4, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    const-string v0, "Skip when launcher and application\'s orientation doesn\'t match"

    invoke-static {v10, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_15
    invoke-virtual {v10}, Lnl/m;->d()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    invoke-virtual {v10}, Lnl/m;->d()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v14

    invoke-virtual {v10}, Lnl/m;->d()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v15

    const-string v0, "saveOriginalView "

    const-string v1, ", "

    const-string v4, " "

    invoke-static {v0, v14, v1, v15, v4}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    new-instance v1, Lnl/k;

    const/16 v17, 0x0

    move-object v9, v1

    invoke-direct/range {v9 .. v17}, Lnl/k;-><init>(Lnl/m;Landroid/view/View;Ljava/lang/String;Ljava/lang/Long;IIZLkotlin/coroutines/Continuation;)V

    iput-object v6, v2, Lnl/j;->e:Lnl/m;

    iput-object v6, v2, Lnl/j;->h:Landroid/os/Bundle;

    iput v8, v2, Lnl/j;->k:I

    invoke-static {v0, v1, v2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_16

    return-object v3

    :cond_16
    :goto_e
    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_17
    :goto_f
    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_18
    :goto_10
    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public final f(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p1, Lnl/l;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lnl/l;

    iget v1, v0, Lnl/l;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lnl/l;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lnl/l;

    invoke-direct {v0, p0, p1}, Lnl/l;-><init>(Lnl/m;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lnl/l;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lnl/l;->k:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v6, :cond_1

    iget-object p0, v0, Lnl/l;->h:Landroid/content/res/Configuration;

    iget-object v0, v0, Lnl/l;->e:Lnl/m;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v7, p1

    move-object p1, p0

    move-object p0, v0

    move-object v0, v7

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lnl/m;->e:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    goto :goto_1

    :cond_3
    move-object p1, v5

    :goto_1
    invoke-virtual {p0}, Lnl/m;->c()Lnl/p;

    move-result-object v2

    invoke-virtual {v2}, Lnl/p;->c()Z

    move-result v2

    if-eqz v2, :cond_4

    return-object v3

    :cond_4
    iget-object v2, p0, Lnl/m;->j:Lh8/y2;

    invoke-static {v2, v4, v6, v5}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySpaceManager$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object v2

    iput-object p0, v0, Lnl/l;->e:Lnl/m;

    iput-object p1, v0, Lnl/l;->h:Landroid/content/res/Configuration;

    iput v6, v0, Lnl/l;->k:I

    invoke-interface {v2, v0}, Lcom/honeyspace/sdk/HoneySpaceManager;->getCurrentSpace(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_5

    return-object v1

    :cond_5
    :goto_2
    check-cast v0, Lcom/honeyspace/sdk/HoneySpace;

    if-eqz v0, :cond_6

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySpace;->getRootView()Landroid/view/View;

    move-result-object v5

    :cond_6
    if-eqz v5, :cond_f

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_7

    goto/16 :goto_8

    :cond_7
    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    if-eqz v0, :cond_8

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    if-ne v0, v6, :cond_8

    move v0, v6

    goto :goto_3

    :cond_8
    move v0, v4

    :goto_3
    if-eqz v0, :cond_9

    return-object v3

    :cond_9
    move v0, v6

    :goto_4
    const/16 v1, 0xb

    if-ge v0, v1, :cond_e

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "waitConfig() index={"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-wide/16 v1, 0x64

    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    if-eqz v1, :cond_a

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    if-ne v1, v6, :cond_a

    move v1, v6

    goto :goto_5

    :cond_a
    move v1, v4

    :goto_5
    if-eqz v1, :cond_b

    goto :goto_7

    :cond_b
    if-eqz p1, :cond_c

    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    if-ne v1, v6, :cond_c

    move v1, v6

    goto :goto_6

    :cond_c
    move v1, v4

    :goto_6
    if-eqz v1, :cond_d

    goto :goto_7

    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_e
    :goto_7
    return-object v3

    :cond_f
    :goto_8
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "waitConfig() context = {"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "?.context}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v3
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lnl/m;->k:Ljava/lang/String;

    return-object p0
.end method
