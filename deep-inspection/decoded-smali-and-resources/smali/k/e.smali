.class public final Lk/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lk/e;->e:I

    iput-object p2, p0, Lk/e;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .locals 12

    const/4 v0, 0x0

    iget v1, p0, Lk/e;->e:I

    iget-object v2, p0, Lk/e;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_c

    :pswitch_0
    check-cast v2, Lcom/android/homescreen/settings/AboutPageActivity;

    iget-object v1, v2, Lcom/android/homescreen/settings/AboutPageActivity;->m:Ly1/a;

    const-string v3, "binding"

    if-eqz v1, :cond_10

    iget-object v1, v1, Ly1/a;->b:Ljava/lang/Object;

    check-cast v1, Ljl/a;

    invoke-virtual {v2}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->orientation:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v4, v6, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    move v4, v5

    :goto_0
    if-eqz v4, :cond_2

    iget-object v7, v2, Lcom/android/homescreen/settings/AboutPageActivity;->m:Ly1/a;

    if-eqz v7, :cond_1

    iget-object v7, v7, Ly1/a;->c:Ljava/lang/Object;

    check-cast v7, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v7

    goto :goto_1

    :cond_1
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v7, v2, Lcom/android/homescreen/settings/AboutPageActivity;->m:Ly1/a;

    if-eqz v7, :cond_f

    iget-object v7, v7, Ly1/a;->c:Ljava/lang/Object;

    check-cast v7, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    :goto_1
    iget-object v8, v2, Lcom/android/homescreen/settings/AboutPageActivity;->m:Ly1/a;

    if-eqz v8, :cond_e

    iget-object v8, v8, Ly1/a;->c:Ljava/lang/Object;

    check-cast v8, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v8

    invoke-virtual {v2}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f090002

    invoke-virtual {v9, v10, v7, v6}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v9

    float-to-int v9, v9

    invoke-virtual {v2}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f090003

    invoke-virtual {v10, v11, v7, v6}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v7

    float-to-int v7, v7

    iget-object v10, v1, Ljl/a;->q:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setMinWidth(I)V

    iget-object v10, v1, Ljl/a;->q:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setMaxWidth(I)V

    iget-object v10, v1, Ljl/a;->r:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setMinWidth(I)V

    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setMaxWidth(I)V

    iget-object v10, v1, Ljl/a;->i:Landroid/widget/Button;

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setMinWidth(I)V

    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setMaxWidth(I)V

    invoke-virtual {v2}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v9, 0x7f090001

    invoke-virtual {v7, v9, v8, v6}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v7

    float-to-int v7, v7

    invoke-virtual {v2}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const/high16 v10, 0x7f090000

    invoke-virtual {v9, v10, v8, v6}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v9

    float-to-int v9, v9

    if-eqz v4, :cond_9

    iget-object v10, v1, Ljl/a;->o:Landroid/view/View;

    if-eqz v10, :cond_3

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    goto :goto_2

    :cond_3
    move-object v10, v0

    :goto_2
    if-nez v10, :cond_4

    goto :goto_3

    :cond_4
    iput v7, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    :goto_3
    iget-object v10, v1, Ljl/a;->n:Landroid/view/View;

    if-eqz v10, :cond_5

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    goto :goto_4

    :cond_5
    move-object v10, v0

    :goto_4
    if-nez v10, :cond_6

    goto :goto_5

    :cond_6
    iput v7, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    :goto_5
    iget-object v7, v1, Ljl/a;->m:Landroid/view/View;

    if-eqz v7, :cond_7

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    goto :goto_6

    :cond_7
    move-object v7, v0

    :goto_6
    if-nez v7, :cond_8

    goto :goto_7

    :cond_8
    iput v9, v7, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_9
    :goto_7
    invoke-virtual {v2}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    sget-object v9, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v9

    if-eqz v9, :cond_a

    const v9, 0x7f090005

    goto :goto_8

    :cond_a
    const v9, 0x7f090004

    :goto_8
    invoke-virtual {v7, v9, v8, v6}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v6

    if-eqz v4, :cond_c

    iget-object v1, v1, Ljl/a;->j:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    goto :goto_9

    :cond_b
    move-object v4, v0

    :goto_9
    const-string v7, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams"

    invoke-static {v4, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    float-to-int v6, v6

    invoke-virtual {v4, v5, v6, v5, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_c
    iget-object v1, v2, Lcom/android/homescreen/settings/AboutPageActivity;->m:Ly1/a;

    if-eqz v1, :cond_d

    iget-object v0, v1, Ly1/a;->c:Ljava/lang/Object;

    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void

    :cond_d
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_e
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_f
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_10
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :pswitch_1
    check-cast v2, Landroidx/appcompat/widget/l0;

    invoke-virtual {v2}, Landroidx/appcompat/widget/l0;->r()V

    invoke-virtual {v2}, Landroidx/appcompat/widget/y1;->q()V

    return-void

    :pswitch_2
    check-cast v2, Landroidx/appcompat/widget/AppCompatSpinner;

    invoke-virtual {v2}, Landroidx/appcompat/widget/AppCompatSpinner;->getInternalPopup()Landroidx/appcompat/widget/n0;

    move-result-object v0

    invoke-interface {v0}, Landroidx/appcompat/widget/n0;->a()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-static {v2}, Landroidx/appcompat/widget/g0;->b(Landroid/view/View;)I

    move-result v0

    invoke-static {v2}, Landroidx/appcompat/widget/g0;->a(Landroid/view/View;)I

    move-result v1

    iget-object v3, v2, Landroidx/appcompat/widget/AppCompatSpinner;->l:Landroidx/appcompat/widget/n0;

    invoke-interface {v3, v0, v1}, Landroidx/appcompat/widget/n0;->j(II)V

    :cond_11
    invoke-virtual {v2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-static {v0, p0}, Landroidx/appcompat/widget/f0;->a(Landroid/view/ViewTreeObserver;Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_12
    return-void

    :pswitch_3
    check-cast v2, Lk/e0;

    invoke-virtual {v2}, Lk/e0;->a()Z

    move-result p0

    if-eqz p0, :cond_15

    iget-object p0, v2, Lk/e0;->w:Landroid/view/View;

    if-eqz p0, :cond_14

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result p0

    if-nez p0, :cond_13

    goto :goto_a

    :cond_13
    iget-object p0, v2, Lk/e0;->o:Landroidx/appcompat/widget/c2;

    invoke-virtual {p0}, Landroidx/appcompat/widget/y1;->q()V

    goto :goto_b

    :cond_14
    :goto_a
    invoke-virtual {v2}, Lk/e0;->dismiss()V

    :cond_15
    :goto_b
    return-void

    :pswitch_4
    invoke-static {v2}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v0

    :goto_c
    check-cast v2, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    invoke-virtual {v2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object v0, v2, Lcom/google/android/material/snackbar/SnackbarContentLayout;->k:Lcom/google/android/material/snackbar/SnackbarContentLayout;

    if-eqz v0, :cond_16

    iget-object v1, v2, Lcom/google/android/material/snackbar/SnackbarContentLayout;->h:Landroid/widget/Button;

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_16

    new-instance v1, Landroidx/activity/e;

    const/16 v2, 0x17

    invoke-direct {v1, v2, p0}, Landroidx/activity/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_16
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
