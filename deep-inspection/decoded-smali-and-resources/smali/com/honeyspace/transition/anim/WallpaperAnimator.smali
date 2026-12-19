.class public final Lcom/honeyspace/transition/anim/WallpaperAnimator;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Lcom/honeyspace/transition/anim/BaseAppTransition;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/anim/WallpaperAnimator$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/transition/anim/WallpaperAnimator$Companion;

.field private static final MAX_SCALE:F = 1.2f

.field private static final MIN_SCALE:F = 1.0f

.field private static final WALLPAPER_SCALE_DURATION_MS:J = 0x4b0L

.field private static final WALLPAPER_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;


# instance fields
.field private currentRectF:Landroid/graphics/RectF;

.field private currentValue:F

.field private final dispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

.field private isOpen:Z

.field private final mainImmediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private pauseJob:Lkotlinx/coroutines/Job;

.field public refreshRate:Lcom/honeyspace/transition/datasource/RefreshRateSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private runningAnim:Landroid/animation/ValueAnimator;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private speedDelta:F

.field private final tag:Ljava/lang/String;

.field private wallpaperSurface:Landroid/view/SurfaceControl;

.field private windowToken:Landroid/os/IBinder;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/transition/anim/WallpaperAnimator$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/anim/WallpaperAnimator$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->Companion:Lcom/honeyspace/transition/anim/WallpaperAnimator$Companion;

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e99999a    # 0.3f

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->WALLPAPER_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainImmediateDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->mainImmediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const-string p1, "WallpaperAnimator"

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->tag:Ljava/lang/String;

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->currentValue:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->isOpen:Z

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    const-string p2, "newSingleThreadExecutor()"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/ExecutorService;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->dispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->currentRectF:Landroid/graphics/RectF;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/transition/anim/WallpaperAnimator;Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/graphics/Rect;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->createAndStart$lambda$3$lambda$0(Lcom/honeyspace/transition/anim/WallpaperAnimator;Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/graphics/Rect;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static final synthetic access$calculateCurrentRectF(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;F)Landroid/graphics/RectF;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->calculateCurrentRectF(Landroid/graphics/Rect;F)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$completeScale(Lcom/honeyspace/transition/anim/WallpaperAnimator;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->completeScale()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$createWallpaperSurface(Lcom/honeyspace/transition/anim/WallpaperAnimator;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->createWallpaperSurface()V

    return-void
.end method

.method public static final synthetic access$destroyWallpaperSurface(Lcom/honeyspace/transition/anim/WallpaperAnimator;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->destroyWallpaperSurface()V

    return-void
.end method

.method public static final synthetic access$getCurrentValue$p(Lcom/honeyspace/transition/anim/WallpaperAnimator;)F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->currentValue:F

    return p0
.end method

.method public static final synthetic access$getRunningAnim$p(Lcom/honeyspace/transition/anim/WallpaperAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method public static final synthetic access$getWallpaperSurface$p(Lcom/honeyspace/transition/anim/WallpaperAnimator;)Landroid/view/SurfaceControl;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->wallpaperSurface:Landroid/view/SurfaceControl;

    return-object p0
.end method

.method public static final synthetic access$getWindowToken$p(Lcom/honeyspace/transition/anim/WallpaperAnimator;)Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->windowToken:Landroid/os/IBinder;

    return-object p0
.end method

.method public static final synthetic access$setPauseJob$p(Lcom/honeyspace/transition/anim/WallpaperAnimator;Lkotlinx/coroutines/Job;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->pauseJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$setRunningAnim$p(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/animation/ValueAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    return-void
.end method

.method public static final synthetic access$setWallpaperSurface$p(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/view/SurfaceControl;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->wallpaperSurface:Landroid/view/SurfaceControl;

    return-void
.end method

.method private final calculateCurrentRectF(Landroid/graphics/Rect;F)Landroid/graphics/RectF;
    .locals 4

    new-instance p0, Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    mul-float/2addr v1, p2

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    sub-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v3, v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p1, v2

    invoke-direct {p0, v0, v1, v3, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p0
.end method

.method public static synthetic closeStart$default(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;ZILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_0

    const-wide/16 p2, 0x4b0

    :cond_0
    move-wide v2, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_1

    sget-object p4, Lcom/honeyspace/transition/anim/WallpaperAnimator;->WALLPAPER_SCALE_INTERPOLATION:Landroid/view/animation/PathInterpolator;

    :cond_1
    move-object v4, p4

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_2

    const/4 p5, 0x0

    :cond_2
    move v5, p5

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->closeStart(Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;Z)V

    return-void
.end method

.method private final completeScale()Z
    .locals 3

    iget p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->currentValue:F

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p0, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-nez v0, :cond_3

    const v0, 0x3f99999a    # 1.2f

    cmpg-float p0, p0, v0

    if-nez p0, :cond_1

    move p0, v1

    goto :goto_1

    :cond_1
    move p0, v2

    :goto_1
    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :cond_3
    :goto_2
    return v1
.end method

.method private final createAndStart(Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;)V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->windowToken:Landroid/os/IBinder;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->isOpen:Z

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->getStartValue(Z)F

    move-result v0

    iget-boolean v1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->isOpen:Z

    if-eqz v1, :cond_1

    const v2, 0x3f99999a    # 1.2f

    goto :goto_0

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "isOpen: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", from: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", to: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x2

    new-array v3, v1, [F

    const/4 v4, 0x0

    aput v0, v3, v4

    const/4 v0, 0x1

    aput v2, v3, v0

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    invoke-virtual {v2, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {v2, p4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance p2, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    new-instance p3, Lcom/honeyspace/transition/anim/d;

    invoke-direct {p3, p0, p2, v4, p1}, Lcom/honeyspace/transition/anim/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, p3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iput-object v2, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$lambda$3$$inlined$doOnStart$1;

    invoke-direct {p2, p0}, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$lambda$3$$inlined$doOnStart$1;-><init>(Lcom/honeyspace/transition/anim/WallpaperAnimator;)V

    invoke-virtual {v2, p2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance p2, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$1$3;

    invoke-direct {p2, p0}, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$1$3;-><init>(Lcom/honeyspace/transition/anim/WallpaperAnimator;)V

    const/4 p3, 0x0

    invoke-static {v2, p2, p3, v1}, Lxn/s;->a(Landroid/animation/ValueAnimator;Lum/c;Lum/c;I)Lm0/a;

    new-instance p2, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$1$4;

    invoke-direct {p2, p0, p1}, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$1$4;-><init>(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;)V

    invoke-static {v2, p3, p2, v0}, Lxn/s;->a(Landroid/animation/ValueAnimator;Lum/c;Lum/c;I)Lm0/a;

    new-instance p1, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$lambda$3$$inlined$doOnEnd$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/transition/anim/WallpaperAnimator$createAndStart$lambda$3$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/transition/anim/WallpaperAnimator;)V

    invoke-virtual {v2, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private static final createAndStart$lambda$3$lambda$0(Lcom/honeyspace/transition/anim/WallpaperAnimator;Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/graphics/Rect;Landroid/animation/ValueAnimator;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$transaction"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$bounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget v1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->speedDelta:F

    invoke-virtual {p3}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p3

    mul-float/2addr p3, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float p3, v1, p3

    mul-float/2addr p3, v0

    iput p3, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->currentValue:F

    const v0, 0x3f99999a    # 1.2f

    invoke-static {v0, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    invoke-static {v1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    iput p3, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->currentValue:F

    invoke-direct {p0, p1, p3, p2}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->setWallpaperScale(Lcom/honeyspace/transition/utils/SurfaceTransaction;FLandroid/graphics/Rect;)V

    return-void
.end method

.method private final createWallpaperSurface()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->dispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/transition/anim/WallpaperAnimator$createWallpaperSurface$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/transition/anim/WallpaperAnimator$createWallpaperSurface$1;-><init>(Lcom/honeyspace/transition/anim/WallpaperAnimator;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final destroyWallpaperSurface()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->dispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/transition/anim/WallpaperAnimator$destroyWallpaperSurface$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/transition/anim/WallpaperAnimator$destroyWallpaperSurface$1;-><init>(Lcom/honeyspace/transition/anim/WallpaperAnimator;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final getStartValue(Z)F
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->completeScale()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    iget p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->currentValue:F

    return p0

    :cond_1
    if-eqz p1, :cond_2

    const/high16 p0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_2
    const p0, 0x3f99999a    # 1.2f

    :goto_0
    return p0
.end method

.method public static synthetic openStart$default(Lcom/honeyspace/transition/anim/WallpaperAnimator;Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_0

    const-wide/16 p2, 0x15e

    :cond_0
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_1

    sget-object p4, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;->Companion:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;

    invoke-virtual {p4}, Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams$Companion;->getLINEAR()Landroid/view/animation/Interpolator;

    move-result-object p4

    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->openStart(Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;)V

    return-void
.end method

.method private final setWallpaperScale(Lcom/honeyspace/transition/utils/SurfaceTransaction;FLandroid/graphics/Rect;)V
    .locals 10

    iget-object v0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->dispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v9, Lcom/honeyspace/transition/anim/WallpaperAnimator$setWallpaperScale$1;

    const/4 v8, 0x0

    move-object v3, v9

    move-object v4, p0

    move v5, p2

    move-object v6, p3

    move-object v7, p1

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/transition/anim/WallpaperAnimator$setWallpaperScale$1;-><init>(Lcom/honeyspace/transition/anim/WallpaperAnimator;FLandroid/graphics/Rect;Lcom/honeyspace/transition/utils/SurfaceTransaction;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final closeStart(Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;Z)V
    .locals 6

    const-string v0, "bounds"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "interpolator"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->isRunning()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->isOpen:Z

    if-nez v0, :cond_3

    const-string p1, "already closing"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->pauseJob:Lkotlinx/coroutines/Job;

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    invoke-static {p1, v1, p2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/animation/Animator;->isPaused()Z

    move-result p1

    if-ne p1, p2, :cond_1

    move v2, p2

    :cond_1
    if-eqz v2, :cond_2

    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->resume()V

    :cond_2
    return-void

    :cond_3
    iput-boolean v2, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->isOpen:Z

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->createAndStart(Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;)V

    if-eqz p5, :cond_4

    iget-object v0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->mainImmediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;

    invoke-direct {v3, p0, v1}, Lcom/honeyspace/transition/anim/WallpaperAnimator$closeStart$1;-><init>(Lcom/honeyspace/transition/anim/WallpaperAnimator;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->pauseJob:Lkotlinx/coroutines/Job;

    :cond_4
    return-void
.end method

.method public final end()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->isOpen:Z

    if-eqz v0, :cond_0

    const v0, 0x3f99999a    # 1.2f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_0
    iput v0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->currentValue:F

    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->end()V

    :cond_1
    return-void
.end method

.method public final getCurrentRectF()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->currentRectF:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getRefreshRate()Lcom/honeyspace/transition/datasource/RefreshRateSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->refreshRate:Lcom/honeyspace/transition/datasource/RefreshRateSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "refreshRate"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getSpeedDelta()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->speedDelta:F

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public isRunning()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final openStart(Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;)V
    .locals 1

    const-string v0, "bounds"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "interpolator"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->isOpen:Z

    if-eqz v0, :cond_0

    const-string p1, "already opening"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->isOpen:Z

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/anim/WallpaperAnimator;->createAndStart(Landroid/graphics/Rect;JLandroid/view/animation/Interpolator;)V

    return-void
.end method

.method public final resume()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/Animator;->isPaused()Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->resume()V

    :cond_1
    return-void
.end method

.method public final setCurrentRectF(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->currentRectF:Landroid/graphics/RectF;

    return-void
.end method

.method public final setRefreshRate(Lcom/honeyspace/transition/datasource/RefreshRateSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->refreshRate:Lcom/honeyspace/transition/datasource/RefreshRateSource;

    return-void
.end method

.method public final setSpeedDelta(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->speedDelta:F

    return-void
.end method

.method public final setToken(Landroid/os/IBinder;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/anim/WallpaperAnimator;->windowToken:Landroid/os/IBinder;

    return-void
.end method
