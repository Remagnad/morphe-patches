.class public final Landroidx/picker/widget/q0;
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

    iput p1, p0, Landroidx/picker/widget/q0;->e:I

    iput-object p2, p0, Landroidx/picker/widget/q0;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 11

    iget v0, p0, Landroidx/picker/widget/q0;->e:I

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x6

    const/4 v4, 0x5

    const/16 v5, 0xa0

    const/16 v6, 0x42

    const/16 v7, 0x3d

    const/16 v8, 0x17

    const/4 v9, 0x1

    iget-object p0, p0, Landroidx/picker/widget/q0;->h:Ljava/lang/Object;

    const/4 v10, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    check-cast p0, Landroidx/picker/widget/SeslDatePicker;

    iget-boolean p1, p0, Landroidx/picker/widget/SeslDatePicker;->n:Z

    if-eqz p1, :cond_0

    iput-boolean v10, p0, Landroidx/picker/widget/SeslDatePicker;->k:Z

    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-eq p1, v9, :cond_1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_2

    :cond_1
    invoke-virtual {p0}, Landroidx/picker/widget/SeslDatePicker;->l()V

    :cond_2
    return v10

    :pswitch_1
    check-cast p0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;

    invoke-virtual {p3}, Landroid/view/KeyEvent;->toString()Ljava/lang/String;

    sget v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->D:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-eq p3, v9, :cond_3

    goto :goto_0

    :cond_3
    if-eq p2, v8, :cond_7

    if-eq p2, v7, :cond_8

    if-eq p2, v6, :cond_4

    if-eq p2, v5, :cond_4

    goto :goto_0

    :cond_4
    iget-boolean p2, p0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->e:Z

    if-eqz p2, :cond_8

    move-object p2, p1

    check-cast p2, Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/TextView;->getImeOptions()I

    move-result p3

    and-int/2addr p3, v4

    if-ne p3, v4, :cond_6

    invoke-static {}, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;

    move-result-object p2

    iget-object p0, p0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->o:Landroidx/picker/widget/SeslDatePicker;

    invoke-virtual {p2, p0, p1, v2}, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    :cond_6
    invoke-virtual {p2}, Landroid/widget/TextView;->getImeOptions()I

    move-result p1

    and-int/2addr p1, v3

    if-ne p1, v3, :cond_8

    invoke-virtual {p0}, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->i()V

    invoke-virtual {p0, v10}, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->d(Z)V

    goto :goto_1

    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->keyboard:I

    :goto_0
    move v9, v10

    :cond_8
    :goto_1
    return v9

    :goto_2
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-eq p3, v9, :cond_9

    goto :goto_3

    :cond_9
    if-eq p2, v8, :cond_d

    if-eq p2, v7, :cond_f

    if-eq p2, v6, :cond_a

    if-eq p2, v5, :cond_a

    goto :goto_3

    :cond_a
    check-cast p0, Landroidx/picker/widget/a2;

    iget-boolean p2, p0, Landroidx/picker/widget/a2;->x:Z

    if-eqz p2, :cond_f

    move-object p2, p1

    check-cast p2, Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/TextView;->getImeOptions()I

    move-result p3

    and-int/2addr p3, v4

    if-ne p3, v4, :cond_c

    invoke-static {}, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;

    move-result-object p2

    iget-object p0, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    invoke-virtual {p2, p0, p1, v2}, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_b

    goto :goto_4

    :cond_b
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    goto :goto_4

    :cond_c
    invoke-virtual {p2}, Landroid/widget/TextView;->getImeOptions()I

    move-result p1

    and-int/2addr p1, v3

    if-ne p1, v3, :cond_f

    invoke-static {p0}, Landroidx/picker/widget/a2;->b(Landroidx/picker/widget/a2;)V

    invoke-virtual {p0, v10}, Landroidx/picker/widget/a2;->g(Z)V

    goto :goto_4

    :cond_d
    check-cast p0, Landroidx/picker/widget/a2;

    iget-object p0, p0, Landroidx/picker/widget/u1;->a:Landroidx/picker/widget/SeslTimePicker;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->keyboard:I

    if-eq p0, v1, :cond_e

    goto :goto_4

    :cond_e
    :goto_3
    move v9, v10

    :cond_f
    :goto_4
    return v9

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
