.class public final Lk/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lk/z;
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public e:Landroid/content/Context;

.field public h:Landroid/view/LayoutInflater;

.field public i:Lk/l;

.field public j:Landroidx/appcompat/view/menu/ExpandedMenuView;

.field public k:Lk/y;

.field public l:Lk/g;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk/h;->e:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lk/h;->h:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public final b(Lk/l;Z)V
    .locals 0

    iget-object p0, p0, Lk/h;->k:Lk/y;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lk/y;->b(Lk/l;Z)V

    :cond_0
    return-void
.end method

.method public final c(Lk/n;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final d(Lk/f0;)Z
    .locals 5

    invoke-virtual {p1}, Lk/l;->hasVisibleItems()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    new-instance v0, Lk/m;

    invoke-direct {v0, p1}, Lk/m;-><init>(Lk/l;)V

    new-instance v1, Lf/o;

    iget-object v2, p1, Lk/l;->a:Landroid/content/Context;

    invoke-direct {v1, v2}, Lf/o;-><init>(Landroid/content/Context;)V

    new-instance v3, Lk/h;

    iget-object v4, v1, Lf/o;->h:Ljava/lang/Object;

    check-cast v4, Lf/k;

    iget-object v4, v4, Lf/k;->a:Landroid/content/Context;

    invoke-direct {v3, v4}, Lk/h;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lk/m;->i:Lk/h;

    iput-object v0, v3, Lk/h;->k:Lk/y;

    invoke-virtual {p1, v3, v2}, Lk/l;->b(Lk/z;Landroid/content/Context;)V

    iget-object v2, v0, Lk/m;->i:Lk/h;

    iget-object v3, v2, Lk/h;->l:Lk/g;

    if-nez v3, :cond_1

    new-instance v3, Lk/g;

    invoke-direct {v3, v2}, Lk/g;-><init>(Lk/h;)V

    iput-object v3, v2, Lk/h;->l:Lk/g;

    :cond_1
    iget-object v2, v2, Lk/h;->l:Lk/g;

    iget-object v3, v1, Lf/o;->h:Ljava/lang/Object;

    move-object v4, v3

    check-cast v4, Lf/k;

    iput-object v2, v4, Lf/k;->m:Landroid/widget/ListAdapter;

    iput-object v0, v4, Lf/k;->n:Landroid/content/DialogInterface$OnClickListener;

    iget-object v2, p1, Lk/l;->o:Landroid/view/View;

    if-eqz v2, :cond_2

    iput-object v2, v4, Lf/k;->e:Landroid/view/View;

    goto :goto_0

    :cond_2
    iget-object v2, p1, Lk/l;->n:Landroid/graphics/drawable/Drawable;

    move-object v4, v3

    check-cast v4, Lf/k;

    iput-object v2, v4, Lf/k;->c:Landroid/graphics/drawable/Drawable;

    iget-object v2, p1, Lk/l;->m:Ljava/lang/CharSequence;

    move-object v4, v3

    check-cast v4, Lf/k;

    iput-object v2, v4, Lf/k;->d:Ljava/lang/CharSequence;

    :goto_0
    check-cast v3, Lf/k;

    iput-object v0, v3, Lf/k;->k:Landroid/content/DialogInterface$OnKeyListener;

    invoke-virtual {v1}, Lf/o;->b()Lf/p;

    move-result-object v1

    iput-object v1, v0, Lk/m;->h:Lf/p;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v1, v0, Lk/m;->h:Lf/p;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, 0x3eb

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v3, 0x20000

    or-int/2addr v2, v3

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    iget-object v0, v0, Lk/m;->h:Lf/p;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    iget-object p0, p0, Lk/h;->k:Lk/y;

    if-eqz p0, :cond_3

    invoke-interface {p0, p1}, Lk/y;->g(Lk/l;)Z

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method public final e(Lk/n;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final f()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final g()V
    .locals 0

    iget-object p0, p0, Lk/h;->l:Lk/g;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lk/g;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public final i(Landroid/content/Context;Lk/l;)V
    .locals 1

    iget-object v0, p0, Lk/h;->e:Landroid/content/Context;

    if-eqz v0, :cond_0

    iput-object p1, p0, Lk/h;->e:Landroid/content/Context;

    iget-object v0, p0, Lk/h;->h:Landroid/view/LayoutInflater;

    if-nez v0, :cond_0

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lk/h;->h:Landroid/view/LayoutInflater;

    :cond_0
    iput-object p2, p0, Lk/h;->i:Lk/l;

    iget-object p0, p0, Lk/h;->l:Lk/g;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lk/g;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method

.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    iget-object p1, p0, Lk/h;->i:Lk/l;

    iget-object p2, p0, Lk/h;->l:Lk/g;

    invoke-virtual {p2, p3}, Lk/g;->b(I)Lk/n;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p0, p3}, Lk/l;->q(Landroid/view/MenuItem;Lk/z;I)Z

    return-void
.end method
