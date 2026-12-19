.class public final synthetic Lqe/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Lqe/k;

.field public final synthetic j:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public synthetic constructor <init>(ILandroid/view/View;Lqe/k;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lqe/c;->e:I

    iput-object p2, p0, Lqe/c;->h:Landroid/view/View;

    iput-object p3, p0, Lqe/c;->i:Lqe/k;

    iput-object p4, p0, Lqe/c;->j:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    const-string v0, "$targetView"

    iget-object v1, p0, Lqe/c;->h:Landroid/view/View;

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    iget-object v2, p0, Lqe/c;->i:Lqe/k;

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$rv"

    iget-object v3, p0, Lqe/c;->j:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "valueAnimator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p0, p0, Lqe/c;->e:I

    int-to-float p0, p0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    mul-float/2addr p1, p0

    invoke-virtual {v2}, Lqe/k;->a()Z

    move-result p0

    invoke-static {v1, p0, p1}, Luh/a;->b0(Landroid/view/View;ZF)V

    invoke-virtual {v2, v3, v1, p1}, Lqe/k;->e(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;F)V

    invoke-virtual {v2}, Lqe/k;->g()V

    return-void
.end method
