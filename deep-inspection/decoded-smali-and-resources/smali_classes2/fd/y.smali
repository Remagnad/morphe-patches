.class public final Lfd/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lfd/c;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditContainer;

.field public final h:Landroidx/viewpager2/widget/ViewPager2;

.field public final i:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditTabLayout;

.field public final j:Lkotlinx/coroutines/CoroutineScope;

.field public final k:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final l:Lcom/honeyspace/sdk/HoneySharedData;

.field public final m:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

.field public final n:Z

.field public final o:Lum/a;

.field public final p:Lum/a;

.field public final q:Ljava/lang/String;

.field public r:Lkotlinx/coroutines/Job;

.field public s:Lkotlinx/coroutines/Job;

.field public t:Lkotlinx/coroutines/Job;

.field public u:Lkotlinx/coroutines/Job;

.field public v:Lkotlinx/coroutines/Job;

.field public w:Lfd/d;

.field public x:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditContainer;Landroidx/viewpager2/widget/ViewPager2;Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditTabLayout;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;ZLfd/f0;Lfd/f0;)V
    .locals 1

    const-string v0, "honeyPotScope"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyScreenManager"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewModel"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfd/y;->e:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditContainer;

    iput-object p2, p0, Lfd/y;->h:Landroidx/viewpager2/widget/ViewPager2;

    iput-object p3, p0, Lfd/y;->i:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditTabLayout;

    iput-object p4, p0, Lfd/y;->j:Lkotlinx/coroutines/CoroutineScope;

    iput-object p5, p0, Lfd/y;->k:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p6, p0, Lfd/y;->l:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p7, p0, Lfd/y;->m:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    iput-boolean p8, p0, Lfd/y;->n:Z

    iput-object p9, p0, Lfd/y;->o:Lum/a;

    iput-object p10, p0, Lfd/y;->p:Lum/a;

    const-string p1, "StackedWidgetEditDragOperator"

    iput-object p1, p0, Lfd/y;->q:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lfd/y;->x:I

    return-void
.end method

.method public static e(Lfd/y;Landroidx/viewpager2/widget/ViewPager2;I)V
    .locals 6

    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result v2

    const-string v3, "setCurrentItem from="

    const-string v4, " to="

    const-string v5, ", page width="

    invoke-static {v3, p2, v4, v2, v5}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean p0, p0, Lfd/y;->n:Z

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result p0

    sub-int/2addr p2, p0

    neg-int p0, p2

    mul-int/2addr v1, p0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result p0

    sub-int/2addr p2, p0

    mul-int/2addr v1, p2

    :goto_0
    new-instance p0, Lkotlin/jvm/internal/x;

    invoke-direct {p0}, Lkotlin/jvm/internal/x;-><init>()V

    const/4 p2, 0x2

    new-array p2, p2, [I

    const/4 v2, 0x0

    aput v2, p2, v2

    const/4 v3, 0x1

    aput v1, p2, v3

    invoke-static {p2}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p2

    new-instance v1, Ly0/g1;

    const/4 v4, 0x6

    invoke-direct {v1, v4, p0, p1}, Ly0/g1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance p0, Lfd/u;

    invoke-direct {p0, p1, v3}, Lfd/u;-><init>(Landroidx/viewpager2/widget/ViewPager2;I)V

    invoke-virtual {p2, p0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance p0, Lfd/u;

    invoke-direct {p0, p1, v2}, Lfd/u;-><init>(Landroidx/viewpager2/widget/ViewPager2;I)V

    invoke-virtual {p2, p0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p2, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 p0, 0xc8

    invoke-virtual {p2, p0, p1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object v0, p0, Lfd/y;->u:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v1, p0, Lfd/y;->u:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final b()V
    .locals 3

    iget-object v0, p0, Lfd/y;->v:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v1, p0, Lfd/y;->v:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final c()Z
    .locals 3

    iget-object v0, p0, Lfd/y;->s:Lkotlinx/coroutines/Job;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/Job;->isCompleted()Z

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_3

    iget-object v0, p0, Lfd/y;->u:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v0

    if-ne v0, v1, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    if-nez v0, :cond_3

    iget-object p0, p0, Lfd/y;->v:Lkotlinx/coroutines/Job;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result p0

    if-ne p0, v1, :cond_2

    move p0, v1

    goto :goto_2

    :cond_2
    move p0, v2

    :goto_2
    if-nez p0, :cond_3

    goto :goto_3

    :cond_3
    move v1, v2

    :goto_3
    return v1
.end method

.method public final d()Z
    .locals 1

    iget-object v0, p0, Lfd/y;->h:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v0}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result v0

    iget-object p0, p0, Lfd/y;->w:Lfd/d;

    if-eqz p0, :cond_1

    check-cast p0, Lfd/h;

    iget-object p0, p0, Lfd/h;->o:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0

    :cond_1
    const-string p0, "stackedWidgetDragCallback"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lfd/y;->q:Ljava/lang/String;

    return-object p0
.end method
