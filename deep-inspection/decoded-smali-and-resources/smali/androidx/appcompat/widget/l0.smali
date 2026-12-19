.class public final Landroidx/appcompat/widget/l0;
.super Landroidx/appcompat/widget/y1;
.source "SourceFile"

# interfaces
.implements Landroidx/appcompat/widget/n0;


# instance fields
.field public H:Ljava/lang/CharSequence;

.field public I:Landroid/widget/ListAdapter;

.field public J:I

.field public final synthetic K:Landroidx/appcompat/widget/AppCompatSpinner;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/AppCompatSpinner;Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    iput-object p1, p0, Landroidx/appcompat/widget/l0;->K:Landroidx/appcompat/widget/AppCompatSpinner;

    const v0, 0x7f0404ce

    const/4 v1, 0x0

    invoke-direct {p0, p2, p3, v0, v1}, Landroidx/appcompat/widget/y1;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput v1, p0, Landroidx/appcompat/widget/y1;->p:I

    iput-object p1, p0, Landroidx/appcompat/widget/y1;->s:Landroid/view/View;

    const/4 p2, 0x1

    iput-boolean p2, p0, Landroidx/appcompat/widget/y1;->C:Z

    iget-object p3, p0, Landroidx/appcompat/widget/y1;->D:Landroidx/appcompat/widget/b0;

    invoke-virtual {p3, p2}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    new-instance p3, Lf/i;

    invoke-direct {p3, p2, p0, p1}, Lf/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object p3, p0, Landroidx/appcompat/widget/y1;->t:Landroid/widget/AdapterView$OnItemClickListener;

    return-void
.end method


# virtual methods
.method public final d()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Landroidx/appcompat/widget/l0;->H:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public final e(Ljava/lang/CharSequence;)V
    .locals 0

    iput-object p1, p0, Landroidx/appcompat/widget/l0;->H:Ljava/lang/CharSequence;

    return-void
.end method

.method public final i(I)V
    .locals 0

    iput p1, p0, Landroidx/appcompat/widget/l0;->J:I

    return-void
.end method

.method public final j(II)V
    .locals 4

    invoke-virtual {p0}, Landroidx/appcompat/widget/y1;->a()Z

    move-result v0

    invoke-virtual {p0}, Landroidx/appcompat/widget/l0;->r()V

    const/4 v1, 0x2

    iget-object v2, p0, Landroidx/appcompat/widget/y1;->D:Landroidx/appcompat/widget/b0;

    invoke-virtual {v2, v1}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    invoke-virtual {p0}, Landroidx/appcompat/widget/y1;->q()V

    iget-object v1, p0, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    invoke-static {v1, p1}, Landroidx/appcompat/widget/g0;->d(Landroid/view/View;I)V

    invoke-static {v1, p2}, Landroidx/appcompat/widget/g0;->c(Landroid/view/View;I)V

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    iget-object p2, p0, Landroidx/appcompat/widget/l0;->K:Landroidx/appcompat/widget/AppCompatSpinner;

    invoke-virtual {p2}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v0

    iget-object v1, p0, Landroidx/appcompat/widget/y1;->i:Landroidx/appcompat/widget/l1;

    invoke-virtual {p0}, Landroidx/appcompat/widget/y1;->a()Z

    move-result v3

    if-eqz v3, :cond_1

    if-eqz v1, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroidx/appcompat/widget/l1;->setListSelectionHidden(Z)V

    invoke-virtual {v1, v0}, Landroid/widget/AdapterView;->setSelection(I)V

    invoke-virtual {v1}, Landroid/widget/AbsListView;->getChoiceMode()I

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v1, v0, p1}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    if-eqz p1, :cond_2

    new-instance p2, Lk/e;

    const/4 v0, 0x3

    invoke-direct {p2, v0, p0}, Lk/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    new-instance p1, Landroidx/appcompat/widget/k0;

    invoke-direct {p1, p0, p2}, Landroidx/appcompat/widget/k0;-><init>(Landroidx/appcompat/widget/l0;Lk/e;)V

    invoke-virtual {v2, p1}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    :cond_2
    return-void
.end method

.method public final n(Landroid/widget/ListAdapter;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/appcompat/widget/y1;->n(Landroid/widget/ListAdapter;)V

    iput-object p1, p0, Landroidx/appcompat/widget/l0;->I:Landroid/widget/ListAdapter;

    return-void
.end method

.method public final r()V
    .locals 9

    invoke-virtual {p0}, Landroidx/appcompat/widget/y1;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p0, Landroidx/appcompat/widget/l0;->K:Landroidx/appcompat/widget/AppCompatSpinner;

    if-eqz v0, :cond_1

    iget-object v2, v1, Landroidx/appcompat/widget/AppCompatSpinner;->o:Landroid/graphics/Rect;

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    invoke-static {v1}, Landroidx/appcompat/widget/y4;->a(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v1, Landroidx/appcompat/widget/AppCompatSpinner;->o:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    goto :goto_0

    :cond_0
    iget-object v0, v1, Landroidx/appcompat/widget/AppCompatSpinner;->o:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    neg-int v0, v0

    goto :goto_0

    :cond_1
    iget-object v0, v1, Landroidx/appcompat/widget/AppCompatSpinner;->o:Landroid/graphics/Rect;

    const/4 v2, 0x0

    iput v2, v0, Landroid/graphics/Rect;->right:I

    iput v2, v0, Landroid/graphics/Rect;->left:I

    move v0, v2

    :goto_0
    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v4

    iget v5, v1, Landroidx/appcompat/widget/AppCompatSpinner;->m:I

    const/4 v6, -0x2

    if-ne v5, v6, :cond_3

    iget-object v5, p0, Landroidx/appcompat/widget/l0;->I:Landroid/widget/ListAdapter;

    check-cast v5, Landroid/widget/SpinnerAdapter;

    invoke-virtual {p0}, Landroidx/appcompat/widget/y1;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Landroidx/appcompat/widget/AppCompatSpinner;->a(Landroid/widget/SpinnerAdapter;Landroid/graphics/drawable/Drawable;)I

    move-result v5

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v7, v1, Landroidx/appcompat/widget/AppCompatSpinner;->o:Landroid/graphics/Rect;

    iget v8, v7, Landroid/graphics/Rect;->left:I

    sub-int/2addr v6, v8

    iget v7, v7, Landroid/graphics/Rect;->right:I

    sub-int/2addr v6, v7

    if-le v5, v6, :cond_2

    move v5, v6

    :cond_2
    add-int/lit8 v5, v5, 0x4

    sub-int v6, v4, v2

    sub-int/2addr v6, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {p0, v5}, Landroidx/appcompat/widget/y1;->p(I)V

    goto :goto_1

    :cond_3
    const/4 v6, -0x1

    if-ne v5, v6, :cond_4

    sub-int v5, v4, v2

    sub-int/2addr v5, v3

    invoke-virtual {p0, v5}, Landroidx/appcompat/widget/y1;->p(I)V

    goto :goto_1

    :cond_4
    invoke-virtual {p0, v5}, Landroidx/appcompat/widget/y1;->p(I)V

    :goto_1
    iget v5, v1, Landroidx/appcompat/widget/AppCompatSpinner;->n:I

    if-nez v5, :cond_5

    iget v5, p0, Landroidx/appcompat/widget/l0;->J:I

    :cond_5
    invoke-static {v1}, Landroidx/appcompat/widget/y4;->a(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_6

    add-int/2addr v0, v4

    sub-int/2addr v0, v3

    iget v1, p0, Landroidx/appcompat/widget/y1;->k:I

    sub-int/2addr v0, v1

    sub-int/2addr v0, v5

    goto :goto_2

    :cond_6
    add-int/2addr v2, v5

    add-int/2addr v0, v2

    :goto_2
    iput v0, p0, Landroidx/appcompat/widget/y1;->l:I

    return-void
.end method
