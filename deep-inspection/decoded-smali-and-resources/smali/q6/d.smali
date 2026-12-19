.class public final Lq6/d;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public e:Z

.field public final synthetic h:Z

.field public final synthetic i:Landroid/support/v4/media/n;

.field public final synthetic j:Lq6/j;


# direct methods
.method public constructor <init>(Lq6/j;)V
    .locals 0

    iput-object p1, p0, Lq6/d;->j:Lq6/j;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lq6/d;->h:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lq6/d;->i:Landroid/support/v4/media/n;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lq6/d;->e:Z

    return-void
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    const/4 p1, 0x0

    iget-object v0, p0, Lq6/d;->j:Lq6/j;

    iput p1, v0, Lq6/j;->r:I

    const/4 p1, 0x0

    iput-object p1, v0, Lq6/j;->l:Landroid/animation/Animator;

    iget-boolean v1, p0, Lq6/d;->e:Z

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lq6/d;->h:Z

    if-eqz v1, :cond_0

    const/16 v2, 0x8

    goto :goto_0

    :cond_0
    const/4 v2, 0x4

    :goto_0
    iget-object v0, v0, Lq6/j;->s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0, v2, v1}, Lr6/q;->a(IZ)V

    iget-object p0, p0, Lq6/d;->i:Landroid/support/v4/media/n;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    iget-object p0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw p1

    :cond_2
    :goto_1
    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 4

    iget-object v0, p0, Lq6/d;->j:Lq6/j;

    iget-object v1, v0, Lq6/j;->s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iget-boolean v2, p0, Lq6/d;->h:Z

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Lr6/q;->a(IZ)V

    const/4 v1, 0x1

    iput v1, v0, Lq6/j;->r:I

    iput-object p1, v0, Lq6/j;->l:Landroid/animation/Animator;

    iput-boolean v3, p0, Lq6/d;->e:Z

    return-void
.end method
