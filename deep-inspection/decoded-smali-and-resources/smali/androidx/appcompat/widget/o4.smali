.class public final Landroidx/appcompat/widget/o4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lk/z;


# instance fields
.field public e:Lk/l;

.field public h:Lk/n;

.field public final synthetic i:Landroidx/appcompat/widget/Toolbar;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/Toolbar;)V
    .locals 0

    iput-object p1, p0, Landroidx/appcompat/widget/o4;->i:Landroidx/appcompat/widget/Toolbar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Lk/l;Z)V
    .locals 0

    return-void
.end method

.method public final c(Lk/n;)Z
    .locals 4

    iget-object v0, p0, Landroidx/appcompat/widget/o4;->i:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroidx/appcompat/widget/Toolbar;->c()V

    iget-object v1, v0, Landroidx/appcompat/widget/Toolbar;->n:Landroidx/appcompat/widget/AppCompatImageButton;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eq v1, v0, :cond_1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v2, v0, Landroidx/appcompat/widget/Toolbar;->n:Landroidx/appcompat/widget/AppCompatImageButton;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    iget-object v1, v0, Landroidx/appcompat/widget/Toolbar;->n:Landroidx/appcompat/widget/AppCompatImageButton;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_1
    invoke-virtual {p1}, Lk/n;->getActionView()Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Landroidx/appcompat/widget/Toolbar;->o:Landroid/view/View;

    iput-object p1, p0, Landroidx/appcompat/widget/o4;->h:Lk/n;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const/4 v1, 0x2

    if-eq p0, v0, :cond_3

    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2

    check-cast p0, Landroid/view/ViewGroup;

    iget-object v2, v0, Landroidx/appcompat/widget/Toolbar;->o:Landroid/view/View;

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2
    new-instance p0, Landroidx/appcompat/widget/p4;

    invoke-direct {p0}, Landroidx/appcompat/widget/p4;-><init>()V

    iget v2, v0, Landroidx/appcompat/widget/Toolbar;->t:I

    and-int/lit8 v2, v2, 0x70

    const v3, 0x800003

    or-int/2addr v2, v3

    iput v2, p0, Lf/a;->a:I

    iput v1, p0, Landroidx/appcompat/widget/p4;->b:I

    iget-object v2, v0, Landroidx/appcompat/widget/Toolbar;->o:Landroid/view/View;

    invoke-virtual {v2, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p0, v0, Landroidx/appcompat/widget/Toolbar;->o:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_3
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    :cond_4
    :goto_0
    add-int/lit8 p0, p0, -0x1

    if-ltz p0, :cond_5

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/widget/p4;

    iget v3, v3, Landroidx/appcompat/widget/p4;->b:I

    if-eq v3, v1, :cond_4

    iget-object v3, v0, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eq v2, v3, :cond_4

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeViewAt(I)V

    iget-object v3, v0, Landroidx/appcompat/widget/Toolbar;->K:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    const/4 p0, 0x1

    iput-boolean p0, p1, Lk/n;->C:Z

    iget-object p1, p1, Lk/n;->n:Lk/l;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lk/l;->p(Z)V

    iget-object p1, v0, Landroidx/appcompat/widget/Toolbar;->o:Landroid/view/View;

    instance-of v1, p1, Lj/d;

    if-eqz v1, :cond_6

    check-cast p1, Lj/d;

    invoke-interface {p1}, Lj/d;->b()V

    :cond_6
    invoke-virtual {v0}, Landroidx/appcompat/widget/Toolbar;->r()V

    return p0
.end method

.method public final d(Lk/f0;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final e(Lk/n;)Z
    .locals 5

    iget-object v0, p0, Landroidx/appcompat/widget/o4;->i:Landroidx/appcompat/widget/Toolbar;

    iget-object v1, v0, Landroidx/appcompat/widget/Toolbar;->o:Landroid/view/View;

    instance-of v2, v1, Lj/d;

    if-eqz v2, :cond_0

    check-cast v1, Lj/d;

    invoke-interface {v1}, Lj/d;->e()V

    :cond_0
    iget-object v1, v0, Landroidx/appcompat/widget/Toolbar;->o:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v1, v0, Landroidx/appcompat/widget/Toolbar;->n:Landroidx/appcompat/widget/AppCompatImageButton;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const/4 v1, 0x0

    iput-object v1, v0, Landroidx/appcompat/widget/Toolbar;->o:Landroid/view/View;

    iget-object v2, v0, Landroidx/appcompat/widget/Toolbar;->K:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_0
    add-int/lit8 v3, v3, -0x1

    if-ltz v3, :cond_1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iput-object v1, p0, Landroidx/appcompat/widget/o4;->h:Lk/n;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    const/4 p0, 0x0

    iput-boolean p0, p1, Lk/n;->C:Z

    iget-object p1, p1, Lk/n;->n:Lk/l;

    invoke-virtual {p1, p0}, Lk/l;->p(Z)V

    invoke-virtual {v0}, Landroidx/appcompat/widget/Toolbar;->r()V

    const/4 p0, 0x1

    return p0
.end method

.method public final f()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final g()V
    .locals 5

    iget-object v0, p0, Landroidx/appcompat/widget/o4;->h:Lk/n;

    if-eqz v0, :cond_2

    iget-object v0, p0, Landroidx/appcompat/widget/o4;->e:Lk/l;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lk/l;->size()I

    move-result v0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    iget-object v3, p0, Landroidx/appcompat/widget/o4;->e:Lk/l;

    invoke-virtual {v3, v2}, Lk/l;->getItem(I)Landroid/view/MenuItem;

    move-result-object v3

    iget-object v4, p0, Landroidx/appcompat/widget/o4;->h:Lk/n;

    if-ne v3, v4, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-nez v1, :cond_2

    iget-object v0, p0, Landroidx/appcompat/widget/o4;->h:Lk/n;

    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/o4;->e(Lk/n;)Z

    :cond_2
    return-void
.end method

.method public final i(Landroid/content/Context;Lk/l;)V
    .locals 1

    iget-object p1, p0, Landroidx/appcompat/widget/o4;->e:Lk/l;

    if-eqz p1, :cond_0

    iget-object v0, p0, Landroidx/appcompat/widget/o4;->h:Lk/n;

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Lk/l;->d(Lk/n;)Z

    :cond_0
    iput-object p2, p0, Landroidx/appcompat/widget/o4;->e:Lk/l;

    return-void
.end method
