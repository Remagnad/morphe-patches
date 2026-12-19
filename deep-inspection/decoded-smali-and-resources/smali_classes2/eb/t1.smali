.class public final synthetic Leb/t1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Leb/t1;->e:I

    iput-object p2, p0, Leb/t1;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 4

    iget v0, p0, Leb/t1;->e:I

    const-string v1, "event"

    const-string v2, "this$0"

    iget-object p0, p0, Leb/t1;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_12

    :pswitch_0
    check-cast p0, Lrk/b;

    sget p1, Lrk/b;->n:I

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lrk/b;->l:Lqk/j;

    invoke-virtual {p1, p0, p2, p3}, Lqk/j;->a(Landroidx/recyclerview/widget/t2;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :pswitch_1
    check-cast p0, Leb/u1;

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p3, v0, :cond_0

    goto/16 :goto_10

    :cond_0
    packed-switch p2, :pswitch_data_1

    goto/16 :goto_10

    :pswitch_2
    invoke-virtual {p0}, Leb/u1;->getKeyAction()Lfb/f;

    move-result-object p0

    const-string p3, "view"

    invoke-static {p1, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p3, p0, Lfb/f;->d:Landroid/view/View;

    packed-switch p2, :pswitch_data_2

    goto/16 :goto_10

    :pswitch_3
    if-eqz p3, :cond_1

    invoke-virtual {p3}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p2

    if-ne p2, v0, :cond_1

    move v1, v0

    :cond_1
    check-cast p0, Lfb/h;

    const/4 p2, 0x0

    iget p3, p0, Lfb/h;->e:I

    iget-object v2, p0, Lfb/f;->b:Landroid/view/View;

    iget-object v3, p0, Lfb/f;->a:Landroid/widget/EditText;

    iget-object p0, p0, Lfb/f;->c:Landroid/view/View;

    if-eqz v1, :cond_c

    packed-switch p3, :pswitch_data_3

    goto :goto_1

    :pswitch_4
    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_2
    if-eqz v3, :cond_28

    invoke-virtual {v3}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_3
    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    if-eqz v3, :cond_28

    invoke-virtual {v3}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_4
    invoke-static {p1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_28

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Landroid/widget/TextView;->getSelectionStart()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_5
    move-object p0, p2

    :goto_0
    if-eqz v3, :cond_6

    invoke-virtual {v3}, Landroid/widget/TextView;->length()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :cond_6
    invoke-static {p0, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    goto/16 :goto_4

    :goto_1
    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_7

    if-eqz v3, :cond_28

    invoke-virtual {v3}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_7
    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_8
    if-eqz v3, :cond_28

    invoke-virtual {v3}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_9
    invoke-static {p1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_28

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Landroid/widget/TextView;->getSelectionStart()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_2

    :cond_a
    move-object p0, p2

    :goto_2
    if-eqz v3, :cond_b

    invoke-virtual {v3}, Landroid/widget/TextView;->length()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :cond_b
    invoke-static {p0, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    goto :goto_4

    :cond_c
    packed-switch p3, :pswitch_data_4

    goto :goto_5

    :pswitch_5
    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_d

    if-eqz p0, :cond_28

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_d
    invoke-static {p1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_28

    if-eqz v3, :cond_e

    invoke-virtual {v3}, Landroid/widget/TextView;->getSelectionStart()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_3

    :cond_e
    move-object p0, p2

    :goto_3
    if-eqz v3, :cond_f

    invoke-virtual {v3}, Landroid/widget/TextView;->length()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :cond_f
    invoke-static {p0, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    :goto_4
    move v0, p0

    goto/16 :goto_11

    :goto_5
    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_10

    if-eqz p0, :cond_28

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_10
    invoke-static {p1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_28

    if-eqz v3, :cond_11

    invoke-virtual {v3}, Landroid/widget/TextView;->getSelectionStart()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_6

    :cond_11
    move-object p1, p2

    :goto_6
    if-eqz v3, :cond_12

    invoke-virtual {v3}, Landroid/widget/TextView;->length()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    goto :goto_7

    :cond_12
    move-object p3, p2

    :goto_7
    invoke-static {p1, p3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    if-eqz v2, :cond_13

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    goto :goto_8

    :cond_13
    if-eqz p0, :cond_14

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_14
    :goto_8
    if-eqz v3, :cond_15

    invoke-virtual {v3}, Landroid/widget/TextView;->getSelectionStart()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_9

    :cond_15
    move-object p0, p2

    :goto_9
    if-eqz v3, :cond_16

    invoke-virtual {v3}, Landroid/widget/TextView;->length()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :cond_16
    invoke-static {p0, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    goto :goto_4

    :pswitch_6
    if-eqz p3, :cond_17

    invoke-virtual {p3}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    if-eqz p2, :cond_17

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    if-eqz p2, :cond_17

    invoke-virtual {p2}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p2

    if-ne p2, v0, :cond_17

    move p2, v0

    goto :goto_a

    :cond_17
    move p2, v1

    :goto_a
    check-cast p0, Lfb/h;

    iget p3, p0, Lfb/h;->e:I

    iget-object v2, p0, Lfb/f;->b:Landroid/view/View;

    iget-object v3, p0, Lfb/f;->a:Landroid/widget/EditText;

    iget-object p0, p0, Lfb/f;->c:Landroid/view/View;

    if-eqz p2, :cond_1d

    packed-switch p3, :pswitch_data_5

    goto :goto_b

    :pswitch_7
    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_18

    if-eqz p0, :cond_28

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_18
    invoke-static {p1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_28

    if-eqz v3, :cond_27

    invoke-virtual {v3}, Landroid/widget/TextView;->getSelectionStart()I

    move-result p0

    if-nez p0, :cond_27

    goto/16 :goto_11

    :goto_b
    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_19

    if-eqz p0, :cond_28

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_19
    invoke-static {p1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_28

    if-eqz v3, :cond_1a

    invoke-virtual {v3}, Landroid/widget/TextView;->getSelectionStart()I

    move-result p1

    if-nez p1, :cond_1a

    move p1, v0

    goto :goto_c

    :cond_1a
    move p1, v1

    :goto_c
    if-eqz p1, :cond_1c

    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    goto :goto_d

    :cond_1b
    if-eqz p0, :cond_1c

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_1c
    :goto_d
    if-eqz v3, :cond_27

    invoke-virtual {v3}, Landroid/widget/TextView;->getSelectionStart()I

    move-result p0

    if-nez p0, :cond_27

    goto/16 :goto_11

    :cond_1d
    packed-switch p3, :pswitch_data_6

    goto :goto_e

    :pswitch_8
    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1e

    if-eqz v3, :cond_28

    invoke-virtual {v3}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_1e
    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_20

    if-eqz v2, :cond_1f

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_1f
    if-eqz v3, :cond_28

    invoke-virtual {v3}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_20
    invoke-static {p1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_28

    if-eqz v3, :cond_27

    invoke-virtual {v3}, Landroid/widget/TextView;->getSelectionStart()I

    move-result p0

    if-nez p0, :cond_27

    goto/16 :goto_11

    :goto_e
    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_21

    if-eqz v3, :cond_28

    invoke-virtual {v3}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_11

    :cond_21
    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_23

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    goto :goto_11

    :cond_22
    if-eqz v3, :cond_28

    invoke-virtual {v3}, Landroid/view/View;->requestFocus()Z

    goto :goto_11

    :cond_23
    invoke-static {p1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_28

    if-eqz v3, :cond_27

    invoke-virtual {v3}, Landroid/widget/TextView;->getSelectionStart()I

    move-result p0

    if-nez p0, :cond_27

    goto :goto_11

    :pswitch_9
    check-cast p0, Lfb/h;

    iget p2, p0, Lfb/h;->e:I

    iget-object p3, p0, Lfb/f;->d:Landroid/view/View;

    packed-switch p2, :pswitch_data_7

    goto :goto_f

    :pswitch_a
    iget-object p2, p0, Lfb/f;->a:Landroid/widget/EditText;

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_26

    iget-object p1, p0, Lfb/f;->b:Landroid/view/View;

    if-eqz p1, :cond_24

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_11

    :cond_24
    iget-object p0, p0, Lfb/f;->c:Landroid/view/View;

    if-eqz p0, :cond_25

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_11

    :cond_25
    if-eqz p3, :cond_28

    invoke-virtual {p3}, Landroid/view/View;->requestFocus()Z

    goto :goto_11

    :cond_26
    if-eqz p3, :cond_28

    invoke-virtual {p3}, Landroid/view/View;->requestFocus()Z

    goto :goto_11

    :goto_f
    if-eqz p3, :cond_28

    invoke-virtual {p3}, Landroid/view/View;->requestFocus()Z

    goto :goto_11

    :pswitch_b
    check-cast p0, Lfb/h;

    iget p1, p0, Lfb/h;->e:I

    packed-switch p1, :pswitch_data_8

    goto :goto_11

    :pswitch_c
    iget-object p0, p0, Lfb/f;->a:Landroid/widget/EditText;

    if-eqz p0, :cond_28

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_11

    :cond_27
    :goto_10
    move v0, v1

    :cond_28
    :goto_11
    return v0

    :goto_12
    check-cast p0, Lrk/f;

    sget p1, Lrk/f;->p:I

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lrk/f;->k:Lqk/j;

    invoke-virtual {p1, p0, p2, p3}, Lqk/j;->a(Landroidx/recyclerview/widget/t2;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x13
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x13
        :pswitch_b
        :pswitch_9
        :pswitch_6
        :pswitch_3
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_4
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x0
        :pswitch_5
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x0
        :pswitch_7
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x0
        :pswitch_8
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0x0
        :pswitch_a
    .end packed-switch

    :pswitch_data_8
    .packed-switch 0x0
        :pswitch_c
    .end packed-switch
.end method
