.class public final Landroidx/fragment/app/l0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public final b:Landroidx/fragment/app/x0;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/x0;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iput-object p1, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->a(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method

.method public final b(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v1, v0, Landroidx/fragment/app/x0;->v:Landroidx/fragment/app/i0;

    iget-object v1, v1, Landroidx/fragment/app/i0;->h:Landroid/content/Context;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->b(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method

.method public final c(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->c(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method

.method public final d(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->d(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method

.method public final e(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->e(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method

.method public final f(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->f(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method

.method public final g(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v1, v0, Landroidx/fragment/app/x0;->v:Landroidx/fragment/app/i0;

    iget-object v1, v1, Landroidx/fragment/app/i0;->h:Landroid/content/Context;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->g(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method

.method public final h(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->h(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method

.method public final i(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->i(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method

.method public final j(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->j(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method

.method public final k(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->k(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method

.method public final l(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->l(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method

.method public final m(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->m(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method

.method public final n(Z)V
    .locals 2

    iget-object v0, p0, Landroidx/fragment/app/l0;->b:Landroidx/fragment/app/x0;

    iget-object v0, v0, Landroidx/fragment/app/x0;->x:Landroidx/fragment/app/Fragment;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    iget-object v0, v0, Landroidx/fragment/app/x0;->n:Landroidx/fragment/app/l0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/l0;->n(Z)V

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/l0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    if-eqz p1, :cond_1

    throw p0

    :cond_1
    throw p0

    :cond_2
    return-void
.end method
