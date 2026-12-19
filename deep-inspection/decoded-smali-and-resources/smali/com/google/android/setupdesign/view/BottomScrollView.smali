.class public Lcom/google/android/setupdesign/view/BottomScrollView;
.super Landroid/widget/ScrollView;
.source "SourceFile"


# static fields
.field public static final synthetic k:I


# instance fields
.field public e:Lo7/a;

.field public h:I

.field public i:Z

.field public final j:Landroidx/activity/e;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/android/setupdesign/view/BottomScrollView;->i:Z

    new-instance p1, Landroidx/activity/e;

    const/16 p2, 0x18

    invoke-direct {p1, p2, p0}, Landroidx/activity/e;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lcom/google/android/setupdesign/view/BottomScrollView;->j:Landroidx/activity/e;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    iget-object v0, p0, Lcom/google/android/setupdesign/view/BottomScrollView;->e:Lo7/a;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v0

    iget v1, p0, Lcom/google/android/setupdesign/view/BottomScrollView;->h:I

    const/4 v2, 0x1

    if-lt v0, v1, :cond_1

    iget-object p0, p0, Lcom/google/android/setupdesign/view/BottomScrollView;->e:Lo7/a;

    check-cast p0, Landroid/support/v4/media/n;

    iget-object p0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p0, Lm7/i;

    iget-boolean v0, p0, Lm7/i;->b:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lm7/i;->a:Landroid/os/Handler;

    new-instance v1, Lm7/h;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v3}, Lm7/h;-><init>(Lm7/i;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iput-boolean v3, p0, Lm7/i;->b:Z

    iput-boolean v2, p0, Lm7/i;->c:Z

    goto :goto_0

    :cond_1
    iget-boolean v0, p0, Lcom/google/android/setupdesign/view/BottomScrollView;->i:Z

    if-nez v0, :cond_3

    iput-boolean v2, p0, Lcom/google/android/setupdesign/view/BottomScrollView;->i:Z

    iget-object p0, p0, Lcom/google/android/setupdesign/view/BottomScrollView;->e:Lo7/a;

    check-cast p0, Landroid/support/v4/media/n;

    iget-object p0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p0, Lm7/i;

    iget-boolean v0, p0, Lm7/i;->b:Z

    if-ne v2, v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lm7/i;->a:Landroid/os/Handler;

    iget-boolean v1, p0, Lm7/i;->c:Z

    if-nez v1, :cond_3

    new-instance v1, Lm7/h;

    invoke-direct {v1, p0, v2}, Lm7/h;-><init>(Lm7/i;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iput-boolean v2, p0, Lm7/i;->b:Z

    :cond_3
    :goto_0
    return-void
.end method

.method public getBottomScrollListener()Lo7/a;
    .locals 0

    iget-object p0, p0, Lcom/google/android/setupdesign/view/BottomScrollView;->e:Lo7/a;

    return-object p0
.end method

.method public getScrollThreshold()I
    .locals 0

    iget p0, p0, Lcom/google/android/setupdesign/view/BottomScrollView;->h:I

    return p0
.end method

.method public onLayout(ZIIII)V
    .locals 0

    invoke-super/range {p0 .. p5}, Landroid/widget/ScrollView;->onLayout(ZIIII)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    sub-int/2addr p2, p5

    add-int/2addr p2, p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p4

    sub-int/2addr p2, p4

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/google/android/setupdesign/view/BottomScrollView;->h:I

    :cond_0
    sub-int/2addr p5, p3

    if-lez p5, :cond_1

    iget-object p1, p0, Lcom/google/android/setupdesign/view/BottomScrollView;->j:Landroidx/activity/e;

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method public onScrollChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onScrollChanged(IIII)V

    if-eq p4, p2, :cond_0

    invoke-virtual {p0}, Lcom/google/android/setupdesign/view/BottomScrollView;->a()V

    :cond_0
    return-void
.end method

.method public setBottomScrollListener(Lo7/a;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/setupdesign/view/BottomScrollView;->e:Lo7/a;

    return-void
.end method
