.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation


# instance fields
.field final synthetic $$this$launch:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iput-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    iget-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getRequestThumbnailDataCount$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)I

    move-result p2

    sget-object v0, Lmm/n;->a:Lmm/n;

    if-eq p1, p2, :cond_0

    return-object v0

    .line 3
    :cond_0
    iget-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Request thumbnail load completed. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", Will animate to show taskList"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 4
    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$moveTaskToTopDrawnPosition(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    .line 5
    iget-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->getVisibleChildrenRange()[I

    move-result-object p1

    .line 6
    iget-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iget-boolean v1, p2, Lcom/honeyspace/gesture/presentation/TaskListContainer;->mIsRtl:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    const/4 v1, -0x1

    goto :goto_0

    :cond_1
    move v1, v2

    .line 7
    :goto_0
    invoke-static {p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getWindowSize(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->x:I

    int-to-float p2, p2

    iget-object v3, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {v3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v3

    div-float/2addr p2, v3

    int-to-float v1, v1

    mul-float/2addr p2, v1

    .line 8
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    .line 9
    aget v4, p1, v3

    aget p1, p1, v2

    if-gt v4, p1, :cond_5

    .line 10
    :goto_1
    iget-object v5, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {v5}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getRunningTaskIndex$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)I

    move-result v5

    if-eq v4, v5, :cond_4

    .line 11
    iget-object v5, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_2

    goto :goto_3

    .line 12
    :cond_2
    iget-object v6, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {v6}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getRunningTaskIndex$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)I

    move-result v6

    if-ge v4, v6, :cond_3

    neg-float v6, p2

    goto :goto_2

    :cond_3
    move v6, p2

    .line 13
    :goto_2
    invoke-virtual {v5, v6}, Landroid/view/View;->setTranslationX(F)V

    .line 14
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_3
    if-eq v4, p1, :cond_5

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 15
    :cond_5
    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    iget-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    const-wide/16 v4, 0x1f4

    .line 16
    invoke-virtual {p1, v4, v5}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 17
    new-instance v4, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1$emit$lambda$2$$inlined$doOnStart$1;

    invoke-direct {v4, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1$emit$lambda$2$$inlined$doOnStart$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    .line 18
    invoke-virtual {p1, v4}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 19
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 20
    sget-object v4, Landroid/view/ViewGroup;->TRANSLATION_X:Landroid/util/Property;

    new-array v5, v2, [F

    const/4 v6, 0x0

    aput v6, v5, v3

    invoke-static {v1, v4, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_4

    .line 21
    :cond_6
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p2, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, p2}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 22
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    .line 23
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    const/4 p1, 0x0

    invoke-static {p0, p1, v2, p1}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-object v0
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$requestTaskListAppearAnimation$1$1;->emit(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
