.class public final Landroidx/picker/widget/x1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/picker/widget/v0;
.implements Landroidx/picker/widget/t0;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroidx/picker/widget/a2;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker/widget/a2;I)V
    .locals 0

    iput p2, p0, Landroidx/picker/widget/x1;->a:I

    iput-object p1, p0, Landroidx/picker/widget/x1;->b:Landroidx/picker/widget/a2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 2

    iget-object p0, p0, Landroidx/picker/widget/x1;->b:Landroidx/picker/widget/a2;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/a2;->g(Z)V

    iget-boolean v0, p0, Landroidx/picker/widget/a2;->x:Z

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_2

    iget-object p1, p0, Landroidx/picker/widget/a2;->h:Landroidx/picker/widget/SeslNumberPicker;

    iget-object v0, p1, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget-boolean v0, v0, Landroidx/picker/widget/e1;->g0:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p1, v1}, Landroidx/picker/widget/SeslNumberPicker;->setEditTextMode(Z)V

    :cond_1
    iget-object p0, p0, Landroidx/picker/widget/a2;->i:Landroidx/picker/widget/SeslNumberPicker;

    iget-object p1, p0, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    iget-boolean p1, p1, Landroidx/picker/widget/e1;->g0:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0, v1}, Landroidx/picker/widget/SeslNumberPicker;->setEditTextMode(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final b(Landroidx/picker/widget/SeslNumberPicker;II)V
    .locals 5

    iget p1, p0, Landroidx/picker/widget/x1;->a:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0xc

    iget-object v3, p0, Landroidx/picker/widget/x1;->b:Landroidx/picker/widget/a2;

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :pswitch_1
    iget-boolean p1, v3, Landroidx/picker/widget/a2;->d:Z

    if-nez p1, :cond_4

    iget-boolean p1, v3, Landroidx/picker/widget/a2;->x:Z

    if-nez p1, :cond_4

    iget-char p1, v3, Landroidx/picker/widget/a2;->w:C

    const/16 v4, 0x4b

    if-ne p1, v4, :cond_0

    move v2, v1

    :cond_0
    const/16 p1, 0xb

    if-ne p2, p1, :cond_1

    if-eq p3, v2, :cond_2

    :cond_1
    if-ne p2, v2, :cond_4

    if-ne p3, p1, :cond_4

    :cond_2
    iget-object p1, v3, Landroidx/picker/widget/a2;->j:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p1}, Landroidx/picker/widget/SeslNumberPicker;->getValue()I

    move-result p2

    if-eqz p2, :cond_3

    move p2, v0

    goto :goto_0

    :cond_3
    move p2, v1

    :goto_0
    iput-boolean p2, v3, Landroidx/picker/widget/a2;->e:Z

    invoke-virtual {p1, v1}, Landroidx/picker/widget/SeslNumberPicker;->setEnabled(Z)V

    iget-object p1, p1, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p1}, Landroidx/picker/widget/e1;->L()V

    iput-boolean v0, v3, Landroidx/picker/widget/a2;->y:Z

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p2, Landroidx/picker/widget/m1;

    const/4 p3, 0x6

    invoke-direct {p2, p3, p0}, Landroidx/picker/widget/m1;-><init>(ILjava/lang/Object;)V

    const-wide/16 v0, 0x1f4

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    return-void

    :goto_1
    iget-object p0, v3, Landroidx/picker/widget/a2;->j:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p0

    if-nez p0, :cond_5

    iget-object p0, v3, Landroidx/picker/widget/a2;->j:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0, v0}, Landroidx/picker/widget/SeslNumberPicker;->setEnabled(Z)V

    :cond_5
    iget-boolean p0, v3, Landroidx/picker/widget/a2;->y:Z

    if-eqz p0, :cond_6

    iput-boolean v1, v3, Landroidx/picker/widget/a2;->y:Z

    goto/16 :goto_4

    :cond_6
    iget-boolean p0, v3, Landroidx/picker/widget/a2;->e:Z

    if-eqz p0, :cond_7

    if-eqz p3, :cond_f

    :cond_7
    if-nez p0, :cond_8

    if-ne p3, v0, :cond_8

    goto/16 :goto_4

    :cond_8
    if-nez p3, :cond_9

    goto :goto_2

    :cond_9
    move v0, v1

    :goto_2
    iput-boolean v0, v3, Landroidx/picker/widget/a2;->e:Z

    invoke-virtual {v3}, Landroidx/picker/widget/a2;->j()V

    iget-boolean p0, v3, Landroidx/picker/widget/a2;->x:Z

    if-eqz p0, :cond_f

    iget-object p0, v3, Landroidx/picker/widget/a2;->k:Landroid/widget/EditText;

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Landroid/view/View;->hasFocus()Z

    move-result p1

    if-eqz p1, :cond_d

    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_a

    goto :goto_4

    :cond_a
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-boolean p2, v3, Landroidx/picker/widget/a2;->d:Z

    if-nez p2, :cond_c

    iget-boolean p2, v3, Landroidx/picker/widget/a2;->e:Z

    if-nez p2, :cond_b

    if-eq p1, v2, :cond_b

    add-int/lit8 v1, p1, 0xc

    goto :goto_3

    :cond_b
    if-eqz p2, :cond_c

    if-ne p1, v2, :cond_c

    goto :goto_3

    :cond_c
    move v1, p1

    :goto_3
    invoke-virtual {v3, v1}, Landroidx/picker/widget/a2;->f(I)V

    invoke-virtual {p0}, Landroid/widget/EditText;->selectAll()V

    :cond_d
    iget-object p0, v3, Landroidx/picker/widget/a2;->l:Landroid/widget/EditText;

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Landroid/view/View;->hasFocus()Z

    move-result p1

    if-eqz p1, :cond_f

    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_e

    goto :goto_4

    :cond_e
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v3, p1}, Landroidx/picker/widget/a2;->h(I)V

    invoke-virtual {p0}, Landroid/widget/EditText;->selectAll()V

    :cond_f
    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
