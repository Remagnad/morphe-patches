.class public final Landroidx/appcompat/widget/p0;
.super Lgi/k;
.source "SourceFile"


# instance fields
.field public final synthetic q:I

.field public final synthetic r:I

.field public final synthetic s:Ljava/lang/ref/WeakReference;

.field public final synthetic t:Landroidx/appcompat/widget/v0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/v0;IILjava/lang/ref/WeakReference;)V
    .locals 0

    iput-object p1, p0, Landroidx/appcompat/widget/p0;->t:Landroidx/appcompat/widget/v0;

    iput p2, p0, Landroidx/appcompat/widget/p0;->q:I

    iput p3, p0, Landroidx/appcompat/widget/p0;->r:I

    iput-object p4, p0, Landroidx/appcompat/widget/p0;->s:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Lgi/k;-><init>()V

    return-void
.end method


# virtual methods
.method public final J(I)V
    .locals 0

    return-void
.end method

.method public final K(Landroid/graphics/Typeface;)V
    .locals 3

    const/4 v0, -0x1

    iget v1, p0, Landroidx/appcompat/widget/p0;->q:I

    if-eq v1, v0, :cond_1

    iget v0, p0, Landroidx/appcompat/widget/p0;->r:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {p1, v1, v0}, Landroidx/appcompat/widget/u0;->a(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p1

    :cond_1
    iget-object v0, p0, Landroidx/appcompat/widget/p0;->t:Landroidx/appcompat/widget/v0;

    iget-boolean v1, v0, Landroidx/appcompat/widget/v0;->m:Z

    if-eqz v1, :cond_3

    iput-object p1, v0, Landroidx/appcompat/widget/v0;->l:Landroid/graphics/Typeface;

    iget-object p0, p0, Landroidx/appcompat/widget/p0;->s:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    if-eqz p0, :cond_3

    sget-object v1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p0}, Ly0/n0;->b(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget v1, v0, Landroidx/appcompat/widget/v0;->j:I

    new-instance v2, Landroidx/appcompat/widget/q0;

    invoke-direct {v2, v0, p0, p1, v1}, Landroidx/appcompat/widget/q0;-><init>(Landroidx/appcompat/widget/v0;Landroid/widget/TextView;Landroid/graphics/Typeface;I)V

    invoke-virtual {p0, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    :cond_2
    iget v0, v0, Landroidx/appcompat/widget/v0;->j:I

    invoke-virtual {p0, p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_3
    :goto_1
    return-void
.end method
