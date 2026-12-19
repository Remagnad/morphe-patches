.class public final Landroidx/fragment/app/d;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:Landroid/view/ViewGroup;

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Z

.field public final synthetic j:Landroidx/fragment/app/u1;

.field public final synthetic k:Landroidx/fragment/app/j;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Landroid/view/View;ZLandroidx/fragment/app/u1;Landroidx/fragment/app/j;)V
    .locals 0

    iput-object p1, p0, Landroidx/fragment/app/d;->e:Landroid/view/ViewGroup;

    iput-object p2, p0, Landroidx/fragment/app/d;->h:Landroid/view/View;

    iput-boolean p3, p0, Landroidx/fragment/app/d;->i:Z

    iput-object p4, p0, Landroidx/fragment/app/d;->j:Landroidx/fragment/app/u1;

    iput-object p5, p0, Landroidx/fragment/app/d;->k:Landroidx/fragment/app/j;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    iget-object p1, p0, Landroidx/fragment/app/d;->e:Landroid/view/ViewGroup;

    iget-object v0, p0, Landroidx/fragment/app/d;->h:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->endViewTransition(Landroid/view/View;)V

    iget-boolean p1, p0, Landroidx/fragment/app/d;->i:Z

    iget-object v1, p0, Landroidx/fragment/app/d;->j:Landroidx/fragment/app/u1;

    if-eqz p1, :cond_0

    iget p1, v1, Landroidx/fragment/app/u1;->a:I

    invoke-static {p1, v0}, Landroid/support/v4/media/e;->a(ILandroid/view/View;)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/d;->k:Landroidx/fragment/app/j;

    invoke-virtual {p0}, Landroidx/fragment/app/k;->a()V

    const/4 p0, 0x2

    invoke-static {p0}, Landroidx/fragment/app/x0;->I(I)Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Animator from operation "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " has ended."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "FragmentManager"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method
