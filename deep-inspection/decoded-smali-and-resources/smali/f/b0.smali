.class public final Lf/b0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lj/b;


# instance fields
.field public final a:Lj/b;

.field public final synthetic b:Lf/l0;


# direct methods
.method public constructor <init>(Lf/l0;Lj/b;)V
    .locals 0

    iput-object p1, p0, Lf/b0;->b:Lf/l0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lf/b0;->a:Lj/b;

    return-void
.end method


# virtual methods
.method public final a(Lj/c;)V
    .locals 3

    iget-object v0, p0, Lf/b0;->a:Lj/b;

    invoke-interface {v0, p1}, Lj/b;->a(Lj/c;)V

    iget-object p1, p0, Lf/b0;->b:Lf/l0;

    iget-object v0, p1, Lf/l0;->C:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p1, Lf/l0;->D:Lf/x;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_0
    iget-object v0, p1, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lf/l0;->E:Ly0/j1;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ly0/j1;->b()V

    :cond_1
    iget-object v0, p1, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-static {v0}, Ly0/y0;->a(Landroid/view/View;)Ly0/j1;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ly0/j1;->a(F)V

    iput-object v0, p1, Lf/l0;->E:Ly0/j1;

    new-instance v1, Lf/a0;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p0}, Lf/a0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Ly0/j1;->d(Ly0/k1;)V

    :cond_2
    iget-object p0, p1, Lf/l0;->t:Lf/s;

    if-eqz p0, :cond_3

    iget-object v0, p1, Lf/l0;->A:Lj/c;

    invoke-interface {p0, v0}, Lf/s;->onSupportActionModeFinished(Lj/c;)V

    :cond_3
    const/4 p0, 0x0

    iput-object p0, p1, Lf/l0;->A:Lj/c;

    iget-object p0, p1, Lf/l0;->G:Landroid/view/ViewGroup;

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p0}, Ly0/o0;->c(Landroid/view/View;)V

    invoke-virtual {p1}, Lf/l0;->L()V

    return-void
.end method

.method public final b(Lj/c;Landroid/view/MenuItem;)Z
    .locals 0

    iget-object p0, p0, Lf/b0;->a:Lj/b;

    invoke-interface {p0, p1, p2}, Lj/b;->b(Lj/c;Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public final c(Lj/c;Lk/l;)Z
    .locals 0

    iget-object p0, p0, Lf/b0;->a:Lj/b;

    invoke-interface {p0, p1, p2}, Lj/b;->c(Lj/c;Lk/l;)Z

    move-result p0

    return p0
.end method

.method public final d(Lj/c;Lk/l;)Z
    .locals 2

    iget-object v0, p0, Lf/b0;->b:Lf/l0;

    iget-object v0, v0, Lf/l0;->G:Landroid/view/ViewGroup;

    sget-object v1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Ly0/o0;->c(Landroid/view/View;)V

    iget-object p0, p0, Lf/b0;->a:Lj/b;

    invoke-interface {p0, p1, p2}, Lj/b;->d(Lj/c;Lk/l;)Z

    move-result p0

    return p0
.end method
