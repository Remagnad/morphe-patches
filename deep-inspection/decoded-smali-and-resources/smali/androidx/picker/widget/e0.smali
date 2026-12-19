.class public final Landroidx/picker/widget/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/picker/widget/e0;->e:I

    iput-object p2, p0, Landroidx/picker/widget/e0;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 3

    iget v0, p0, Landroidx/picker/widget/e0;->e:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object p0, p0, Landroidx/picker/widget/e0;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    if-eqz p2, :cond_0

    check-cast p0, Landroidx/picker/widget/SeslDatePicker;

    iget p1, p0, Landroidx/picker/widget/SeslDatePicker;->x:I

    if-ne p1, v2, :cond_0

    invoke-virtual {p0, v1}, Landroidx/picker/widget/SeslDatePicker;->setEditTextMode(Z)V

    :cond_0
    return-void

    :pswitch_1
    if-nez p2, :cond_1

    check-cast p0, Landroidx/picker/widget/SeslDatePicker;

    sget-object p1, Landroidx/picker/widget/SeslDatePicker;->x0:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p0}, Landroidx/picker/widget/SeslDatePicker;->l()V

    :cond_1
    return-void

    :goto_0
    if-eqz p2, :cond_2

    check-cast p0, Landroidx/picker/widget/e1;

    invoke-virtual {p0, v2}, Landroidx/picker/widget/e1;->W(Z)V

    iget-object p0, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->selectAll()V

    goto :goto_2

    :cond_2
    check-cast p0, Landroidx/picker/widget/e1;

    iget-object p2, p0, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {p2, v1, v1}, Landroid/widget/EditText;->setSelection(II)V

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->p(Ljava/lang/String;)I

    move-result p2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    iget p1, p0, Landroidx/picker/widget/e1;->o:I

    if-ne p1, p2, :cond_3

    goto :goto_1

    :cond_3
    iget p1, p0, Landroidx/picker/widget/e1;->p:I

    if-eq p1, v2, :cond_5

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->q:Z

    if-eqz v0, :cond_5

    rem-int p1, p2, p1

    if-nez p1, :cond_4

    move v1, v2

    :cond_4
    invoke-virtual {p0, v1}, Landroidx/picker/widget/e1;->b(Z)V

    :cond_5
    invoke-virtual {p0, p2, v2}, Landroidx/picker/widget/e1;->k0(IZ)V

    goto :goto_2

    :cond_6
    :goto_1
    iget p1, p0, Landroidx/picker/widget/e1;->p:I

    if-eq p1, v2, :cond_8

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->q:Z

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->r:Z

    if-eqz v0, :cond_8

    rem-int/2addr p2, p1

    if-nez p2, :cond_7

    move v1, v2

    :cond_7
    invoke-virtual {p0, v1}, Landroidx/picker/widget/e1;->b(Z)V

    goto :goto_2

    :cond_8
    invoke-virtual {p0}, Landroidx/picker/widget/e1;->r0()Z

    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
