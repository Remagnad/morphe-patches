.class public final Lk/e0;
.super Lk/u;
.source "SourceFile"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public A:Z

.field public B:I

.field public C:I

.field public D:Z

.field public final h:Landroid/content/Context;

.field public final i:Lk/l;

.field public final j:Lk/i;

.field public final k:Z

.field public final l:I

.field public final m:I

.field public final n:I

.field public final o:Landroidx/appcompat/widget/c2;

.field public final p:Z

.field public q:Landroidx/appcompat/widget/l1;

.field public r:Z

.field public final s:Lk/e;

.field public final t:Lk/f;

.field public u:Landroid/widget/PopupWindow$OnDismissListener;

.field public v:Landroid/view/View;

.field public w:Landroid/view/View;

.field public x:Lk/y;

.field public y:Landroid/view/ViewTreeObserver;

.field public z:Z


# direct methods
.method public constructor <init>(IILandroid/content/Context;Landroid/view/View;Lk/l;Z)V
    .locals 5

    invoke-direct {p0}, Lk/u;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lk/e0;->p:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lk/e0;->q:Landroidx/appcompat/widget/l1;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lk/e0;->r:Z

    new-instance v2, Lk/e;

    invoke-direct {v2, v1, p0}, Lk/e;-><init>(ILjava/lang/Object;)V

    iput-object v2, p0, Lk/e0;->s:Lk/e;

    new-instance v2, Lk/f;

    invoke-direct {v2, v1, p0}, Lk/f;-><init>(ILjava/lang/Object;)V

    iput-object v2, p0, Lk/e0;->t:Lk/f;

    iput v0, p0, Lk/e0;->C:I

    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    const v4, 0x10104a9

    invoke-virtual {v3, v4, v2, v0}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v3, v2, Landroid/util/TypedValue;->data:I

    if-eqz v3, :cond_0

    new-instance v3, Lj/f;

    iget v2, v2, Landroid/util/TypedValue;->data:I

    invoke-direct {v3, p3, v2}, Lj/f;-><init>(Landroid/content/Context;I)V

    iput-object v3, p0, Lk/e0;->h:Landroid/content/Context;

    goto :goto_0

    :cond_0
    iput-object p3, p0, Lk/e0;->h:Landroid/content/Context;

    :goto_0
    iput-object p5, p0, Lk/e0;->i:Lk/l;

    instance-of v2, p5, Lk/f0;

    iput-boolean v2, p0, Lk/e0;->p:Z

    iput-boolean p6, p0, Lk/e0;->k:Z

    invoke-static {p3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p6

    invoke-virtual {p5}, Lk/l;->size()I

    move-result v2

    move v3, v0

    :goto_1
    if-ge v3, v2, :cond_3

    iget-object v4, p0, Lk/e0;->i:Lk/l;

    invoke-virtual {v4, v3}, Lk/l;->getItem(I)Landroid/view/MenuItem;

    move-result-object v4

    check-cast v4, Lk/n;

    iget v4, v4, Lk/n;->x:I

    and-int/lit8 v4, v4, 0x4

    if-eqz v4, :cond_1

    move v4, v1

    goto :goto_2

    :cond_1
    move v4, v0

    :goto_2
    if-eqz v4, :cond_2

    move v0, v1

    goto :goto_3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    :goto_3
    if-eqz v0, :cond_4

    new-instance v0, Lk/i;

    iget-boolean v1, p0, Lk/e0;->k:Z

    const v2, 0x7f0d018f

    invoke-direct {v0, p5, p6, v1, v2}, Lk/i;-><init>(Lk/l;Landroid/view/LayoutInflater;ZI)V

    iput-object v0, p0, Lk/e0;->j:Lk/i;

    goto :goto_4

    :cond_4
    new-instance v0, Lk/i;

    iget-boolean v1, p0, Lk/e0;->k:Z

    const v2, 0x7f0d018e

    invoke-direct {v0, p5, p6, v1, v2}, Lk/i;-><init>(Lk/l;Landroid/view/LayoutInflater;ZI)V

    iput-object v0, p0, Lk/e0;->j:Lk/i;

    :goto_4
    iput p1, p0, Lk/e0;->m:I

    iput p2, p0, Lk/e0;->n:I

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p6

    iget-object v0, p0, Lk/e0;->h:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07087a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p6

    iget p6, p6, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p6, v0

    iput p6, p0, Lk/e0;->l:I

    iput-object p4, p0, Lk/e0;->v:Landroid/view/View;

    new-instance p4, Landroidx/appcompat/widget/c2;

    iget-object p6, p0, Lk/e0;->h:Landroid/content/Context;

    invoke-direct {p4, p6, p1, p2}, Landroidx/appcompat/widget/c2;-><init>(Landroid/content/Context;II)V

    iput-object p4, p0, Lk/e0;->o:Landroidx/appcompat/widget/c2;

    iget-boolean p1, p0, Lk/e0;->k:Z

    iput-boolean p1, p4, Landroidx/appcompat/widget/y1;->E:Z

    invoke-virtual {p5, p0, p3}, Lk/l;->b(Lk/z;Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    iget-boolean v0, p0, Lk/e0;->z:Z

    if-nez v0, :cond_0

    iget-object p0, p0, Lk/e0;->o:Landroidx/appcompat/widget/c2;

    invoke-virtual {p0}, Landroidx/appcompat/widget/y1;->a()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final b(Lk/l;Z)V
    .locals 1

    iget-object v0, p0, Lk/e0;->i:Lk/l;

    if-eq p1, v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lk/e0;->dismiss()V

    iget-object p0, p0, Lk/e0;->x:Lk/y;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1, p2}, Lk/y;->b(Lk/l;Z)V

    :cond_1
    return-void
.end method

.method public final d(Lk/f0;)Z
    .locals 9

    invoke-virtual {p1}, Lk/l;->hasVisibleItems()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    new-instance v0, Lk/x;

    iget-object v5, p0, Lk/e0;->h:Landroid/content/Context;

    iget-object v6, p0, Lk/e0;->w:Landroid/view/View;

    iget-boolean v8, p0, Lk/e0;->k:Z

    iget v3, p0, Lk/e0;->m:I

    iget v4, p0, Lk/e0;->n:I

    move-object v2, v0

    move-object v7, p1

    invoke-direct/range {v2 .. v8}, Lk/x;-><init>(IILandroid/content/Context;Landroid/view/View;Lk/l;Z)V

    iget-object v2, p0, Lk/e0;->x:Lk/y;

    iput-object v2, v0, Lk/x;->i:Lk/y;

    iget-object v3, v0, Lk/x;->j:Lk/e0;

    if-eqz v3, :cond_0

    iput-object v2, v3, Lk/e0;->x:Lk/y;

    :cond_0
    invoke-static {p1}, Lk/u;->k(Lk/l;)Z

    move-result v2

    iput-boolean v2, v0, Lk/x;->h:Z

    iget-object v3, v0, Lk/x;->j:Lk/e0;

    if-eqz v3, :cond_1

    iget-object v3, v3, Lk/e0;->j:Lk/i;

    iput-boolean v2, v3, Lk/i;->k:Z

    :cond_1
    iget-object v2, p0, Lk/e0;->u:Landroid/widget/PopupWindow$OnDismissListener;

    iput-object v2, v0, Lk/x;->k:Landroid/widget/PopupWindow$OnDismissListener;

    const/4 v2, 0x0

    iput-object v2, p0, Lk/e0;->u:Landroid/widget/PopupWindow$OnDismissListener;

    iget-object v3, p0, Lk/e0;->i:Lk/l;

    invoke-virtual {v3}, Lk/l;->size()I

    move-result v4

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_3

    invoke-virtual {v3, v5}, Lk/l;->getItem(I)Landroid/view/MenuItem;

    move-result-object v6

    invoke-interface {v6}, Landroid/view/MenuItem;->hasSubMenu()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Landroid/view/MenuItem;->getSubMenu()Landroid/view/SubMenu;

    move-result-object v7

    if-ne p1, v7, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    move-object v6, v2

    :goto_1
    iget-object v4, p0, Lk/e0;->j:Lk/i;

    invoke-virtual {v4}, Lk/i;->getCount()I

    move-result v5

    move v7, v1

    :goto_2
    if-ge v7, v5, :cond_5

    invoke-virtual {v4, v7}, Lk/i;->b(I)Lk/n;

    move-result-object v8

    if-ne v6, v8, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_5
    const/4 v7, -0x1

    :goto_3
    iget-object v4, p0, Lk/e0;->q:Landroidx/appcompat/widget/l1;

    if-eqz v4, :cond_7

    invoke-virtual {v4}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v2

    sub-int/2addr v7, v2

    if-ltz v7, :cond_6

    iget-object v2, p0, Lk/e0;->q:Landroidx/appcompat/widget/l1;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    :cond_6
    iget-object v2, p0, Lk/e0;->q:Landroidx/appcompat/widget/l1;

    invoke-virtual {v2, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    :cond_7
    if-eqz v2, :cond_8

    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    :cond_8
    iget v2, p0, Lk/e0;->C:I

    iput v2, v0, Lk/x;->g:I

    invoke-virtual {v3, v1}, Lk/l;->c(Z)V

    invoke-virtual {v0, v1, v1}, Lk/x;->e(II)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object p0, p0, Lk/e0;->x:Lk/y;

    if-eqz p0, :cond_9

    invoke-interface {p0, p1}, Lk/y;->g(Lk/l;)Z

    :cond_9
    const/4 p0, 0x1

    return p0

    :cond_a
    return v1
.end method

.method public final dismiss()V
    .locals 1

    invoke-virtual {p0}, Lk/e0;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lk/e0;->o:Landroidx/appcompat/widget/c2;

    invoke-virtual {p0}, Landroidx/appcompat/widget/y1;->dismiss()V

    :cond_0
    return-void
.end method

.method public final f()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final g()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lk/e0;->A:Z

    iget-object p0, p0, Lk/e0;->j:Lk/i;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lk/i;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public final h()Landroidx/appcompat/widget/l1;
    .locals 0

    iget-object p0, p0, Lk/e0;->o:Landroidx/appcompat/widget/c2;

    iget-object p0, p0, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    return-object p0
.end method

.method public final onDismiss()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lk/e0;->z:Z

    iget-object v1, p0, Lk/e0;->i:Lk/l;

    invoke-virtual {v1, v0}, Lk/l;->c(Z)V

    iget-object v0, p0, Lk/e0;->y:Landroid/view/ViewTreeObserver;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lk/e0;->w:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iput-object v0, p0, Lk/e0;->y:Landroid/view/ViewTreeObserver;

    :cond_0
    iget-object v0, p0, Lk/e0;->y:Landroid/view/ViewTreeObserver;

    iget-object v1, p0, Lk/e0;->s:Lk/e;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lk/e0;->y:Landroid/view/ViewTreeObserver;

    :cond_1
    iget-object v0, p0, Lk/e0;->w:Landroid/view/View;

    iget-object v1, p0, Lk/e0;->t:Lk/f;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p0, p0, Lk/e0;->u:Landroid/widget/PopupWindow$OnDismissListener;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Landroid/widget/PopupWindow$OnDismissListener;->onDismiss()V

    :cond_2
    return-void
.end method

.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    const/16 p1, 0x52

    if-ne p2, p1, :cond_0

    invoke-virtual {p0}, Lk/e0;->dismiss()V

    return p3

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
