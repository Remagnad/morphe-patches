.class public final Landroidx/appcompat/widget/f2;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lk/l;

.field public final b:Landroid/view/View;

.field public final c:Lk/x;

.field public d:Landroidx/appcompat/widget/e2;

.field public e:Landroidx/appcompat/widget/d2;

.field public f:I

.field public g:I


# direct methods
.method public constructor <init>(Landroid/view/ContextThemeWrapper;Landroid/view/View;I)V
    .locals 8

    const v1, 0x7f040415

    const/4 v2, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Landroidx/appcompat/widget/f2;->f:I

    iput v0, p0, Landroidx/appcompat/widget/f2;->g:I

    iput-object p2, p0, Landroidx/appcompat/widget/f2;->b:Landroid/view/View;

    new-instance v5, Lk/l;

    invoke-direct {v5, p1}, Lk/l;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Landroidx/appcompat/widget/f2;->a:Lk/l;

    new-instance v0, Lf/u0;

    const/4 v3, 0x6

    invoke-direct {v0, v3, p0}, Lf/u0;-><init>(ILjava/lang/Object;)V

    iput-object v0, v5, Lk/l;->e:Lk/j;

    new-instance v7, Lk/x;

    const/4 v6, 0x0

    move-object v0, v7

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v6}, Lk/x;-><init>(IILandroid/content/Context;Landroid/view/View;Lk/l;Z)V

    iput-object v7, p0, Landroidx/appcompat/widget/f2;->c:Lk/x;

    const/4 p1, 0x1

    iput-boolean p1, v7, Lk/x;->c:Z

    iput p3, v7, Lk/x;->g:I

    new-instance p2, Lk/v;

    invoke-direct {p2, p1, p0}, Lk/v;-><init>(ILjava/lang/Object;)V

    iput-object p2, v7, Lk/x;->k:Landroid/widget/PopupWindow$OnDismissListener;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-object p0, p0, Landroidx/appcompat/widget/f2;->c:Lk/x;

    invoke-virtual {p0}, Lk/x;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lk/x;->j:Lk/e0;

    invoke-virtual {p0}, Lk/e0;->dismiss()V

    :cond_0
    return-void
.end method

.method public final b()Z
    .locals 0

    iget-object p0, p0, Landroidx/appcompat/widget/f2;->c:Lk/x;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lk/x;->b()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final c(II)V
    .locals 2

    iget-object v0, p0, Landroidx/appcompat/widget/f2;->b:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    neg-int p1, p1

    iput p1, p0, Landroidx/appcompat/widget/f2;->f:I

    goto :goto_0

    :cond_0
    iput p1, p0, Landroidx/appcompat/widget/f2;->f:I

    :goto_0
    iput p2, p0, Landroidx/appcompat/widget/f2;->g:I

    return-void
.end method

.method public final d()V
    .locals 2

    iget-object v0, p0, Landroidx/appcompat/widget/f2;->c:Lk/x;

    iget v1, p0, Landroidx/appcompat/widget/f2;->f:I

    iget p0, p0, Landroidx/appcompat/widget/f2;->g:I

    invoke-virtual {v0, v1, p0}, Lk/x;->e(II)Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "MenuPopupHelper cannot be used without an anchor"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
