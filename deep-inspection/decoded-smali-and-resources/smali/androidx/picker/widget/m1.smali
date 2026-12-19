.class public final Landroidx/picker/widget/m1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/picker/widget/m1;->e:I

    iput-object p2, p0, Landroidx/picker/widget/m1;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 13

    iget v0, p0, Landroidx/picker/widget/m1;->e:I

    const-string v1, "input_method"

    const-wide/16 v2, 0x359

    const/4 v4, 0x1

    const/4 v5, 0x0

    iget-object v6, p0, Landroidx/picker/widget/m1;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    check-cast v6, Landroidx/picker/widget/x1;

    iget-object p0, v6, Landroidx/picker/widget/x1;->b:Landroidx/picker/widget/a2;

    iput-boolean v5, p0, Landroidx/picker/widget/a2;->y:Z

    iget-object p0, p0, Landroidx/picker/widget/a2;->j:Landroidx/picker/widget/SeslNumberPicker;

    if-eqz p0, :cond_0

    invoke-virtual {p0, v4}, Landroidx/picker/widget/SeslNumberPicker;->setEnabled(Z)V

    :cond_0
    return-void

    :pswitch_1
    check-cast v6, Landroidx/picker/widget/n1;

    iget-object v0, v6, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroidx/picker/widget/e1;

    check-cast v0, Landroidx/picker/widget/e1;

    iget-object v0, v0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {v1, v0}, Landroidx/picker/widget/e1;->w(Landroid/widget/Scroller;)Z

    move-result v0

    iget-object v1, v6, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    if-nez v0, :cond_1

    move-object v0, v1

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Landroidx/picker/widget/e1;

    check-cast v0, Landroidx/picker/widget/e1;

    iget-object v0, v0, Landroidx/picker/widget/e1;->E:Landroid/widget/Scroller;

    invoke-virtual {v4, v0}, Landroidx/picker/widget/e1;->w(Landroid/widget/Scroller;)Z

    :cond_1
    move-object v0, v1

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/e1;

    invoke-virtual {v0, v5}, Landroidx/picker/widget/e1;->o0(Z)V

    move-object v0, v1

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Landroidx/picker/widget/e1;

    iput v5, v4, Landroidx/picker/widget/e1;->F:I

    move-object v4, v0

    check-cast v4, Landroidx/picker/widget/e1;

    iget-object v7, v4, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    iget v4, v6, Landroidx/picker/widget/n1;->h:I

    neg-int v11, v4

    check-cast v0, Landroidx/picker/widget/e1;

    iget-boolean v0, v0, Landroidx/picker/widget/e1;->e0:Z

    if-eqz v0, :cond_2

    const/16 v0, 0x359

    goto :goto_0

    :cond_2
    const/16 v0, 0x22d

    :goto_0
    move v12, v0

    invoke-virtual/range {v7 .. v12}, Landroid/widget/Scroller;->startScroll(IIIII)V

    check-cast v1, Landroidx/picker/widget/n1;

    iget-object v0, v1, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/e1;

    iget-object v0, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Landroidx/picker/widget/m1;

    const/4 v4, 0x4

    invoke-direct {v1, v4, p0}, Landroidx/picker/widget/m1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :pswitch_2
    check-cast v6, Landroidx/picker/widget/m1;

    iget-object p0, v6, Landroidx/picker/widget/m1;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/picker/widget/n1;

    iget-object p0, p0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/e1;

    check-cast p0, Landroidx/picker/widget/n1;

    iget-object p0, p0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast p0, Landroidx/picker/widget/e1;

    iget-object p0, p0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {v0, p0}, Landroidx/picker/widget/e1;->w(Landroid/widget/Scroller;)Z

    iget-object p0, v6, Landroidx/picker/widget/m1;->h:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/e1;

    iget-object v0, v0, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    move-object v0, p0

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/e1;

    iget-object v0, v0, Landroidx/picker/widget/e1;->E:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    move-object v0, p0

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/e1;

    invoke-virtual {v0, v5}, Landroidx/picker/widget/e1;->l(I)Z

    move-object v0, p0

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroidx/picker/widget/n1;

    iget-object v1, v1, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v1, Landroidx/picker/widget/e1;

    move-object v2, v0

    check-cast v2, Landroidx/picker/widget/n1;

    iget-object v2, v2, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v2, Landroidx/picker/widget/e1;

    iget-object v2, v2, Landroidx/picker/widget/e1;->p0:Landroid/widget/Scroller;

    iput-object v2, v1, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    move-object v1, v0

    check-cast v1, Landroidx/picker/widget/n1;

    iget-object v1, v1, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v1, Landroidx/picker/widget/e1;

    iput-boolean v5, v1, Landroidx/picker/widget/e1;->m0:Z

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/e1;

    iget-object v0, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    move-object v0, p0

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/e1;

    invoke-virtual {v0, v4}, Landroidx/picker/widget/e1;->o0(Z)V

    check-cast p0, Landroidx/picker/widget/n1;

    iget-object p0, p0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast p0, Landroidx/picker/widget/n1;

    iget-object p0, p0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast p0, Landroidx/picker/widget/e1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :pswitch_3
    check-cast v6, Landroidx/picker/widget/y0;

    iget-object p0, v6, Landroidx/picker/widget/y0;->h:Landroidx/picker/widget/e1;

    iget-object p0, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p0, :cond_3

    iget-object v0, v6, Landroidx/picker/widget/y0;->h:Landroidx/picker/widget/e1;

    iget-boolean v1, v0, Landroidx/picker/widget/e1;->g0:Z

    if-eqz v1, :cond_3

    iget-object v1, v0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/view/View;->isFocused()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v0, v0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p0, v0, v5}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_3
    return-void

    :pswitch_4
    check-cast v6, Landroidx/picker/widget/SeslDatePicker;

    iget-object p0, v6, Landroidx/picker/widget/SeslDatePicker;->U:Landroidx/viewpager/widget/ViewPager;

    iget v0, v6, Landroidx/picker/widget/SeslDatePicker;->O:I

    invoke-virtual {p0, v0, v5}, Landroidx/viewpager/widget/ViewPager;->v(IZ)V

    return-void

    :pswitch_5
    check-cast v6, Landroidx/picker/widget/n1;

    iget-object v0, v6, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroidx/picker/widget/t1;

    check-cast v0, Landroidx/picker/widget/t1;

    iget-object v0, v0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {v1, v0}, Landroidx/picker/widget/t1;->r(Landroid/widget/Scroller;)Z

    move-result v0

    iget-object v1, v6, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    if-nez v0, :cond_4

    move-object v0, v1

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Landroidx/picker/widget/t1;

    check-cast v0, Landroidx/picker/widget/t1;

    iget-object v0, v0, Landroidx/picker/widget/t1;->y:Landroid/widget/Scroller;

    invoke-virtual {v4, v0}, Landroidx/picker/widget/t1;->r(Landroid/widget/Scroller;)Z

    :cond_4
    move-object v0, v1

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Landroidx/picker/widget/t1;

    iput v5, v4, Landroidx/picker/widget/t1;->z:I

    check-cast v0, Landroidx/picker/widget/t1;

    iget-object v7, v0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    iget v0, v6, Landroidx/picker/widget/n1;->h:I

    neg-int v11, v0

    const/16 v12, 0x22d

    invoke-virtual/range {v7 .. v12}, Landroid/widget/Scroller;->startScroll(IIIII)V

    check-cast v1, Landroidx/picker/widget/n1;

    iget-object v0, v1, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/t1;

    iget-object v0, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Landroidx/picker/widget/m1;

    invoke-direct {v1, v5, p0}, Landroidx/picker/widget/m1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :pswitch_6
    check-cast v6, Landroidx/picker/widget/m1;

    iget-object p0, v6, Landroidx/picker/widget/m1;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/picker/widget/n1;

    iget-object p0, p0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/t1;

    check-cast p0, Landroidx/picker/widget/n1;

    iget-object p0, p0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast p0, Landroidx/picker/widget/t1;

    iget-object p0, p0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {v0, p0}, Landroidx/picker/widget/t1;->r(Landroid/widget/Scroller;)Z

    iget-object p0, v6, Landroidx/picker/widget/m1;->h:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/t1;

    iget-object v0, v0, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    move-object v0, p0

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/t1;

    iget-object v0, v0, Landroidx/picker/widget/t1;->y:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    move-object v0, p0

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/t1;

    invoke-virtual {v0, v5}, Landroidx/picker/widget/t1;->j(I)Z

    move-object v0, p0

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroidx/picker/widget/n1;

    iget-object v1, v1, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v1, Landroidx/picker/widget/t1;

    move-object v2, v0

    check-cast v2, Landroidx/picker/widget/n1;

    iget-object v2, v2, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v2, Landroidx/picker/widget/t1;

    iget-object v2, v2, Landroidx/picker/widget/t1;->i0:Landroid/widget/Scroller;

    iput-object v2, v1, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    move-object v1, v0

    check-cast v1, Landroidx/picker/widget/n1;

    iget-object v1, v1, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v1, Landroidx/picker/widget/t1;

    iput-boolean v5, v1, Landroidx/picker/widget/t1;->f0:Z

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/t1;

    iget-object v0, v0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    move-object v0, p0

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/n1;

    iget-object v0, v0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/picker/widget/t1;

    invoke-virtual {v0, v4}, Landroidx/picker/widget/t1;->N(Z)V

    check-cast p0, Landroidx/picker/widget/n1;

    iget-object p0, p0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast p0, Landroidx/picker/widget/n1;

    iget-object p0, p0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    check-cast p0, Landroidx/picker/widget/t1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :goto_1
    check-cast v6, Landroidx/picker/widget/a2;

    iget-object p0, v6, Landroidx/picker/widget/u1;->b:Landroid/content/Context;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    iget-boolean v0, v6, Landroidx/picker/widget/a2;->x:Z

    if-eqz v0, :cond_6

    if-eqz p0, :cond_6

    iget-object v0, v6, Landroidx/picker/widget/a2;->l:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/view/View;->hasFocus()Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_2

    :cond_5
    iget-object v0, v6, Landroidx/picker/widget/a2;->k:Landroid/widget/EditText;

    :goto_2
    invoke-virtual {p0, v0, v5}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_6
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
