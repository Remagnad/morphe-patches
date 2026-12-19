.class final Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->captureWallpaperWhenFixedOrientation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1"
    f = "RecentsAnimationManager.kt"
    i = {}
    l = {
        0x432
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v0, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->L$0:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {v2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getLeashUpdater$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getTargets()Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getHomeTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v2

    if-eqz v2, :cond_2

    iget-object v2, v2, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    goto :goto_0

    :cond_2
    iget-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {v2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getWindowBounds(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    :goto_0
    move v9, v2

    iget-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {v2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getLeashUpdater$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/honeyspace/gesture/recentsanimation/LeashUpdater;->getTargets()Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getHomeTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object v2

    if-eqz v2, :cond_3

    iget-object v2, v2, Landroid/view/RemoteAnimationTarget;->localBounds:Landroid/graphics/Rect;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    goto :goto_1

    :cond_3
    iget-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {v2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getWindowBounds(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v2

    :goto_1
    move v10, v2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    iget-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {v2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getBackgroundUtils$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/sdk/BackgroundUtils;

    move-result-object v4

    iget-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v2

    const/4 v5, 0x0

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/view/Display;->getDisplayId()I

    move-result v2

    goto :goto_2

    :cond_4
    move v2, v5

    :goto_2
    const/16 v6, 0x7dd

    const/4 v7, 0x1

    iget-object v8, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {v8}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getWallpaperAnimator$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/transition/anim/WallpaperAnimator;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->getCurrentRectF()Landroid/graphics/RectF;

    move-result-object v8

    new-instance v11, Landroid/graphics/Rect;

    invoke-direct {v11}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v8, v11}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    const/4 v12, 0x0

    iget-object v8, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-virtual {v8}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v8

    if-eqz v8, :cond_5

    invoke-virtual {v8}, Landroid/view/Display;->getRotation()I

    move-result v5

    :cond_5
    move v13, v5

    const/16 v16, 0x1

    move v5, v2

    move-object v8, v11

    move v11, v12

    move v12, v13

    move/from16 v13, v16

    invoke-interface/range {v4 .. v13}, Lcom/honeyspace/sdk/BackgroundUtils;->takeScreenshot(IIZLandroid/graphics/Rect;IIZIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v4, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v14

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "captureWallpaper: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v4}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getMainDispatcher$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v5

    new-instance v6, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1$1$1;

    const/4 v7, 0x0

    invoke-direct {v6, v4, v2, v7}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1$1$1;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Landroid/graphics/Bitmap;Lkotlin/coroutines/Continuation;)V

    iput-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->L$0:Ljava/lang/Object;

    iput v3, v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1;->label:I

    invoke-static {v5, v6, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_6

    return-object v1

    :cond_6
    :goto_3
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
