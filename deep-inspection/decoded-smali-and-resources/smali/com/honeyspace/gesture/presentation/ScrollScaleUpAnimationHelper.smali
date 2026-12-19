.class public final Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper$Companion;

.field private static final TASK_LIST_SCALE_UP_ANIM_DURATION_MS:J = 0xc8L


# instance fields
.field private final isTaskListScaleApplied:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final leashUpdateCallback:Lum/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/f;"
        }
    .end annotation
.end field

.field private final parentView:Landroid/view/ViewGroup;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->Companion:Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup;Lum/f;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Lum/f;",
            ")V"
        }
    .end annotation

    const-string v0, "parentView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "leashUpdateCallback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->parentView:Landroid/view/ViewGroup;

    iput-object p2, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->leashUpdateCallback:Lum/f;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->isTaskListScaleApplied:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->startTaskListScaleUpAnimation$lambda$4$lambda$3$lambda$2(Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static final synthetic access$emitTaskListScaleApplied(Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->emitTaskListScaleApplied(Z)V

    return-void
.end method

.method private final emitTaskListScaleApplied(Z)V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->parentView:Landroid/view/ViewGroup;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper$emitTaskListScaleApplied$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper$emitTaskListScaleApplied$1;-><init>(Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;ZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final getObjectAnimator(Ljava/lang/Object;Landroid/util/Property;F)Landroid/animation/ObjectAnimator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Landroid/util/Property<",
            "TT;",
            "Ljava/lang/Float;",
            ">;F)",
            "Landroid/animation/ObjectAnimator;"
        }
    .end annotation

    const/4 p0, 0x1

    new-array p0, p0, [F

    const/4 v0, 0x0

    aput p3, p0, v0

    invoke-static {p1, p2, p0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-string p1, "ofFloat(this, property, value)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private static final startTaskListScaleUpAnimation$lambda$4$lambda$3$lambda$2(Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;Landroid/animation/ValueAnimator;)V
    .locals 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->parentView:Landroid/view/ViewGroup;

    invoke-static {p1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p1

    invoke-virtual {p1}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->leashUpdateCallback:Lum/f;

    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->parentView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getScaleX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->parentView:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {p1, v0, p0, v1}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final isTaskListScaleApplied()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->isTaskListScaleApplied:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final startTaskListScaleUpAnimation()V
    .locals 7

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->emitTaskListScaleApplied(Z)V

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    new-instance v1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v1, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper$startTaskListScaleUpAnimation$1$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper$startTaskListScaleUpAnimation$1$1;-><init>(Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->parentView:Landroid/view/ViewGroup;

    sget-object v2, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    const-string v3, "SCALE_X"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v1, v2, v4}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->getObjectAnimator(Ljava/lang/Object;Landroid/util/Property;F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->parentView:Landroid/view/ViewGroup;

    sget-object v2, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    const-string v5, "SCALE_Y"

    invoke-static {v2, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1, v2, v4}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->getObjectAnimator(Ljava/lang/Object;Landroid/util/Property;F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->parentView:Landroid/view/ViewGroup;

    sget-object v2, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    const-string v6, "TRANSLATION_Y"

    invoke-static {v2, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x0

    invoke-direct {p0, v1, v2, v6}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->getObjectAnimator(Ljava/lang/Object;Landroid/util/Property;F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->parentView:Landroid/view/ViewGroup;

    invoke-static {v1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v1

    invoke-virtual {v1}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    sget-object v6, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    invoke-static {v6, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v2, v6, v4}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->getObjectAnimator(Ljava/lang/Object;Landroid/util/Property;F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    sget-object v6, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    invoke-static {v6, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v2, v6, v4}, Lcom/honeyspace/gesture/presentation/ScrollScaleUpAnimationHelper;->getObjectAnimator(Ljava/lang/Object;Landroid/util/Property;F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    new-instance v2, La7/g;

    const/4 v3, 0x3

    invoke-direct {v2, v3, p0}, La7/g;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
