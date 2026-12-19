.class public final Landroidx/appcompat/widget/e0;
.super Landroidx/appcompat/widget/o1;
.source "SourceFile"


# instance fields
.field public final synthetic p:Landroidx/appcompat/widget/l0;

.field public final synthetic q:Landroidx/appcompat/widget/AppCompatSpinner;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/AppCompatSpinner;Landroid/view/View;Landroidx/appcompat/widget/l0;)V
    .locals 0

    iput-object p1, p0, Landroidx/appcompat/widget/e0;->q:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p3, p0, Landroidx/appcompat/widget/e0;->p:Landroidx/appcompat/widget/l0;

    invoke-direct {p0, p2}, Landroidx/appcompat/widget/o1;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final b()Lk/d0;
    .locals 0

    iget-object p0, p0, Landroidx/appcompat/widget/e0;->p:Landroidx/appcompat/widget/l0;

    return-object p0
.end method

.method public final c()Z
    .locals 2

    iget-object p0, p0, Landroidx/appcompat/widget/e0;->q:Landroidx/appcompat/widget/AppCompatSpinner;

    invoke-virtual {p0}, Landroidx/appcompat/widget/AppCompatSpinner;->getInternalPopup()Landroidx/appcompat/widget/n0;

    move-result-object v0

    invoke-interface {v0}, Landroidx/appcompat/widget/n0;->a()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Landroidx/appcompat/widget/g0;->b(Landroid/view/View;)I

    move-result v0

    invoke-static {p0}, Landroidx/appcompat/widget/g0;->a(Landroid/view/View;)I

    move-result v1

    iget-object p0, p0, Landroidx/appcompat/widget/AppCompatSpinner;->l:Landroidx/appcompat/widget/n0;

    invoke-interface {p0, v0, v1}, Landroidx/appcompat/widget/n0;->j(II)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
