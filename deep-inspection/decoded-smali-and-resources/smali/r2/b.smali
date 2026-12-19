.class public Lr2/b;
.super Lf/p;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final l:Ljava/lang/Integer;

.field public final m:Landroidx/picker3/widget/SeslColorPicker;

.field public final n:Lr2/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lr2/a;I[IZ)V
    .locals 4

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x7f04029d

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v0, v0, Landroid/util/TypedValue;->data:I

    if-eqz v0, :cond_0

    const v0, 0x7f140401

    goto :goto_0

    :cond_0
    const v0, 0x7f1403fe

    :goto_0
    invoke-direct {p0, p1, v0}, Lf/p;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lr2/b;->l:Ljava/lang/Integer;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d0171

    invoke-virtual {v1, v2, p1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iget-object v1, p0, Lf/p;->k:Lf/n;

    iput-object p1, v1, Lf/n;->h:Landroid/view/View;

    const/4 v2, 0x0

    iput v2, v1, Lf/n;->i:I

    iput-boolean v2, v1, Lf/n;->j:Z

    const v1, 0x7f130324

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {p0, v2, v1, p0}, Lf/p;->f(ILjava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    const v1, 0x7f130323

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x2

    invoke-virtual {p0, v1, v0, p0}, Lf/p;->f(ILjava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {p0, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    iput-object p2, p0, Lr2/b;->n:Lr2/a;

    const p2, 0x7f0a04a9

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/picker3/widget/SeslColorPicker;

    iput-object p1, p0, Lr2/b;->m:Landroidx/picker3/widget/SeslColorPicker;

    invoke-virtual {p1}, Landroidx/picker3/widget/SeslColorPicker;->getRecentColorInfo()Landroidx/picker3/widget/n;

    move-result-object p2

    invoke-virtual {p2, p4}, Landroidx/picker3/widget/n;->a([I)V

    invoke-virtual {p1}, Landroidx/picker3/widget/SeslColorPicker;->getRecentColorInfo()Landroidx/picker3/widget/n;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    iput-object p4, p2, Landroidx/picker3/widget/n;->b:Ljava/lang/Integer;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lr2/b;->l:Ljava/lang/Integer;

    invoke-virtual {p1}, Landroidx/picker3/widget/SeslColorPicker;->h()V

    invoke-virtual {p1, p5}, Landroidx/picker3/widget/SeslColorPicker;->b(Z)V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Landroid/view/Window;->setSoftInputMode(I)V

    iget-object p1, p0, Lr2/b;->m:Landroidx/picker3/widget/SeslColorPicker;

    iget-object p2, p1, Landroidx/picker3/widget/SeslColorPicker;->j:Landroidx/picker/widget/c0;

    invoke-virtual {p2}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v0, p1, Landroidx/picker3/widget/SeslColorPicker;->F:Landroidx/picker3/widget/n;

    iput-object p2, v0, Landroidx/picker3/widget/n;->a:Ljava/lang/Integer;

    :cond_0
    iget-object p2, p0, Lr2/b;->n:Lr2/a;

    if-eqz p2, :cond_2

    iget-boolean v0, p1, Landroidx/picker3/widget/SeslColorPicker;->k:Z

    if-nez v0, :cond_1

    iget-object p0, p0, Lr2/b;->l:Ljava/lang/Integer;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-interface {p2, p0}, Lr2/a;->b(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroidx/picker3/widget/SeslColorPicker;->getRecentColorInfo()Landroidx/picker3/widget/n;

    move-result-object p0

    iget-object p0, p0, Landroidx/picker3/widget/n;->a:Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-interface {p2, p0}, Lr2/a;->b(I)V

    :cond_2
    :goto_0
    return-void
.end method
