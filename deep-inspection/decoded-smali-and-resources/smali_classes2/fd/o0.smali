.class public final Lfd/o0;
.super Lw3/k;
.source "SourceFile"


# instance fields
.field public a:I

.field public b:Z

.field public final synthetic c:Lbd/e;

.field public final synthetic d:Lfd/y;

.field public final synthetic e:Lfd/v0;

.field public final synthetic f:Lfd/h;


# direct methods
.method public constructor <init>(Lbd/e;Lfd/y;Lfd/v0;Lfd/h;)V
    .locals 0

    iput-object p1, p0, Lfd/o0;->c:Lbd/e;

    iput-object p2, p0, Lfd/o0;->d:Lfd/y;

    iput-object p3, p0, Lfd/o0;->e:Lfd/v0;

    iput-object p4, p0, Lfd/o0;->f:Lfd/h;

    invoke-direct {p0}, Lw3/k;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lfd/o0;->b:Z

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lfd/o0;->c:Lbd/e;

    iget-object p1, p1, Lbd/e;->j:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result p1

    iput p1, p0, Lfd/o0;->a:I

    iget-object p1, p0, Lfd/o0;->d:Lfd/y;

    invoke-virtual {p1}, Lfd/y;->c()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lfd/o0;->e:Lfd/v0;

    invoke-virtual {p1}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p1

    iget-boolean p1, p1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->f0:Z

    if-eqz p1, :cond_1

    move v0, v1

    :cond_1
    iput-boolean v0, p0, Lfd/o0;->b:Z

    :goto_0
    return-void
.end method

.method public final b(IFI)V
    .locals 6

    iget-object p1, p0, Lfd/o0;->c:Lbd/e;

    iget-object p2, p1, Lbd/e;->i:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditTabLayout;

    invoke-virtual {p2}, Landroid/view/View;->invalidate()V

    iget-object p1, p1, Lbd/e;->j:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getScrollState()I

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_0

    const/4 p3, 0x2

    if-eq p1, p3, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lfd/o0;->d:Lfd/y;

    invoke-virtual {p0}, Lfd/y;->a()V

    invoke-virtual {p0}, Lfd/y;->b()V

    iget-object p1, p0, Lfd/y;->r:Lkotlinx/coroutines/Job;

    const/4 p3, 0x0

    if-eqz p1, :cond_1

    invoke-static {p1, p3, p2, p3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_1
    iput-object p3, p0, Lfd/y;->r:Lkotlinx/coroutines/Job;

    iget-object v0, p0, Lfd/y;->j:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lfd/t;

    invoke-direct {v3, p0, p3}, Lfd/t;-><init>(Lfd/y;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lfd/y;->r:Lkotlinx/coroutines/Job;

    :goto_0
    return-void
.end method

.method public final c(I)V
    .locals 1

    iget-object p1, p0, Lfd/o0;->c:Lbd/e;

    iget-object v0, p1, Lbd/e;->i:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditTabLayout;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    iget-boolean v0, p0, Lfd/o0;->b:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lfd/o0;->e:Lfd/v0;

    invoke-virtual {v0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->f0:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lfd/o0;->a:I

    iget-object p1, p1, Lbd/e;->j:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result p1

    iget-object p0, p0, Lfd/o0;->f:Lfd/h;

    invoke-virtual {p0, v0, p1}, Lfd/h;->c(II)V

    :cond_0
    return-void
.end method
