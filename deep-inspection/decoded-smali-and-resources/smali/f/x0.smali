.class public final Lf/x0;
.super Lf/b;
.source "SourceFile"


# instance fields
.field public final a:Landroidx/appcompat/widget/s4;

.field public final b:Landroid/view/Window$Callback;

.field public final c:Lf/v0;

.field public d:Z

.field public e:Z

.field public f:Z

.field public final g:Ljava/util/ArrayList;

.field public final h:Landroidx/activity/e;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/Toolbar;Ljava/lang/CharSequence;Lf/f0;)V
    .locals 3

    invoke-direct {p0}, Lf/b;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lf/x0;->g:Ljava/util/ArrayList;

    new-instance v0, Landroidx/activity/e;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Landroidx/activity/e;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lf/x0;->h:Landroidx/activity/e;

    new-instance v0, Lf/v0;

    invoke-direct {v0, p0}, Lf/v0;-><init>(Lf/x0;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroidx/appcompat/widget/s4;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Landroidx/appcompat/widget/s4;-><init>(Landroidx/appcompat/widget/Toolbar;Z)V

    iput-object v1, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p3, p0, Lf/x0;->b:Landroid/view/Window$Callback;

    iput-object p3, v1, Landroidx/appcompat/widget/s4;->k:Landroid/view/Window$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/Toolbar;->setOnMenuItemClickListener(Landroidx/appcompat/widget/q4;)V

    iget-boolean p3, v1, Landroidx/appcompat/widget/s4;->g:Z

    if-nez p3, :cond_0

    iput-object p2, v1, Landroidx/appcompat/widget/s4;->h:Ljava/lang/CharSequence;

    iget p3, v1, Landroidx/appcompat/widget/s4;->b:I

    and-int/lit8 p3, p3, 0x8

    if-eqz p3, :cond_0

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    iget-boolean p3, v1, Landroidx/appcompat/widget/s4;->g:Z

    if-eqz p3, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-static {p1, p2}, Ly0/y0;->k(Landroid/view/View;Ljava/lang/CharSequence;)V

    :cond_0
    new-instance p1, Lf/v0;

    invoke-direct {p1, p0}, Lf/v0;-><init>(Lf/x0;)V

    iput-object p1, p0, Lf/x0;->c:Lf/v0;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 2

    iget-object p0, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    iget-object p0, p0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    iget-object p0, p0, Landroidx/appcompat/widget/ActionMenuView;->z:Landroidx/appcompat/widget/n;

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/appcompat/widget/n;->h()Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    move p0, v0

    :goto_0
    if-eqz p0, :cond_1

    move v0, v1

    :cond_1
    return v0
.end method

.method public final b()Z
    .locals 3

    iget-object p0, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    iget-object p0, p0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->S:Landroidx/appcompat/widget/o4;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    iget-object v2, p0, Landroidx/appcompat/widget/o4;->h:Lk/n;

    if-eqz v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz v2, :cond_3

    if-nez p0, :cond_1

    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    iget-object p0, p0, Landroidx/appcompat/widget/o4;->h:Lk/n;

    :goto_1
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lk/n;->collapseActionView()Z

    :cond_2
    return v0

    :cond_3
    return v1
.end method

.method public final c(Z)V
    .locals 1

    iget-boolean v0, p0, Lf/x0;->f:Z

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lf/x0;->f:Z

    iget-object p0, p0, Lf/x0;->g:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-gtz p1, :cond_1

    return-void

    :cond_1
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final d()I
    .locals 0

    iget-object p0, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    iget p0, p0, Landroidx/appcompat/widget/s4;->b:I

    return p0
.end method

.method public final e()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    invoke-virtual {p0}, Landroidx/appcompat/widget/s4;->a()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public final f()Z
    .locals 2

    iget-object v0, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    iget-object v1, v0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object p0, p0, Lf/x0;->h:Landroidx/activity/e;

    invoke-virtual {v1, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, v0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    sget-object v1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0, p0}, Ly0/k0;->m(Landroid/view/View;Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    return p0
.end method

.method public final g()V
    .locals 0

    return-void
.end method

.method public final h()V
    .locals 1

    iget-object v0, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    iget-object v0, v0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object p0, p0, Lf/x0;->h:Landroidx/activity/e;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final i(ILandroid/view/KeyEvent;)Z
    .locals 3

    invoke-virtual {p0}, Lf/x0;->y()Landroid/view/Menu;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    invoke-static {v1}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/KeyCharacterMap;->getKeyboardType()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    goto :goto_1

    :cond_1
    move v2, v0

    :goto_1
    invoke-interface {p0, v2}, Landroid/view/Menu;->setQwertyMode(Z)V

    invoke-interface {p0, p1, p2, v0}, Landroid/view/Menu;->performShortcut(ILandroid/view/KeyEvent;I)Z

    move-result p0

    return p0

    :cond_2
    return v0
.end method

.method public final j(Landroid/view/KeyEvent;)Z
    .locals 1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lf/x0;->k()Z

    :cond_0
    return v0
.end method

.method public final k()Z
    .locals 2

    iget-object p0, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    invoke-virtual {p0}, Landroidx/appcompat/widget/s4;->b()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-object p0, p0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    iget-object p0, p0, Landroidx/appcompat/widget/ActionMenuView;->z:Landroidx/appcompat/widget/n;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroidx/appcompat/widget/n;->l()Z

    move-result p0

    if-eqz p0, :cond_1

    move p0, v1

    goto :goto_0

    :cond_1
    move p0, v0

    :goto_0
    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v0

    :goto_1
    return v1
.end method

.method public final l(Landroid/graphics/drawable/ColorDrawable;)V
    .locals 1

    iget-object p0, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    iget-object p0, p0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-static {p0, p1}, Ly0/k0;->q(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final m(Z)V
    .locals 0

    return-void
.end method

.method public final n(Z)V
    .locals 0

    const/4 p1, 0x4

    invoke-virtual {p0, p1, p1}, Lf/x0;->p(II)V

    return-void
.end method

.method public final o()V
    .locals 2

    const/16 v0, 0xc

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lf/x0;->p(II)V

    return-void
.end method

.method public final p(II)V
    .locals 1

    iget-object p0, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    iget v0, p0, Landroidx/appcompat/widget/s4;->b:I

    and-int/2addr p1, p2

    not-int p2, p2

    and-int/2addr p2, v0

    or-int/2addr p1, p2

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/s4;->c(I)V

    return-void
.end method

.method public final q()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lf/x0;->p(II)V

    return-void
.end method

.method public final r(Z)V
    .locals 1

    const/16 v0, 0x8

    if-eqz p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1, v0}, Lf/x0;->p(II)V

    return-void
.end method

.method public final s(Z)V
    .locals 0

    return-void
.end method

.method public final t(Landroid/graphics/drawable/ColorDrawable;)V
    .locals 0

    return-void
.end method

.method public final u(I)V
    .locals 1

    iget-object p0, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/appcompat/widget/s4;->a()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/widget/s4;->g:Z

    iput-object p1, p0, Landroidx/appcompat/widget/s4;->h:Ljava/lang/CharSequence;

    iget v0, p0, Landroidx/appcompat/widget/s4;->b:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    iget-boolean p0, p0, Landroidx/appcompat/widget/s4;->g:Z

    if-eqz p0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, p1}, Ly0/y0;->k(Landroid/view/View;Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public final v(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    iget-object p0, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    iput-boolean v0, p0, Landroidx/appcompat/widget/s4;->g:Z

    iput-object p1, p0, Landroidx/appcompat/widget/s4;->h:Ljava/lang/CharSequence;

    iget v0, p0, Landroidx/appcompat/widget/s4;->b:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    iget-boolean p0, p0, Landroidx/appcompat/widget/s4;->g:Z

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, p1}, Ly0/y0;->k(Landroid/view/View;Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public final w(Ljava/lang/CharSequence;)V
    .locals 1

    iget-object p0, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    iget-boolean v0, p0, Landroidx/appcompat/widget/s4;->g:Z

    if-nez v0, :cond_0

    iput-object p1, p0, Landroidx/appcompat/widget/s4;->h:Ljava/lang/CharSequence;

    iget v0, p0, Landroidx/appcompat/widget/s4;->b:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    iget-boolean p0, p0, Landroidx/appcompat/widget/s4;->g:Z

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, p1}, Ly0/y0;->k(Landroid/view/View;Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public final y()Landroid/view/Menu;
    .locals 5

    iget-boolean v0, p0, Lf/x0;->e:Z

    iget-object v1, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    if-nez v0, :cond_1

    new-instance v0, Lf/w0;

    invoke-direct {v0, p0}, Lf/w0;-><init>(Lf/x0;)V

    new-instance v2, Lf/u0;

    const/4 v3, 0x1

    invoke-direct {v2, v3, p0}, Lf/u0;-><init>(ILjava/lang/Object;)V

    iget-object v4, v1, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iput-object v0, v4, Landroidx/appcompat/widget/Toolbar;->T:Lk/y;

    iput-object v2, v4, Landroidx/appcompat/widget/Toolbar;->U:Lk/j;

    iget-object v4, v4, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v4, :cond_0

    iput-object v0, v4, Landroidx/appcompat/widget/ActionMenuView;->A:Lk/y;

    iput-object v2, v4, Landroidx/appcompat/widget/ActionMenuView;->B:Lk/j;

    :cond_0
    iput-boolean v3, p0, Lf/x0;->e:Z

    :cond_1
    iget-object p0, v1, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0}, Landroidx/appcompat/widget/Toolbar;->getMenu()Landroid/view/Menu;

    move-result-object p0

    return-object p0
.end method
