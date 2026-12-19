.class public Lf/n0;
.super Landroidx/activity/j;
.source "SourceFile"

# interfaces
.implements Lf/s;


# instance fields
.field public i:Lf/l0;

.field public final j:Lf/m0;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 4

    const/4 v0, 0x1

    const v1, 0x7f0401a9

    if-nez p2, :cond_0

    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-virtual {v3, v1, v2, v0}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v2, v2, Landroid/util/TypedValue;->resourceId:I

    goto :goto_0

    :cond_0
    move v2, p2

    :goto_0
    invoke-direct {p0, p1, v2}, Landroidx/activity/j;-><init>(Landroid/content/Context;I)V

    new-instance v2, Lf/m0;

    invoke-direct {v2, p0}, Lf/m0;-><init>(Lf/n0;)V

    iput-object v2, p0, Lf/n0;->j:Lf/m0;

    invoke-virtual {p0}, Lf/n0;->c()Lf/w;

    move-result-object p0

    if-nez p2, :cond_1

    new-instance p2, Landroid/util/TypedValue;

    invoke-direct {p2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    invoke-virtual {p1, v1, p2, v0}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget p2, p2, Landroid/util/TypedValue;->resourceId:I

    :cond_1
    move-object p1, p0

    check-cast p1, Lf/l0;

    iput p2, p1, Lf/l0;->Z:I

    invoke-virtual {p0}, Lf/w;->f()V

    return-void
.end method


# virtual methods
.method public final addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    invoke-virtual {p0}, Lf/n0;->c()Lf/w;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lf/w;->a(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final c()Lf/w;
    .locals 3

    iget-object v0, p0, Lf/n0;->i:Lf/l0;

    if-nez v0, :cond_0

    sget-object v0, Lf/w;->e:Lf/s0;

    new-instance v0, Lf/l0;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-direct {v0, v1, v2, p0, p0}, Lf/l0;-><init>(Landroid/content/Context;Landroid/view/Window;Lf/s;Ljava/lang/Object;)V

    iput-object v0, p0, Lf/n0;->i:Lf/l0;

    :cond_0
    iget-object p0, p0, Lf/n0;->i:Lf/l0;

    return-object p0
.end method

.method final d(Landroid/view/KeyEvent;)Z
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Dialog;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public final dismiss()V
    .locals 0

    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    invoke-virtual {p0}, Lf/n0;->c()Lf/w;

    move-result-object p0

    invoke-virtual {p0}, Lf/w;->g()V

    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    iget-object p0, p0, Lf/n0;->j:Lf/m0;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lf/m0;->superDispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method public final findViewById(I)Landroid/view/View;
    .locals 0

    invoke-virtual {p0}, Lf/n0;->c()Lf/w;

    move-result-object p0

    check-cast p0, Lf/l0;

    invoke-virtual {p0}, Lf/l0;->z()V

    iget-object p0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {p0, p1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final invalidateOptionsMenu()V
    .locals 0

    invoke-virtual {p0}, Lf/n0;->c()Lf/w;

    move-result-object p0

    invoke-virtual {p0}, Lf/w;->d()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-virtual {p0}, Lf/n0;->c()Lf/w;

    move-result-object v0

    invoke-virtual {v0}, Lf/w;->c()V

    invoke-super {p0, p1}, Landroidx/activity/j;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lf/n0;->c()Lf/w;

    move-result-object p0

    invoke-virtual {p0}, Lf/w;->f()V

    return-void
.end method

.method public final onStop()V
    .locals 0

    invoke-super {p0}, Landroidx/activity/j;->onStop()V

    invoke-virtual {p0}, Lf/n0;->c()Lf/w;

    move-result-object p0

    invoke-virtual {p0}, Lf/w;->i()V

    return-void
.end method

.method public final onSupportActionModeFinished(Lj/c;)V
    .locals 0

    return-void
.end method

.method public final onSupportActionModeStarted(Lj/c;)V
    .locals 0

    return-void
.end method

.method public final onWindowStartingSupportActionMode(Lj/b;)Lj/c;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public setContentView(I)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lf/n0;->c()Lf/w;

    move-result-object p0

    invoke-virtual {p0, p1}, Lf/w;->m(I)V

    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .locals 0

    .line 2
    invoke-virtual {p0}, Lf/n0;->c()Lf/w;

    move-result-object p0

    invoke-virtual {p0, p1}, Lf/w;->n(Landroid/view/View;)V

    return-void
.end method

.method public setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 3
    invoke-virtual {p0}, Lf/n0;->c()Lf/w;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lf/w;->o(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final setTitle(I)V
    .locals 1

    .line 3
    invoke-super {p0, p1}, Landroid/app/Dialog;->setTitle(I)V

    .line 4
    invoke-virtual {p0}, Lf/n0;->c()Lf/w;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lf/w;->p(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 2
    invoke-virtual {p0}, Lf/n0;->c()Lf/w;

    move-result-object p0

    invoke-virtual {p0, p1}, Lf/w;->p(Ljava/lang/CharSequence;)V

    return-void
.end method
