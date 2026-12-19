.class public final Lcom/honeyspace/ui/common/pagereorder/PageReorder;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/pagereorder/PageReorder$Companion;,
        Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/pagereorder/PageReorder$Companion;

.field private static final EXPANSION_ANIM_FACTOR:F = 1.05f

.field private static final INVALID_RANK:I = -0x1

.field private static final PAGE_REORDER_ANIMATION_DURATION:J = 0x12cL

.field private static final REORDERING_SIDE_PAGE_HOVER_TIMEOUT_MS:J = 0x64L

.field private static final SHRINK_ANIM_FACTOR:F = 0.96f


# instance fields
.field private final SCALE_PROPERTY:Lcom/honeyspace/ui/common/pagereorder/PageReorder$SCALE_PROPERTY$1;

.field private cellLayoutScale:F

.field private final context:Landroid/content/Context;

.field private currentScroll:I

.field private distanceBetweenCellLayout:I

.field private dragStart:Lmm/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/f;"
        }
    .end annotation
.end field

.field private final expansionAnimationBuilder$delegate:Lmm/d;

.field private fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

.field private fromRank:I

.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field private final honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

.field private isStartedPageReordering:Z

.field private latestTouchPoint:Lmm/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/f;"
        }
    .end annotation
.end field

.field private final mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private notifyPageReorder:Lum/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/e;"
        }
    .end annotation
.end field

.field private originalScale:F

.field private originalTranslation:Lmm/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/f;"
        }
    .end annotation
.end field

.field private originalWidth:F

.field private pageReorderingAnimation:Landroid/animation/ObjectAnimator;

.field private pageReorderingJob:Lkotlinx/coroutines/Job;

.field private pageThreshold:Lmm/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/f;"
        }
    .end annotation
.end field

.field private final shrinkAnimationBuilder$delegate:Lmm/d;

.field private springAnimation:Landroid/animation/AnimatorSet;

.field private springAnimationJob:Lkotlinx/coroutines/Job;

.field private final tag:Ljava/lang/String;

.field private target:Landroid/view/View;

.field private targetScroll:I

.field private touchDown:Lmm/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/f;"
        }
    .end annotation
.end field

.field private final vibratorUtil:Lcom/honeyspace/ui/common/util/VibratorUtil;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->Companion:Lcom/honeyspace/ui/common/pagereorder/PageReorder$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/util/VibratorUtil;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceScope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibratorUtil"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p4, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p5, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->vibratorUtil:Lcom/honeyspace/ui/common/util/VibratorUtil;

    const-string p2, "PageReorder"

    iput-object p2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->tag:Ljava/lang/String;

    sget-object p2, Lcom/honeyspace/ui/common/pagereorder/PageReorder$notifyPageReorder$1;->INSTANCE:Lcom/honeyspace/ui/common/pagereorder/PageReorder$notifyPageReorder$1;

    iput-object p2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->notifyPageReorder:Lum/e;

    const/4 p2, -0x1

    iput p2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fromRank:I

    new-instance p2, Landroid/view/View;

    invoke-direct {p2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    new-instance p1, Lmm/f;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-direct {p1, p2, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalTranslation:Lmm/f;

    new-instance p1, Lmm/f;

    const/4 p3, 0x0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-direct {p1, p3, p3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageThreshold:Lmm/f;

    new-instance p1, Lmm/f;

    invoke-direct {p1, p2, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->touchDown:Lmm/f;

    new-instance p1, Lmm/f;

    invoke-direct {p1, p2, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->dragStart:Lmm/f;

    new-instance p1, Lcom/honeyspace/ui/common/pagereorder/PageReorder$shrinkAnimationBuilder$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$shrinkAnimationBuilder$2;-><init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->shrinkAnimationBuilder$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/ui/common/pagereorder/PageReorder$expansionAnimationBuilder$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$expansionAnimationBuilder$2;-><init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->expansionAnimationBuilder$delegate:Lmm/d;

    new-instance p1, Lmm/f;

    invoke-direct {p1, p2, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->latestTouchPoint:Lmm/f;

    const/4 p1, 0x0

    const/4 p2, 0x1

    invoke-static {p1, p2, p1}, Lkotlinx/coroutines/JobKt;->Job$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object p3

    iput-object p3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->springAnimationJob:Lkotlinx/coroutines/Job;

    invoke-static {p1, p2, p1}, Lkotlinx/coroutines/JobKt;->Job$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageReorderingJob:Lkotlinx/coroutines/Job;

    new-instance p1, Landroid/animation/ObjectAnimator;

    invoke-direct {p1}, Landroid/animation/ObjectAnimator;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageReorderingAnimation:Landroid/animation/ObjectAnimator;

    new-instance p1, Lcom/honeyspace/ui/common/pagereorder/PageReorder$SCALE_PROPERTY$1;

    invoke-direct {p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$SCALE_PROPERTY$1;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->SCALE_PROPERTY:Lcom/honeyspace/ui/common/pagereorder/PageReorder$SCALE_PROPERTY$1;

    return-void
.end method

.method private static final _set_target_$lambda$2$lambda$1(Lcom/honeyspace/ui/common/pagereorder/PageReorder;Landroid/view/View;IIII)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput p2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->currentScroll:I

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isStartedPageReordering:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getTargetTranslationX()F

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setTranslationX(F)V

    :cond_0
    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/ui/common/pagereorder/PageReorder;Landroid/view/View;IIII)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->_set_target_$lambda$2$lambda$1(Lcom/honeyspace/ui/common/pagereorder/PageReorder;Landroid/view/View;IIII)V

    return-void
.end method

.method public static final synthetic access$getFastRecyclerView$p(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)Lcom/honeyspace/ui/common/FastRecyclerView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    return-object p0
.end method

.method public static final synthetic access$getHoneySharedData$p(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method public static final synthetic access$getMainDispatcher$p(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-object p0
.end method

.method public static final synthetic access$getPagePosition(Lcom/honeyspace/ui/common/pagereorder/PageReorder;I)Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getPagePosition(I)Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getPageReorderingAnimation$p(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)Landroid/animation/ObjectAnimator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageReorderingAnimation:Landroid/animation/ObjectAnimator;

    return-object p0
.end method

.method public static final synthetic access$getTarget$p(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$setTargetScroll$p(Lcom/honeyspace/ui/common/pagereorder/PageReorder;I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->targetScroll:I

    return-void
.end method

.method public static final synthetic access$startReordering(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->startReordering()V

    return-void
.end method

.method public static final synthetic access$startSpringAnimation(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->startSpringAnimation()V

    return-void
.end method

.method public static final synthetic access$updateDragInfo(Lcom/honeyspace/ui/common/pagereorder/PageReorder;Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->updateDragInfo(Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;)V

    return-void
.end method

.method public static synthetic b(Landroid/animation/ValueAnimator;Lcom/honeyspace/ui/common/pagereorder/PageReorder;FFLandroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->startDropAnimation$lambda$38$lambda$37(Landroid/animation/ValueAnimator;Lcom/honeyspace/ui/common/pagereorder/PageReorder;FFLandroid/animation/ValueAnimator;)V

    return-void
.end method

.method private final cancelPageReorderingJob()Lmm/n;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageReorderingJob:Lkotlinx/coroutines/Job;

    invoke-interface {p0}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    if-eqz p0, :cond_1

    const/4 v0, 0x1

    invoke-static {p0, v1, v0, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    sget-object v1, Lmm/n;->a:Lmm/n;

    :cond_1
    return-object v1
.end method

.method private final createPageAnimationMoveTo(Landroid/view/View;F)Landroid/animation/ObjectAnimator;
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p0

    add-float/2addr p2, p0

    invoke-static {p1, p2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->animateTranslationX(Landroid/view/View;F)Landroid/animation/ObjectAnimator;

    move-result-object p2

    new-instance v0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$createPageAnimationMoveTo$lambda$28$$inlined$doOnEnd$1;

    invoke-direct {v0, p1, p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$createPageAnimationMoveTo$lambda$28$$inlined$doOnEnd$1;-><init>(Landroid/view/View;F)V

    invoke-virtual {p2, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object p2
.end method

.method private final endPageReorder(Ljava/lang/String;Z)V
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isActiveTouchEvent()Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "endPageReorder, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", immediately? "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", active? "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isActiveTouchEvent()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->springAnimationJob:Lkotlinx/coroutines/Job;

    invoke-interface {p1}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move-object p1, v1

    :goto_0
    const/4 v0, 0x1

    if-eqz p1, :cond_2

    invoke-static {p1, v1, v0, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_2
    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->springAnimation:Landroid/animation/AnimatorSet;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    move-object p1, v1

    :goto_1
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_4
    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageReorderingJob:Lkotlinx/coroutines/Job;

    invoke-interface {p1}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_2

    :cond_5
    move-object p1, v1

    :goto_2
    if-eqz p1, :cond_6

    invoke-static {p1, v1, v0, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_6
    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageReorderingAnimation:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/Animator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_7

    move-object v1, p1

    :cond_7
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Landroid/animation/Animator;->cancel()V

    :cond_8
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isStartedSpringAnimation()Z

    move-result p1

    if-nez p1, :cond_9

    const-string p1, "skip below, not start springAnimation"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_9
    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->revertScaleAnimation(Z)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isStartedPageReordering:Z

    if-nez p1, :cond_a

    const-string p1, "skip below, not start reordering"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isStartedPageReordering:Z

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->startDropAnimation(Z)V

    iget p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fromRank:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getToRank()I

    move-result p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyPageReorder? "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " -> "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fromRank:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getToRank()I

    move-result p2

    if-ne p1, p2, :cond_b

    return-void

    :cond_b
    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getToRank()I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_c

    const-string p1, "pageReorder to invalidRank!!"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_c
    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->notifyPageReorder:Lum/e;

    iget p2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fromRank:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getToRank()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p2, p0}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static synthetic endPageReorder$default(Lcom/honeyspace/ui/common/pagereorder/PageReorder;Ljava/lang/String;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->endPageReorder(Ljava/lang/String;Z)V

    return-void
.end method

.method private final getDistanceBetweenCellLayoutStart()I
    .locals 1

    iget v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->distanceBetweenCellLayout:I

    int-to-float v0, v0

    iget p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalWidth:F

    add-float/2addr v0, p0

    float-to-int p0, v0

    return p0
.end method

.method private final getDragDiffX()F
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->latestTouchPoint:Lmm/f;

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->dragStart:Lmm/f;

    iget-object p0, p0, Lmm/f;->e:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    sub-float/2addr v0, p0

    return v0
.end method

.method private final getDragDiffY()F
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->latestTouchPoint:Lmm/f;

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->dragStart:Lmm/f;

    iget-object p0, p0, Lmm/f;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    sub-float/2addr v0, p0

    return v0
.end method

.method private final getExpansionAnimationBuilder()Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->expansionAnimationBuilder$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    return-object p0
.end method

.method private final getPageMovementDiff(Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;)I
    .locals 4

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getDistanceBetweenCellLayoutStart()I

    move-result v0

    sget-object v1, Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;->LEFT:Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne p1, v1, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    move p1, v3

    :goto_0
    mul-int/2addr v0, p1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isRtl()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    mul-int/2addr v0, v2

    return v0
.end method

.method private final getPagePosition(I)Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result p0

    if-ne p1, p0, :cond_0

    sget-object p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;->LEFT:Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;->RIGHT:Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;

    :goto_0
    return-object p0

    :cond_1
    const-string p0, "fastRecyclerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getPageRank(Lcom/honeyspace/ui/common/FastRecyclerView;Landroid/view/View;)I
    .locals 1

    invoke-static {p1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$getPageRank$1;

    invoke-direct {v0, p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$getPageRank$1;-><init>(Lcom/honeyspace/ui/common/FastRecyclerView;)V

    invoke-static {p0, v0}, Lcn/m;->A0(Ly0/b1;Lum/e;)Lcn/c;

    move-result-object p0

    invoke-virtual {p0}, Lcn/c;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-ltz p1, :cond_1

    invoke-static {p2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :cond_2
    const/4 p1, -0x1

    :goto_1
    return p1
.end method

.method private final getScrollDiffX()I
    .locals 1

    iget v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->currentScroll:I

    iget p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->targetScroll:I

    sub-int/2addr v0, p0

    return v0
.end method

.method private final getShrinkAnimationBuilder()Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->shrinkAnimationBuilder$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    return-object p0
.end method

.method private final getTargetTranslationX()F
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalTranslation:Lmm/f;

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getDragDiffX()F

    move-result v1

    add-float/2addr v0, v1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getScrollDiffX()I

    move-result p0

    int-to-float p0, p0

    add-float/2addr v0, p0

    return v0
.end method

.method private final getTargetTranslationY()F
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalTranslation:Lmm/f;

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getDragDiffY()F

    move-result p0

    add-float/2addr v0, p0

    return v0
.end method

.method private final getToRank()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getPageRank(Lcom/honeyspace/ui/common/FastRecyclerView;Landroid/view/View;)I

    move-result p0

    return p0

    :cond_0
    const-string p0, "fastRecyclerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getTouchPoint(Landroid/view/MotionEvent;)Lmm/f;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            ")",
            "Lmm/f;"
        }
    .end annotation

    new-instance p0, Lmm/f;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method private final isRtl()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->context:Landroid/content/Context;

    invoke-static {p0}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final movePage()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getTargetTranslationX()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getTargetTranslationY()F

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method public static synthetic notifyStateChange$default(Lcom/honeyspace/ui/common/pagereorder/PageReorder;Lcom/honeyspace/sdk/HoneyState;ZILjava/lang/Object;)Lmm/n;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->notifyStateChange(Lcom/honeyspace/sdk/HoneyState;Z)Lmm/n;

    move-result-object p0

    return-object p0
.end method

.method private final reorderPageBy(I)V
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    const/4 v1, 0x0

    const-string v2, "fastRecyclerView"

    if-eqz v0, :cond_f

    iget-object v3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    add-int v5, v0, p1

    iget-object v3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageReorderingJob:Lkotlinx/coroutines/Job;

    invoke-interface {v3}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    :cond_0
    if-ltz v5, :cond_e

    iget-object v3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz v3, :cond_d

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ne v3, v5, :cond_1

    goto/16 :goto_1

    :cond_1
    iget-object v3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz v3, :cond_c

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/FastRecyclerView;->isValidCellLayoutRank()Lum/c;

    move-result-object v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_2

    return-void

    :cond_2
    iget-object v3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageReorderingAnimation:Landroid/animation/ObjectAnimator;

    invoke-virtual {v3}, Landroid/animation/Animator;->isRunning()Z

    move-result v3

    if-eqz v3, :cond_3

    return-void

    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "reorderPage To "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz v3, :cond_b

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    sub-int/2addr v4, v3

    int-to-float v3, v4

    iget-object v4, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v4

    invoke-virtual {v4, v5}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->isPageCenterOnScreen(I)Z

    move-result v4

    xor-int/lit8 v6, v4, 0x1

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getPagePosition(I)Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;

    move-result-object v8

    iget-object v4, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz v4, :cond_9

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v4

    if-nez v4, :cond_4

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz v0, :cond_8

    invoke-virtual {v0, v5}, Lcom/honeyspace/ui/common/FastRecyclerView;->isCandidatePage(I)Z

    move-result v0

    if-eqz v0, :cond_5

    move v0, v5

    goto :goto_0

    :cond_5
    add-int v0, v5, p1

    :goto_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz p1, :cond_7

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v7

    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz p1, :cond_6

    invoke-virtual {p1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    const-string v1, "fastRecyclerView.getChildAt(targetIdx)"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, v3}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->createPageAnimationMoveTo(Landroid/view/View;F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const-wide/16 v1, 0x12c

    invoke-virtual {p1, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    new-instance v1, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnStart$1;

    invoke-direct {v1, p0, v6, v0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnStart$1;-><init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;ZI)V

    invoke-virtual {p1, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;

    move-object v3, v0

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;IZILcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;)V

    invoke-virtual {p1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnCancel$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$reorderPageBy$lambda$22$$inlined$doOnCancel$1;-><init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)V

    invoke-virtual {p1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->startReorderPageJob()Lkotlinx/coroutines/Job;

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageReorderingAnimation:Landroid/animation/ObjectAnimator;

    return-void

    :cond_6
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_8
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_9
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_a
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_b
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_c
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_d
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_e
    :goto_1
    return-void

    :cond_f
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final revertScaleAnimation(Z)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalScale:F

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "revertScaleAnimation, "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    iget p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalScale:F

    invoke-static {p1, p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->setScale(Landroid/view/View;F)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    const/4 v0, 0x1

    new-array v0, v0, [F

    const/4 v1, 0x0

    iget p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalScale:F

    aput p0, v0, v1

    invoke-static {p1, v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->animateScale(Landroid/view/View;[F)Landroid/animation/AnimatorSet;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->start()V

    :goto_0
    return-void
.end method

.method public static synthetic revertScaleAnimation$default(Lcom/honeyspace/ui/common/pagereorder/PageReorder;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->revertScaleAnimation(Z)V

    return-void
.end method

.method private final sendPageReorderAnimationEvent(Z)Lkotlinx/coroutines/Job;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/pagereorder/PageReorder$sendPageReorderAnimationEvent$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$sendPageReorderAnimationEvent$1;-><init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;ZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private final setPageThreshold(Lmm/f;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmm/f;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageThreshold:Lmm/f;

    iget-object v0, p1, Lmm/f;->e:Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updatePageThreshold = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " - "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lmm/f;->h:Ljava/lang/Object;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final setTarget(Landroid/view/View;)V
    .locals 6

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->cellLayoutScale:F

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalWidth:F

    new-instance v0, Lmm/f;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalTranslation:Lmm/f;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.FastRecyclerView"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getDistanceBetweenChildrenStart()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalWidth:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->distanceBetweenCellLayout:I

    invoke-virtual {v0}, Landroid/view/View;->getScrollX()I

    move-result v1

    iput v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->targetScroll:I

    invoke-virtual {v0}, Landroid/view/View;->getScrollX()I

    move-result v1

    iput v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->currentScroll:I

    new-instance v1, Lm6/q;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0}, Lm6/q;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getChildScaleX()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalScale:F

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    const/4 v1, 0x0

    const-string v2, "fastRecyclerView"

    if-eqz v0, :cond_1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getPageRank(Lcom/honeyspace/ui/common/FastRecyclerView;Landroid/view/View;)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fromRank:I

    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance p1, Lmm/f;

    const/4 v3, 0x0

    aget v4, v0, v3

    iget v5, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->distanceBetweenCellLayout:I

    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aget v0, v0, v3

    iget-object v3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fastRecyclerView:Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/FastRecyclerView;->getDistanceBetweenChildrenStart()I

    move-result v1

    add-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p1, v4, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->setPageThreshold(Lmm/f;)V

    return-void

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final startDropAnimation(Z)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->latestTouchPoint:Lmm/f;

    iget-object v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->dragStart:Lmm/f;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "startDropAnimation, "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->sendPageReorderAnimationEvent(Z)Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    iget-object v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalTranslation:Lmm/f;

    iget-object v1, v1, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->setTranslationX(F)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    iget-object v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalTranslation:Lmm/f;

    iget-object v1, v1, Lmm/f;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->setTranslationY(F)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getTargetTranslationX()F

    move-result p1

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalTranslation:Lmm/f;

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    sub-float/2addr p1, v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getTargetTranslationY()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalTranslation:Lmm/f;

    iget-object v1, v1, Lmm/f;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    sub-float/2addr v0, v1

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/ui/common/pagereorder/a;

    invoke-direct {v2, v1, p0, p1, v0}, Lcom/honeyspace/ui/common/pagereorder/a;-><init>(Landroid/animation/ValueAnimator;Lcom/honeyspace/ui/common/pagereorder/PageReorder;FF)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private static final startDropAnimation$lambda$38$lambda$37(Landroid/animation/ValueAnimator;Lcom/honeyspace/ui/common/pagereorder/PageReorder;FFLandroid/animation/ValueAnimator;)V
    .locals 1

    const-string p4, "this$0"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p0

    const-string p4, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p0, p4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    iget-object p4, p1, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    iget-object v0, p1, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalTranslation:Lmm/f;

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    mul-float/2addr p2, p0

    add-float/2addr p2, v0

    invoke-virtual {p4, p2}, Landroid/view/View;->setTranslationX(F)V

    iget-object p2, p1, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    iget-object p1, p1, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalTranslation:Lmm/f;

    iget-object p1, p1, Lmm/f;->h:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    mul-float/2addr p3, p0

    add-float/2addr p3, p1

    invoke-virtual {p2, p3}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method private final startReorderPageJob()Lkotlinx/coroutines/Job;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/pagereorder/PageReorder$startReorderPageJob$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$startReorderPageJob$1;-><init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageReorderingJob:Lkotlinx/coroutines/Job;

    return-object v0
.end method

.method private final startReordering()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->latestTouchPoint:Lmm/f;

    iget-object v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "startReordering, dragStart = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", target = "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isStartedPageReordering:Z

    iget-object v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->latestTouchPoint:Lmm/f;

    iput-object v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->dragStart:Lmm/f;

    iget-object v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->vibratorUtil:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iget-object v2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v1, v2, v5, v3, v4}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback$default(Lcom/honeyspace/ui/common/util/VibratorUtil;Landroid/view/View;IILjava/lang/Object;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->sendPageReorderAnimationEvent(Z)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final startSpringAnimation()V
    .locals 6

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [Landroid/animation/Animator;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getShrinkAnimationBuilder()Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    move-result-object v2

    iget v3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalScale:F

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->setStartValue(F)Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    iget v3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalScale:F

    const v4, 0x3f75c28f    # 0.96f

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->setEndValue(F)Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    iget-object v3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    iget-object v5, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->SCALE_PROPERTY:Lcom/honeyspace/ui/common/pagereorder/PageReorder$SCALE_PROPERTY$1;

    invoke-virtual {v2, v3, v5}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->build(Ljava/lang/Object;Landroid/util/FloatProperty;)Landroid/animation/ValueAnimator;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getExpansionAnimationBuilder()Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    move-result-object v2

    iget v3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalScale:F

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->setStartValue(F)Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    iget v3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->originalScale:F

    const v4, 0x3f866666    # 1.05f

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->setEndValue(F)Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    iget-object v3, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->target:Landroid/view/View;

    iget-object v4, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->SCALE_PROPERTY:Lcom/honeyspace/ui/common/pagereorder/PageReorder$SCALE_PROPERTY$1;

    invoke-virtual {v2, v3, v4}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->build(Ljava/lang/Object;Landroid/util/FloatProperty;)Landroid/animation/ValueAnimator;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/pagereorder/PageReorder$startSpringAnimation$lambda$14$lambda$10$$inlined$doOnStart$1;

    invoke-direct {v3, p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$startSpringAnimation$lambda$14$lambda$10$$inlined$doOnStart$1;-><init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)V

    invoke-virtual {v2, v3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->playSequentially([Landroid/animation/Animator;)V

    new-instance v1, Lcom/honeyspace/ui/common/pagereorder/PageReorder$startSpringAnimation$lambda$14$$inlined$doOnStart$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$startSpringAnimation$lambda$14$$inlined$doOnStart$1;-><init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v1, Lcom/honeyspace/ui/common/pagereorder/PageReorder$startSpringAnimation$lambda$14$$inlined$doOnEnd$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$startSpringAnimation$lambda$14$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v1, Lcom/honeyspace/ui/common/pagereorder/PageReorder$startSpringAnimation$lambda$14$$inlined$doOnCancel$1;

    invoke-direct {v1, p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$startSpringAnimation$lambda$14$$inlined$doOnCancel$1;-><init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->springAnimation:Landroid/animation/AnimatorSet;

    return-void
.end method

.method private final startSpringAnimationJob()Lkotlinx/coroutines/Job;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/pagereorder/PageReorder$startSpringAnimationJob$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$startSpringAnimationJob$1;-><init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->springAnimationJob:Lkotlinx/coroutines/Job;

    return-object v0
.end method

.method private final updateDragInfo(Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;)V
    .locals 4

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getPageMovementDiff(Lcom/honeyspace/ui/common/pagereorder/PageReorder$PagePosition;)I

    move-result p1

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->dragStart:Lmm/f;

    new-instance v1, Lmm/f;

    iget-object v2, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    int-to-float v3, p1

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    invoke-direct {v1, v2, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->dragStart:Lmm/f;

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageThreshold:Lmm/f;

    new-instance v1, Lmm/f;

    iget-object v2, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    add-int/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    add-int/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->setPageThreshold(Lmm/f;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->movePage()V

    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getFromRank()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->fromRank:I

    return p0
.end method

.method public final getNotifyPageReorder()Lum/e;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/e;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->notifyPageReorder:Lum/e;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final handleTouchEvent(Landroid/view/MotionEvent;)V
    .locals 5

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getTouchPoint(Landroid/view/MotionEvent;)Lmm/f;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->latestTouchPoint:Lmm/f;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eq v0, v2, :cond_8

    if-eq v0, v4, :cond_1

    const/4 v2, 0x5

    if-eq v0, v2, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "else touchEvent? "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isStartedSpringAnimation()Z

    move-result p1

    if-nez p1, :cond_b

    const-string p1, "ACTION_POINTER_DOWN"

    invoke-static {p0, p1, v1, v4, v3}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->endPageReorder$default(Lcom/honeyspace/ui/common/pagereorder/PageReorder;Ljava/lang/String;ZILjava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isStartedPageReordering:Z

    if-eqz v0, :cond_6

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->movePage()V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageThreshold:Lmm/f;

    iget-object v1, v1, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    const/4 v1, -0x1

    if-gez v0, :cond_3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isRtl()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    move v2, v1

    :goto_0
    invoke-direct {p0, v2}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->reorderPageBy(I)V

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageThreshold:Lmm/f;

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_5

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isRtl()Z

    move-result p1

    if-eqz p1, :cond_4

    move v2, v1

    :cond_4
    invoke-direct {p0, v2}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->reorderPageBy(I)V

    goto :goto_1

    :cond_5
    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->cancelPageReorderingJob()Lmm/n;

    :goto_1
    return-void

    :cond_6
    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->touchDown:Lmm/f;

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object v2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->touchDown:Lmm/f;

    iget-object v2, v2, Lmm/f;->h:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    sub-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object v2, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->context:Landroid/content/Context;

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_7

    cmpl-float p1, p1, v2

    if-lez p1, :cond_b

    :cond_7
    const-string p1, "out of slop"

    invoke-static {p0, p1, v1, v4, v3}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->endPageReorder$default(Lcom/honeyspace/ui/common/pagereorder/PageReorder;Ljava/lang/String;ZILjava/lang/Object;)V

    goto :goto_3

    :cond_8
    iget-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->pageReorderingAnimation:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/Animator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2

    :cond_9
    move-object p1, v3

    :goto_2
    if-eqz p1, :cond_a

    new-instance v0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$handleTouchEvent$$inlined$doOnEnd$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$handleTouchEvent$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)V

    invoke-virtual {p1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_3

    :cond_a
    const-string p1, "touch up"

    invoke-static {p0, p1, v1, v4, v3}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->endPageReorder$default(Lcom/honeyspace/ui/common/pagereorder/PageReorder;Ljava/lang/String;ZILjava/lang/Object;)V

    :cond_b
    :goto_3
    return-void
.end method

.method public final isActiveTouchEvent()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->springAnimationJob:Lkotlinx/coroutines/Job;

    invoke-interface {v0}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->springAnimation:Landroid/animation/AnimatorSet;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-nez v0, :cond_2

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isStartedPageReordering:Z

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :cond_2
    :goto_1
    return v1
.end method

.method public final isStartedPageReordering()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->isStartedPageReordering:Z

    return p0
.end method

.method public final isStartedSpringAnimation()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->springAnimationJob:Lkotlinx/coroutines/Job;

    invoke-interface {p0}, Lkotlinx/coroutines/Job;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/Job;->isCancelled()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final notifyStateChange(Lcom/honeyspace/sdk/HoneyState;Z)Lmm/n;
    .locals 3

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Edit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Edit;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    :goto_1
    const/4 v2, 0x0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    move-object p1, v2

    :goto_2
    if-eqz p1, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "notifyStateChange, screenChanged? "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, ", changeState? "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string p1, "state or screen changed"

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->endPageReorder(Ljava/lang/String;Z)V

    sget-object v2, Lmm/n;->a:Lmm/n;

    :cond_3
    return-object v2
.end method

.method public final setNotifyPageReorder(Lum/e;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->notifyPageReorder:Lum/e;

    return-void
.end method

.method public final setupReorderingPage(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "event"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "setupReorderingPage"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->setTarget(Landroid/view/View;)V

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getTouchPoint(Landroid/view/MotionEvent;)Lmm/f;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->touchDown:Lmm/f;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->startSpringAnimationJob()Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final updateCellLayoutScale(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->cellLayoutScale:F

    return-void
.end method
