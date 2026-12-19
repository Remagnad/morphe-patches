.class public final Lf/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz0/u;


# instance fields
.field public e:I

.field public h:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    new-array v0, v0, [I

    .line 6
    iput-object v0, p0, Lf/o;->h:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lf/o;->h:Ljava/lang/Object;

    iput p1, p0, Lf/o;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILqe/k;)V
    .locals 1

    const-string v0, "swipeAnimator"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lf/o;->e:I

    iput-object p2, p0, Lf/o;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(I[Lv0/h;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput p1, p0, Lf/o;->e:I

    .line 14
    iput-object p2, p0, Lf/o;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 7
    invoke-static {p1, v0}, Lf/p;->e(Landroid/content/Context;I)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lf/o;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 3

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Lf/k;

    new-instance v1, Landroid/view/ContextThemeWrapper;

    .line 10
    invoke-static {p1, p2}, Lf/p;->e(Landroid/content/Context;I)I

    move-result v2

    invoke-direct {v1, p1, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {v0, v1}, Lf/k;-><init>(Landroid/view/ContextThemeWrapper;)V

    iput-object v0, p0, Lf/o;->h:Ljava/lang/Object;

    .line 11
    iput p2, p0, Lf/o;->e:I

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/ui/common/parser/a;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static e(Landroid/view/View;Lqe/m;)V
    .locals 1

    const-string v0, "touchController"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    check-cast p1, Lqe/p;

    iget-object p1, p1, Lqe/p;->m:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->y:I

    int-to-float p1, p1

    int-to-float v0, v0

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x1

    int-to-float v0, v0

    sub-float/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)Z
    .locals 0

    iget-object p1, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    iget p0, p0, Lf/o;->e:I

    invoke-virtual {p1, p0}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->D(I)V

    const/4 p0, 0x1

    return p0
.end method

.method public final b()Lf/p;
    .locals 14

    new-instance v0, Lf/p;

    iget-object v1, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast v1, Lf/k;

    iget-object v1, v1, Lf/k;->a:Landroid/content/Context;

    iget v2, p0, Lf/o;->e:I

    invoke-direct {v0, v1, v2}, Lf/p;-><init>(Landroid/content/Context;I)V

    iget-object v1, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast v1, Lf/k;

    iget-object v2, v1, Lf/k;->e:Landroid/view/View;

    iget-object v8, v0, Lf/p;->k:Lf/n;

    const/4 v9, 0x0

    if-eqz v2, :cond_0

    iput-object v2, v8, Lf/n;->C:Landroid/view/View;

    goto :goto_0

    :cond_0
    iget-object v2, v1, Lf/k;->d:Ljava/lang/CharSequence;

    if-eqz v2, :cond_1

    iput-object v2, v8, Lf/n;->e:Ljava/lang/CharSequence;

    iget-object v3, v8, Lf/n;->A:Landroid/widget/TextView;

    if-eqz v3, :cond_1

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    iget-object v2, v1, Lf/k;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_2

    iput-object v2, v8, Lf/n;->y:Landroid/graphics/drawable/Drawable;

    iput v9, v8, Lf/n;->x:I

    iget-object v3, v8, Lf/n;->z:Landroid/widget/ImageView;

    if-eqz v3, :cond_2

    invoke-virtual {v3, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v3, v8, Lf/n;->z:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    :goto_0
    iget-object v2, v1, Lf/k;->f:Ljava/lang/CharSequence;

    if-eqz v2, :cond_3

    iput-object v2, v8, Lf/n;->f:Ljava/lang/CharSequence;

    iget-object v3, v8, Lf/n;->B:Landroid/widget/TextView;

    if-eqz v3, :cond_3

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    iget-object v2, v1, Lf/k;->g:Ljava/lang/CharSequence;

    if-nez v2, :cond_4

    goto :goto_1

    :cond_4
    const/4 v3, -0x1

    iget-object v4, v1, Lf/k;->h:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v8, v3, v2, v4}, Lf/n;->f(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    :goto_1
    iget-object v2, v1, Lf/k;->i:Ljava/lang/CharSequence;

    if-nez v2, :cond_5

    goto :goto_2

    :cond_5
    const/4 v3, -0x2

    iget-object v4, v1, Lf/k;->j:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {v8, v3, v2, v4}, Lf/n;->f(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    :goto_2
    iget-object v2, v1, Lf/k;->l:[Ljava/lang/CharSequence;

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-nez v2, :cond_6

    iget-object v2, v1, Lf/k;->m:Landroid/widget/ListAdapter;

    if-eqz v2, :cond_e

    :cond_6
    iget v2, v8, Lf/n;->G:I

    iget-object v3, v1, Lf/k;->b:Landroid/view/LayoutInflater;

    invoke-virtual {v3, v2, v11}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Landroidx/appcompat/app/AlertController$RecycleListView;

    iget-boolean v2, v1, Lf/k;->q:Z

    if-eqz v2, :cond_7

    new-instance v13, Lf/h;

    iget-object v4, v1, Lf/k;->a:Landroid/content/Context;

    iget v5, v8, Lf/n;->H:I

    iget-object v6, v1, Lf/k;->l:[Ljava/lang/CharSequence;

    move-object v2, v13

    move-object v3, v1

    move-object v7, v12

    invoke-direct/range {v2 .. v7}, Lf/h;-><init>(Lf/k;Landroid/content/Context;I[Ljava/lang/CharSequence;Landroidx/appcompat/app/AlertController$RecycleListView;)V

    goto :goto_4

    :cond_7
    iget-boolean v2, v1, Lf/k;->r:Z

    if-eqz v2, :cond_8

    iget v2, v8, Lf/n;->I:I

    goto :goto_3

    :cond_8
    iget v2, v8, Lf/n;->J:I

    :goto_3
    iget-object v13, v1, Lf/k;->m:Landroid/widget/ListAdapter;

    if-eqz v13, :cond_9

    goto :goto_4

    :cond_9
    new-instance v13, Lf/m;

    iget-object v3, v1, Lf/k;->l:[Ljava/lang/CharSequence;

    iget-object v4, v1, Lf/k;->a:Landroid/content/Context;

    invoke-direct {v13, v4, v2, v3}, Lf/m;-><init>(Landroid/content/Context;I[Ljava/lang/CharSequence;)V

    :goto_4
    iput-object v13, v8, Lf/n;->D:Landroid/widget/ListAdapter;

    iget v2, v1, Lf/k;->s:I

    iput v2, v8, Lf/n;->E:I

    iget-object v2, v1, Lf/k;->n:Landroid/content/DialogInterface$OnClickListener;

    if-eqz v2, :cond_a

    new-instance v2, Lf/i;

    invoke-direct {v2, v9, v1, v8}, Lf/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v12, v2}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    goto :goto_5

    :cond_a
    iget-object v2, v1, Lf/k;->t:Landroid/content/DialogInterface$OnMultiChoiceClickListener;

    if-eqz v2, :cond_b

    new-instance v2, Lf/j;

    invoke-direct {v2, v1, v12, v8}, Lf/j;-><init>(Lf/k;Landroidx/appcompat/app/AlertController$RecycleListView;Lf/n;)V

    invoke-virtual {v12, v2}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :cond_b
    :goto_5
    iget-boolean v2, v1, Lf/k;->r:Z

    if-eqz v2, :cond_c

    invoke-virtual {v12, v10}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    goto :goto_6

    :cond_c
    iget-boolean v2, v1, Lf/k;->q:Z

    if-eqz v2, :cond_d

    const/4 v2, 0x2

    invoke-virtual {v12, v2}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    :cond_d
    :goto_6
    iput-object v12, v8, Lf/n;->g:Landroidx/appcompat/app/AlertController$RecycleListView;

    :cond_e
    iget-object v1, v1, Lf/k;->o:Landroid/view/View;

    if-eqz v1, :cond_f

    iput-object v1, v8, Lf/n;->h:Landroid/view/View;

    iput v9, v8, Lf/n;->i:I

    iput-boolean v9, v8, Lf/n;->j:Z

    :cond_f
    iget-object v1, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast v1, Lf/k;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v10}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v1, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast v1, Lf/k;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v10}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    iget-object v1, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast v1, Lf/k;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v11}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    iget-object v1, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast v1, Lf/k;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v11}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object p0, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast p0, Lf/k;

    iget-object p0, p0, Lf/k;->k:Landroid/content/DialogInterface$OnKeyListener;

    if-eqz p0, :cond_10

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    :cond_10
    return-object v0
.end method

.method public final c()I
    .locals 1

    iget v0, p0, Lf/o;->e:I

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_0

    iget-object p0, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast p0, [I

    const/4 v0, 0x7

    aget p0, p0, v0

    goto :goto_0

    :cond_0
    const p0, 0xffff

    :goto_0
    return p0
.end method

.method public final d(Landroid/view/View;Landroid/view/DragEvent;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "event"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result p2

    const/4 v0, 0x4

    if-eq p2, v0, :cond_2

    const/4 v0, 0x5

    if-eq p2, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p2

    const v0, 0x7f0a01cf

    if-ne p2, v0, :cond_1

    iget p1, p0, Lf/o;->e:I

    const/4 p2, 0x2

    if-eq p1, p2, :cond_3

    iput p2, p0, Lf/o;->e:I

    iget-object p0, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast p0, Lum/c;

    if-eqz p0, :cond_3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmm/n;

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const p2, 0x7f0a01d0

    if-ne p1, p2, :cond_3

    iget p1, p0, Lf/o;->e:I

    const/4 p2, 0x1

    if-eq p1, p2, :cond_3

    iput p2, p0, Lf/o;->e:I

    iget-object p0, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast p0, Lum/c;

    if-eqz p0, :cond_3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmm/n;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    iput p1, p0, Lf/o;->e:I

    iget-object p0, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast p0, Lum/c;

    if-eqz p0, :cond_3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lmm/n;

    :cond_3
    :goto_0
    return-void
.end method

.method public final f(II)V
    .locals 3

    if-ltz p1, :cond_1

    iget-object v0, p0, Lf/o;->h:Ljava/lang/Object;

    check-cast v0, [I

    array-length v1, v0

    if-lt p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    shl-int/2addr v1, p1

    iget v2, p0, Lf/o;->e:I

    or-int/2addr v1, v2

    iput v1, p0, Lf/o;->e:I

    aput p2, v0, p1

    :cond_1
    :goto_0
    return-void
.end method
