.class public final Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$Companion;,
        Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$Companion;

.field public static final FORCE_PAUSE_TIMEOUT:J = 0x12cL

.field public static final HARDER_TRIGGER_TIMEOUT:J = 0x190L

.field public static final RAPID_DECELERATION_FACTOR:F = 0.6f


# instance fields
.field private final directionY:Z

.field private disallowPause:Z

.field private hasEverBeenPaused:Z

.field private isPaused:Z

.field private job:Lkotlinx/coroutines/Job;

.field private final makePauseHarderToTrigger:Z

.field private final motionPauseListener:Lcom/honeyspace/gesture/motiondetector/MotionPauseListener;

.field private previousVelocity:Ljava/lang/Float;

.field private scope:Lkotlinx/coroutines/CoroutineScope;

.field private slowStartTime:J

.field private speedFast:F

.field private speedSlow:F

.field private speedSomewhatFast:F

.field private speedVerySlow:F

.field private final tag:Ljava/lang/String;

.field private velocityProvider:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->Companion:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLcom/honeyspace/gesture/motiondetector/MotionPauseListener;Z)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "motionPauseListener"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-boolean p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->makePauseHarderToTrigger:Z

    .line 3
    iput-object p3, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->motionPauseListener:Lcom/honeyspace/gesture/motiondetector/MotionPauseListener;

    .line 4
    iput-boolean p4, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->directionY:Z

    const-string p2, "MotionPauseDetector"

    .line 5
    iput-object p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->tag:Ljava/lang/String;

    .line 6
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string p2, "context.resources"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const p2, 0x7f07040a

    .line 7
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    iput p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->speedVerySlow:F

    const p2, 0x7f070408

    .line 8
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    iput p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->speedSlow:F

    const p2, 0x7f070409

    .line 9
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    iput p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->speedSomewhatFast:F

    const p2, 0x7f070407

    .line 10
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    iput p1, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->speedFast:F

    .line 11
    new-instance p1, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;

    invoke-direct {p1}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->velocityProvider:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;ZLcom/honeyspace/gesture/motiondetector/MotionPauseListener;ZILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x1

    .line 12
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;-><init>(Landroid/content/Context;ZLcom/honeyspace/gesture/motiondetector/MotionPauseListener;Z)V

    return-void
.end method

.method public static final synthetic access$cancelForcePauseTimeout(Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->cancelForcePauseTimeout()V

    return-void
.end method

.method public static final synthetic access$updatePaused(Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;Landroid/view/MotionEvent;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->updatePaused(Landroid/view/MotionEvent;ZLjava/lang/String;)V

    return-void
.end method

.method private final cancelForcePauseTimeout()V
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->job:Lkotlinx/coroutines/Job;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private final checkMotionPaused(Landroid/view/MotionEvent;FF)V
    .locals 5

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget-boolean v2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->isPaused:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    iget p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->speedFast:F

    cmpg-float p3, v0, p2

    if-ltz p3, :cond_1

    cmpg-float p2, v1, p2

    if-gez p2, :cond_0

    goto :goto_0

    :cond_0
    move v3, v4

    :cond_1
    :goto_0
    const-string p2, "Was paused, but started moving at a fast speed"

    :goto_1
    move v4, v3

    goto/16 :goto_9

    :cond_2
    const/4 v2, 0x0

    cmpg-float p2, p2, v2

    if-gez p2, :cond_3

    move p2, v3

    goto :goto_2

    :cond_3
    move p2, v4

    :goto_2
    cmpg-float p3, p3, v2

    if-gez p3, :cond_4

    move p3, v3

    goto :goto_3

    :cond_4
    move p3, v4

    :goto_3
    if-eq p2, p3, :cond_5

    const-string p2, "Velocity changed directions"

    goto/16 :goto_9

    :cond_5
    iget p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->speedVerySlow:F

    cmpg-float p3, v0, p2

    if-gez p3, :cond_6

    cmpg-float p2, v1, p2

    if-gez p2, :cond_6

    move p2, v3

    goto :goto_4

    :cond_6
    move p2, v4

    :goto_4
    if-nez p2, :cond_9

    iget-boolean p3, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->hasEverBeenPaused:Z

    if-nez p3, :cond_9

    const p2, 0x3f19999a    # 0.6f

    mul-float/2addr v1, p2

    cmpg-float p2, v0, v1

    if-gez p2, :cond_7

    move p2, v3

    goto :goto_5

    :cond_7
    move p2, v4

    :goto_5
    if-eqz p2, :cond_8

    iget p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->speedSomewhatFast:F

    cmpg-float p2, v0, p2

    if-gez p2, :cond_8

    move p2, v3

    goto :goto_6

    :cond_8
    move p2, v4

    :goto_6
    const-string p3, "Didn\'t have back to back slow speeds, checking for rapid deceleration on first pause only"

    goto :goto_7

    :cond_9
    const-string p3, "Pause requires back to back slow speeds"

    :goto_7
    iget-boolean v1, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->makePauseHarderToTrigger:Z

    if-eqz v1, :cond_d

    iget p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->speedSlow:F

    cmpg-float p2, v0, p2

    const-wide/16 v0, 0x0

    if-gez p2, :cond_c

    iget-wide p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->slowStartTime:J

    cmp-long p2, p2, v0

    if-nez p2, :cond_a

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->slowStartTime:J

    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide p2

    iget-wide v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->slowStartTime:J

    sub-long/2addr p2, v0

    const-wide/16 v0, 0x190

    cmp-long p2, p2, v0

    if-ltz p2, :cond_b

    goto :goto_8

    :cond_b
    move v3, v4

    :goto_8
    const-string p2, "Maintained slow speed for sufficient duration when making pause harder to trigger"

    goto :goto_1

    :cond_c
    iput-wide v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->slowStartTime:J

    const-string p2, "Intentionally making pause harder to trigger"

    goto :goto_9

    :cond_d
    move v4, p2

    move-object p2, p3

    :goto_9
    invoke-direct {p0, p1, v4, p2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->updatePaused(Landroid/view/MotionEvent;ZLjava/lang/String;)V

    return-void
.end method

.method private final startForcePauseTimeout(Landroid/view/MotionEvent;)V
    .locals 11

    iget-boolean v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->makePauseHarderToTrigger:Z

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x190

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x12c

    :goto_0
    move-wide v3, v0

    invoke-direct {p0}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->cancelForcePauseTimeout()V

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {v1, v0, v1}, Lkotlinx/coroutines/JobKt;->Job$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->job:Lkotlinx/coroutines/Job;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    iget-object v2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->job:Lkotlinx/coroutines/Job;

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Lkotlin/coroutines/AbstractCoroutineContextElement;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->scope:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    const/4 v8, 0x0

    new-instance v9, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;

    const/4 v7, 0x0

    move-object v2, v9

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$startForcePauseTimeout$1;-><init>(JLcom/honeyspace/gesture/motiondetector/MotionPauseDetector;Landroid/view/MotionEvent;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x3

    const/4 v10, 0x0

    move-object v5, v0

    move-object v6, v1

    move-object v7, v8

    move-object v8, v9

    move v9, p0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_1
    const-string p0, "scope"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final updatePaused(Landroid/view/MotionEvent;ZLjava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->disallowPause:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Disallow pause; otherwise, would have been "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, " due to "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    move p2, v1

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->isPaused:Z

    if-eq v0, p2, :cond_4

    iput-boolean p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->isPaused:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onMotionPauseChanged, paused="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ", reason="

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "updatePaused, "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->hasEverBeenPaused:Z

    const/4 p3, 0x1

    if-nez p2, :cond_1

    iget-boolean p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->isPaused:Z

    if-eqz p2, :cond_1

    move v1, p3

    :cond_1
    iget-boolean p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->isPaused:Z

    if-eqz p2, :cond_2

    iput-boolean p3, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->hasEverBeenPaused:Z

    :cond_2
    iget-object p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->motionPauseListener:Lcom/honeyspace/gesture/motiondetector/MotionPauseListener;

    if-eqz p2, :cond_4

    if-eqz v1, :cond_3

    invoke-interface {p2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseListener;->onMotionPauseDetected()V

    :cond_3
    iget-object p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->motionPauseListener:Lcom/honeyspace/gesture/motiondetector/MotionPauseListener;

    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-boolean p0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->isPaused:Z

    invoke-interface {p2, p1, p0}, Lcom/honeyspace/gesture/motiondetector/MotionPauseListener;->onMotionPauseChanged(Landroid/view/MotionEvent;Z)V

    :cond_4
    return-void
.end method


# virtual methods
.method public final addPosition(Landroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "ev"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->addPosition(Landroid/view/MotionEvent;I)V

    return-void
.end method

.method public final addPosition(Landroid/view/MotionEvent;I)V
    .locals 2

    const-string v0, "ev"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->startForcePauseTimeout(Landroid/view/MotionEvent;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->velocityProvider:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;

    invoke-virtual {v0, p1}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;->addMotionEvent(Landroid/view/MotionEvent;)V

    .line 4
    iget-boolean v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->directionY:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->velocityProvider:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;

    .line 5
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p2

    .line 6
    invoke-virtual {v0, p2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;->getYVelocity(I)F

    move-result p2

    goto :goto_0

    .line 7
    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->velocityProvider:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;

    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p2

    invoke-virtual {v0, p2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;->getXVelocity(I)F

    move-result p2

    .line 8
    :goto_0
    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->previousVelocity:Ljava/lang/Float;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lgi/k;->c(Ljava/lang/Float;F)Z

    move-result v0

    if-nez v0, :cond_1

    .line 9
    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->previousVelocity:Ljava/lang/Float;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-direct {p0, p1, p2, v0}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->checkMotionPaused(Landroid/view/MotionEvent;FF)V

    .line 10
    :cond_1
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->previousVelocity:Ljava/lang/Float;

    return-void
.end method

.method public final clear()V
    .locals 2

    const-string v0, "clear"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->velocityProvider:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->previousVelocity:Ljava/lang/Float;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->hasEverBeenPaused:Z

    iput-boolean v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->isPaused:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->slowStartTime:J

    invoke-direct {p0}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->cancelForcePauseTimeout()V

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getXVelocity(I)F
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->velocityProvider:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;->getXVelocity(I)F

    move-result p0

    return p0
.end method

.method public final getYVelocity(I)F
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->velocityProvider:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector$SystemVelocityProvider;->getYVelocity(I)F

    move-result p0

    return p0
.end method

.method public final isPaused()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->isPaused:Z

    return p0
.end method

.method public final setDisallowPause(Landroid/view/MotionEvent;Z)V
    .locals 3

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-boolean p2, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->disallowPause:Z

    iget-boolean v0, p0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->isPaused:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Set disallowPause="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v0, p2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->updatePaused(Landroid/view/MotionEvent;ZLjava/lang/String;)V

    return-void
.end method
