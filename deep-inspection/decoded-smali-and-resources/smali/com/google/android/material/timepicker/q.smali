.class public final Lcom/google/android/material/timepicker/q;
.super Lr6/n;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/google/android/material/timepicker/q;->e:I

    iput-object p2, p0, Lcom/google/android/material/timepicker/q;->h:Ljava/lang/Object;

    invoke-direct {p0}, Lr6/n;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/google/android/material/timepicker/ChipTextInputComboView;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lcom/google/android/material/timepicker/q;->e:I

    .line 2
    invoke-direct {p0, v0, p1}, Lcom/google/android/material/timepicker/q;-><init>(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    iget v0, p0, Lcom/google/android/material/timepicker/q;->e:I

    const/4 v1, 0x0

    iget-object p0, p0, Lcom/google/android/material/timepicker/q;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p0, Lcom/google/android/material/timepicker/s;

    iget-object p0, p0, Lcom/google/android/material/timepicker/s;->h:Lcom/google/android/material/timepicker/l;

    invoke-virtual {p0, v1}, Lcom/google/android/material/timepicker/l;->c(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    check-cast p0, Lcom/google/android/material/timepicker/s;

    iget-object p0, p0, Lcom/google/android/material/timepicker/s;->h:Lcom/google/android/material/timepicker/l;

    invoke-virtual {p0, p1}, Lcom/google/android/material/timepicker/l;->c(I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void

    :pswitch_1
    :try_start_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    check-cast p0, Lcom/google/android/material/timepicker/s;

    iget-object p0, p0, Lcom/google/android/material/timepicker/s;->h:Lcom/google/android/material/timepicker/l;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput v1, p0, Lcom/google/android/material/timepicker/l;->k:I

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    check-cast p0, Lcom/google/android/material/timepicker/s;

    iget-object p0, p0, Lcom/google/android/material/timepicker/s;->h:Lcom/google/android/material/timepicker/l;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    rem-int/lit8 p1, p1, 0x3c

    iput p1, p0, Lcom/google/android/material/timepicker/l;->k:I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :goto_1
    return-void

    :goto_2
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "%02d"

    if-eqz v0, :cond_2

    check-cast p0, Lcom/google/android/material/timepicker/ChipTextInputComboView;

    iget-object p1, p0, Lcom/google/android/material/timepicker/ChipTextInputComboView;->e:Lcom/google/android/material/chip/Chip;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "00"

    invoke-static {p0, v0, v1}, Lcom/google/android/material/timepicker/l;->a(Landroid/content/res/Resources;Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    :cond_2
    check-cast p0, Lcom/google/android/material/timepicker/ChipTextInputComboView;

    iget-object v0, p0, Lcom/google/android/material/timepicker/ChipTextInputComboView;->e:Lcom/google/android/material/chip/Chip;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, p1, v1}, Lcom/google/android/material/timepicker/l;->a(Landroid/content/res/Resources;Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
