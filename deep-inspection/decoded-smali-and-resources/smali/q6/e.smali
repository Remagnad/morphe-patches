.class public final Lq6/e;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:Z

.field public final synthetic h:Landroid/support/v4/media/n;

.field public final synthetic i:Lq6/j;


# direct methods
.method public constructor <init>(Lq6/j;)V
    .locals 0

    iput-object p1, p0, Lq6/e;->i:Lq6/j;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lq6/e;->e:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lq6/e;->h:Landroid/support/v4/media/n;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const/4 p1, 0x0

    iget-object v0, p0, Lq6/e;->i:Lq6/j;

    iput p1, v0, Lq6/j;->r:I

    const/4 p1, 0x0

    iput-object p1, v0, Lq6/j;->l:Landroid/animation/Animator;

    iget-object p0, p0, Lq6/e;->h:Landroid/support/v4/media/n;

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw p1
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 3

    iget-object v0, p0, Lq6/e;->i:Lq6/j;

    iget-object v1, v0, Lq6/j;->s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    const/4 v2, 0x0

    iget-boolean p0, p0, Lq6/e;->e:Z

    invoke-virtual {v1, v2, p0}, Lr6/q;->a(IZ)V

    const/4 p0, 0x2

    iput p0, v0, Lq6/j;->r:I

    iput-object p1, v0, Lq6/j;->l:Landroid/animation/Animator;

    return-void
.end method
