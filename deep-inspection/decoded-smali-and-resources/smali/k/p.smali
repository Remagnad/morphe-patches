.class public final Lk/p;
.super Lk/o;
.source "SourceFile"

# interfaces
.implements Landroid/view/ActionProvider$VisibilityListener;


# instance fields
.field public c:Lj4/c;


# direct methods
.method public constructor <init>(Lk/t;Landroid/view/ActionProvider;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lk/o;-><init>(Lk/t;Landroid/view/ActionProvider;)V

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 0

    iget-object p0, p0, Lk/o;->a:Landroid/view/ActionProvider;

    invoke-virtual {p0}, Landroid/view/ActionProvider;->isVisible()Z

    move-result p0

    return p0
.end method

.method public final b(Landroid/view/MenuItem;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lk/o;->a:Landroid/view/ActionProvider;

    invoke-virtual {p0, p1}, Landroid/view/ActionProvider;->onCreateActionView(Landroid/view/MenuItem;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final c()Z
    .locals 0

    iget-object p0, p0, Lk/o;->a:Landroid/view/ActionProvider;

    invoke-virtual {p0}, Landroid/view/ActionProvider;->overridesItemVisibility()Z

    move-result p0

    return p0
.end method

.method public final d(Lj4/c;)V
    .locals 0

    iput-object p1, p0, Lk/p;->c:Lj4/c;

    iget-object p1, p0, Lk/o;->a:Landroid/view/ActionProvider;

    invoke-virtual {p1, p0}, Landroid/view/ActionProvider;->setVisibilityListener(Landroid/view/ActionProvider$VisibilityListener;)V

    return-void
.end method

.method public final onActionProviderVisibilityChanged(Z)V
    .locals 0

    iget-object p0, p0, Lk/p;->c:Lj4/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Lk/n;

    iget-object p0, p0, Lk/n;->n:Lk/l;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lk/l;->h:Z

    invoke-virtual {p0, p1}, Lk/l;->p(Z)V

    :cond_0
    return-void
.end method
