.class public final Landroidx/appcompat/widget/o2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/appcompat/widget/o2;->e:I

    iput-object p2, p0, Landroidx/appcompat/widget/o2;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    iget p2, p0, Landroidx/appcompat/widget/o2;->e:I

    const/4 p3, 0x1

    const-string p4, "view"

    const/4 p5, 0x0

    iget-object p6, p0, Landroidx/appcompat/widget/o2;->h:Ljava/lang/Object;

    packed-switch p2, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    check-cast p6, Lhc/q1;

    invoke-static {p6}, Lhc/q1;->j(Lhc/q1;)V

    return-void

    :pswitch_1
    check-cast p6, Lcom/google/android/material/bottomappbar/BottomAppBar$Behavior;

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    throw p0

    :pswitch_2
    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    check-cast p6, Landroidx/preference/PreferenceHeaderFragmentCompat;

    iget-object p0, p6, Landroidx/preference/PreferenceHeaderFragmentCompat;->e:Ls2/u;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p6}, Landroidx/preference/PreferenceHeaderFragmentCompat;->k()Lj3/h;

    move-result-object p1

    iget-boolean p1, p1, Lj3/h;->l:Z

    if-eqz p1, :cond_0

    invoke-virtual {p6}, Landroidx/preference/PreferenceHeaderFragmentCompat;->k()Lj3/h;

    move-result-object p1

    invoke-virtual {p1}, Lj3/h;->e()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move p3, p5

    :goto_0
    invoke-virtual {p0, p3}, Landroidx/activity/k;->b(Z)V

    return-void

    :pswitch_3
    check-cast p6, Landroidx/core/widget/NestedScrollView;

    iget-object p0, p6, Landroidx/core/widget/NestedScrollView;->i0:Lc1/i;

    invoke-virtual {p6, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_4
    check-cast p6, Landroidx/appcompat/widget/SearchView;

    iget-object p0, p6, Landroidx/appcompat/widget/SearchView;->E:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    if-le p1, p3, :cond_3

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    invoke-static {p6}, Landroidx/appcompat/widget/y4;->a(Landroid/view/View;)Z

    move-result p2

    iget-object p3, p6, Landroidx/appcompat/widget/SearchView;->v:Landroidx/appcompat/widget/SearchView$SearchAutoComplete;

    invoke-virtual {p3}, Landroid/widget/AutoCompleteTextView;->getDropDownBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p4

    if-eqz p4, :cond_1

    invoke-virtual {p3}, Landroid/widget/AutoCompleteTextView;->getDropDownBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-virtual {p4, p1}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    :cond_1
    if-eqz p2, :cond_2

    iget p2, p1, Landroid/graphics/Rect;->left:I

    neg-int p2, p2

    goto :goto_1

    :cond_2
    iget p2, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr p2, p5

    rsub-int/lit8 p2, p2, 0x0

    :goto_1
    invoke-virtual {p3, p2}, Landroid/widget/AutoCompleteTextView;->setDropDownHorizontalOffset(I)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    iget p2, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr p0, p2

    iget p1, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr p0, p1

    add-int/2addr p0, p5

    add-int/2addr p0, p5

    invoke-virtual {p3, p0}, Landroid/widget/AutoCompleteTextView;->setDropDownWidth(I)V

    invoke-virtual {p3}, Landroid/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {p3}, Landroid/widget/AutoCompleteTextView;->showDropDown()V

    :cond_3
    return-void

    :goto_2
    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    check-cast p6, Lfd/b;

    invoke-virtual {p6, p1}, Lfd/b;->g(Landroid/view/View;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
