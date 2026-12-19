.class public final Lcom/honeyspace/transition/anim/ContentsAnimator;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Lcom/honeyspace/transition/anim/BaseAppTransition;


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private currentValue:F

.field private runningAnim:Landroid/animation/ValueAnimator;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "ContentsAnimator"

    iput-object v0, p0, Lcom/honeyspace/transition/anim/ContentsAnimator;->tag:Ljava/lang/String;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/transition/anim/ContentsAnimator;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/transition/anim/ContentsAnimator;->create$lambda$3$lambda$0(Lcom/honeyspace/transition/anim/ContentsAnimator;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static final synthetic access$setRunningAnim$p(Lcom/honeyspace/transition/anim/ContentsAnimator;Landroid/animation/ValueAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/anim/ContentsAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    return-void
.end method

.method public static synthetic create$default(Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;JLandroid/animation/AnimatorSet;ILjava/lang/Object;)Landroid/animation/ValueAnimator;
    .locals 6

    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/transition/anim/ContentsAnimator;->create(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;JLandroid/animation/AnimatorSet;)Landroid/animation/ValueAnimator;

    move-result-object p0

    return-object p0
.end method

.method private static final create$lambda$3$lambda$0(Lcom/honeyspace/transition/anim/ContentsAnimator;Landroid/animation/ValueAnimator;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/honeyspace/transition/anim/ContentsAnimator;->currentValue:F

    return-void
.end method

.method private final getStartValue()F
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/transition/anim/ContentsAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/transition/anim/ContentsAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    iget p0, p0, Lcom/honeyspace/transition/anim/ContentsAnimator;->currentValue:F

    sub-float/2addr v0, p0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public final create(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;JLandroid/animation/AnimatorSet;)Landroid/animation/ValueAnimator;
    .locals 4

    const-string v0, "screenMgr"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "type"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/transition/anim/ContentsAnimator;->getStartValue()F

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "from : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v3, 0x1

    aput v0, v1, v3

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneyScreenManager;->getScreenStackIsEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance p3, La7/g;

    const/4 p4, 0x4

    invoke-direct {p3, p4, p0}, La7/g;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, p3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object p3, Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;->AppClose:Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;

    if-ne p2, p3, :cond_0

    move v2, v3

    :cond_0
    invoke-interface {p1, p2, v0, v2, p5}, Lcom/honeyspace/sdk/transition/ContentsAnimation;->playContentAnimation(Lcom/honeyspace/sdk/transition/ContentsAnimation$Type;Landroid/animation/ValueAnimator;ZLandroid/animation/AnimatorSet;)V

    new-instance p1, Lcom/honeyspace/transition/anim/ContentsAnimator$create$lambda$3$$inlined$doOnStart$1;

    invoke-direct {p1, p0, v0}, Lcom/honeyspace/transition/anim/ContentsAnimator$create$lambda$3$$inlined$doOnStart$1;-><init>(Lcom/honeyspace/transition/anim/ContentsAnimator;Landroid/animation/ValueAnimator;)V

    invoke-virtual {v0, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance p1, Lcom/honeyspace/transition/anim/ContentsAnimator$create$lambda$3$$inlined$doOnEnd$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/transition/anim/ContentsAnimator$create$lambda$3$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/transition/anim/ContentsAnimator;)V

    invoke-virtual {v0, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :cond_1
    const-string p0, "ofFloat(from, 1f).apply \u2026)\n            }\n        }"

    invoke-static {v0, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final end()V
    .locals 1

    const-string v0, "end call"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/honeyspace/transition/anim/ContentsAnimator;->currentValue:F

    iget-object p0, p0, Lcom/honeyspace/transition/anim/ContentsAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->end()V

    :cond_0
    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/anim/ContentsAnimator;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public isRunning()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/transition/anim/ContentsAnimator;->runningAnim:Landroid/animation/ValueAnimator;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method
