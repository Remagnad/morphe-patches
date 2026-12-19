.class public final Landroidx/picker/widget/r0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;


# instance fields
.field public final e:I

.field public final h:I

.field public final i:I

.field public final j:I

.field public k:Ljava/lang/String;

.field public l:I

.field public final m:Z

.field public final synthetic n:Landroidx/picker/widget/SeslDatePickerSpinnerLayout;


# direct methods
.method public constructor <init>(Landroidx/picker/widget/SeslDatePickerSpinnerLayout;IIZ)V
    .locals 0

    iput-object p1, p0, Landroidx/picker/widget/r0;->n:Landroidx/picker/widget/SeslDatePickerSpinnerLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Landroidx/picker/widget/r0;->l:I

    iput p2, p0, Landroidx/picker/widget/r0;->e:I

    iput p3, p0, Landroidx/picker/widget/r0;->h:I

    iput-boolean p4, p0, Landroidx/picker/widget/r0;->m:Z

    add-int/lit8 p1, p3, -0x1

    iput p1, p0, Landroidx/picker/widget/r0;->j:I

    const/4 p2, 0x2

    if-gez p1, :cond_0

    iput p2, p0, Landroidx/picker/widget/r0;->j:I

    :cond_0
    add-int/lit8 p3, p3, 0x1

    if-le p3, p2, :cond_1

    const/4 p3, -0x1

    :cond_1
    iput p3, p0, Landroidx/picker/widget/r0;->i:I

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    iget-object v0, p0, Landroidx/picker/widget/r0;->n:Landroidx/picker/widget/SeslDatePickerSpinnerLayout;

    iget-object v1, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->h:Landroid/content/Context;

    const-string v2, "accessibility"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityManager;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, p0, Landroidx/picker/widget/r0;->i:I

    if-ltz v1, :cond_2

    iget-object v2, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->B:[Landroid/widget/EditText;

    iget v3, p0, Landroidx/picker/widget/r0;->j:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Landroid/view/View;->isFocused()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->B:[Landroid/widget/EditText;

    aget-object v1, v2, v1

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    :cond_1
    iget-object v1, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->B:[Landroid/widget/EditText;

    iget p0, p0, Landroidx/picker/widget/r0;->h:I

    aget-object v1, v1, p0

    invoke-virtual {v1}, Landroid/view/View;->isFocused()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v0, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->B:[Landroid/widget/EditText;

    aget-object p0, v0, p0

    invoke-virtual {p0}, Landroid/view/View;->clearFocus()V

    :cond_2
    return-void
.end method

.method public final afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    sget p1, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->D:I

    iget-object p0, p0, Landroidx/picker/widget/r0;->n:Landroidx/picker/widget/SeslDatePickerSpinnerLayout;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final b(ILjava/lang/String;)V
    .locals 2

    iget-object v0, p0, Landroidx/picker/widget/r0;->n:Landroidx/picker/widget/SeslDatePickerSpinnerLayout;

    iget-object v1, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->B:[Landroid/widget/EditText;

    iget p0, p0, Landroidx/picker/widget/r0;->h:I

    aget-object v1, v1, p0

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p1, :cond_0

    iget-object p2, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->B:[Landroid/widget/EditText;

    aget-object p0, p2, p0

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_0
    iget-object p0, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->z:Landroid/widget/Toast;

    if-nez p0, :cond_1

    iget-object p0, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->h:Landroid/content/Context;

    iget-object p1, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->y:Ljava/lang/String;

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    iput-object p0, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->z:Landroid/widget/Toast;

    iget-object p0, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->h:Landroid/content/Context;

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const p1, 0x7f0d017c

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    const p1, 0x7f0a0308

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object p2, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->y:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->z:Landroid/widget/Toast;

    invoke-virtual {p1, p0}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    :cond_1
    iget-object p0, v0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->z:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public final beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    invoke-static {p1}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    sget p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->D:I

    iget-object p2, p0, Landroidx/picker/widget/r0;->n:Landroidx/picker/widget/SeslDatePickerSpinnerLayout;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/widget/r0;->k:Ljava/lang/String;

    iput p4, p0, Landroidx/picker/widget/r0;->l:I

    return-void
.end method

.method public final onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 11

    invoke-static {p1}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    sget p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->D:I

    iget-object p2, p0, Landroidx/picker/widget/r0;->n:Landroidx/picker/widget/SeslDatePickerSpinnerLayout;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p3

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p4, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->B:[Landroid/widget/EditText;

    iget v0, p0, Landroidx/picker/widget/r0;->h:I

    aget-object v1, p4, v0

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_1

    const-string v2, "onClick"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "onLongClick"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    return-void

    :cond_1
    aget-object p4, p4, v0

    invoke-virtual {p4}, Landroid/view/View;->isFocused()Z

    move-result p4

    if-nez p4, :cond_2

    return-void

    :cond_2
    const/4 p4, 0x0

    const/4 v0, 0x1

    iget-object v1, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->q:Landroidx/picker/widget/SeslNumberPicker;

    iget-boolean v2, p0, Landroidx/picker/widget/r0;->m:Z

    const/16 v3, 0xa

    const/4 v4, 0x2

    iget v5, p0, Landroidx/picker/widget/r0;->e:I

    const-string v6, ""

    if-eqz v2, :cond_14

    invoke-virtual {p2}, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->k()Z

    move-result v2

    if-eqz v2, :cond_8

    iget v2, p0, Landroidx/picker/widget/r0;->l:I

    if-ne v2, v0, :cond_8

    invoke-virtual {v1}, Landroidx/picker/widget/SeslNumberPicker;->getMinValue()I

    move-result p2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-ne p3, v5, :cond_5

    if-ge v1, p2, :cond_4

    invoke-virtual {p1, p4}, Ljava/lang/String;->charAt(I)C

    move-result p2

    invoke-static {p2}, Ljava/lang/Character;->getNumericValue(C)I

    move-result p2

    if-ge p2, v4, :cond_3

    invoke-virtual {p1, p4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroidx/picker/widget/r0;->b(ILjava/lang/String;)V

    goto :goto_0

    :cond_3
    invoke-virtual {p0, p4, v6}, Landroidx/picker/widget/r0;->b(ILjava/lang/String;)V

    :goto_0
    return-void

    :cond_4
    invoke-virtual {p0}, Landroidx/picker/widget/r0;->a()V

    goto/16 :goto_d

    :cond_5
    if-lez p3, :cond_29

    const-string p3, "0"

    if-lt p2, v3, :cond_6

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0, p4, v6}, Landroidx/picker/widget/r0;->b(ILjava/lang/String;)V

    return-void

    :cond_6
    const-string v0, "1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    if-ge v1, p2, :cond_7

    invoke-virtual {p0, p4, v6}, Landroidx/picker/widget/r0;->b(ILjava/lang/String;)V

    return-void

    :cond_7
    invoke-virtual {p0}, Landroidx/picker/widget/r0;->a()V

    goto/16 :goto_d

    :cond_8
    iget-object v1, p0, Landroidx/picker/widget/r0;->k:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9

    invoke-virtual {v1, p4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_9

    move v1, v0

    goto :goto_1

    :cond_9
    move v1, p4

    :goto_1
    if-nez v1, :cond_29

    iget-object v1, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->n:Ljava/util/Locale;

    const-string v2, "fa"

    if-lt p3, v5, :cond_f

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p3

    const-string v1, "ar"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, "ur"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_a

    goto :goto_2

    :cond_a
    move p3, p4

    goto :goto_3

    :cond_b
    :goto_2
    move p3, v0

    :goto_3
    if-eqz p3, :cond_e

    iget-object p3, p0, Landroidx/picker/widget/r0;->k:Ljava/lang/String;

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_29

    move p3, p4

    :goto_4
    iget v1, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->m:I

    if-ge p3, v1, :cond_d

    iget-object v1, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->x:[Ljava/lang/String;

    aget-object v1, v1, p3

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    move p4, v0

    goto :goto_5

    :cond_c
    add-int/lit8 p3, p3, 0x1

    goto :goto_4

    :cond_d
    :goto_5
    if-eqz p4, :cond_29

    invoke-virtual {p0}, Landroidx/picker/widget/r0;->a()V

    goto/16 :goto_d

    :cond_e
    invoke-virtual {p0}, Landroidx/picker/widget/r0;->a()V

    goto/16 :goto_d

    :cond_f
    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p2

    const-string v3, "hi"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "ta"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "ml"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "te"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "or"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "ne"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "as"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "bn"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "gu"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "si"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "pa"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "kn"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "mr"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_10

    goto :goto_6

    :cond_10
    move p2, p4

    goto :goto_7

    :cond_11
    :goto_6
    move p2, v0

    :goto_7
    if-nez p2, :cond_12

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_29

    :cond_12
    if-lez p3, :cond_29

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_13

    invoke-virtual {p1, p4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->isDigit(C)Z

    move-result p1

    if-eqz p1, :cond_13

    move p4, v0

    :cond_13
    if-nez p4, :cond_29

    invoke-virtual {p0}, Landroidx/picker/widget/r0;->a()V

    goto/16 :goto_d

    :cond_14
    iget v2, p0, Landroidx/picker/widget/r0;->l:I

    if-ne v2, v0, :cond_29

    iget-object v2, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->p:Landroidx/picker/widget/SeslNumberPicker;

    const/4 v7, 0x3

    if-ge v5, v7, :cond_20

    invoke-virtual {v2}, Landroidx/picker/widget/SeslNumberPicker;->getMinValue()I

    move-result v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    iget-object v9, p0, Landroidx/picker/widget/r0;->k:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v9, p3, :cond_17

    if-ne p3, v5, :cond_17

    if-ge v8, v2, :cond_16

    invoke-virtual {p1, p4}, Ljava/lang/String;->charAt(I)C

    move-result p2

    invoke-static {p2}, Ljava/lang/Character;->getNumericValue(C)I

    move-result p2

    const/4 p3, 0x4

    if-ge p2, p3, :cond_15

    invoke-virtual {p1, p4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroidx/picker/widget/r0;->b(ILjava/lang/String;)V

    goto :goto_8

    :cond_15
    invoke-virtual {p0, p4, v6}, Landroidx/picker/widget/r0;->b(ILjava/lang/String;)V

    :goto_8
    return-void

    :cond_16
    invoke-virtual {p0}, Landroidx/picker/widget/r0;->a()V

    goto/16 :goto_d

    :cond_17
    if-lt v2, v3, :cond_18

    if-eqz v8, :cond_1a

    :cond_18
    const/16 p1, 0x14

    if-lt v2, p1, :cond_19

    if-eqz v8, :cond_1a

    if-eq v8, v0, :cond_1a

    :cond_19
    const/16 p1, 0x1e

    if-lt v2, p1, :cond_1b

    if-eqz v8, :cond_1a

    if-eq v8, v0, :cond_1a

    if-ne v8, v4, :cond_1b

    :cond_1a
    invoke-virtual {p0, p4, v6}, Landroidx/picker/widget/r0;->b(ILjava/lang/String;)V

    return-void

    :cond_1b
    if-le v8, v7, :cond_1d

    if-ge v8, v2, :cond_1c

    invoke-virtual {p0, p4, v6}, Landroidx/picker/widget/r0;->b(ILjava/lang/String;)V

    return-void

    :cond_1c
    invoke-virtual {p0}, Landroidx/picker/widget/r0;->a()V

    :cond_1d
    invoke-virtual {p2}, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->k()Z

    move-result p1

    if-eqz p1, :cond_1e

    invoke-virtual {v1}, Landroidx/picker/widget/SeslNumberPicker;->getValue()I

    move-result p1

    sub-int/2addr p1, v0

    goto :goto_9

    :cond_1e
    invoke-virtual {v1}, Landroidx/picker/widget/SeslNumberPicker;->getValue()I

    move-result p1

    :goto_9
    if-ne p1, v0, :cond_29

    if-ne v8, v7, :cond_29

    if-ge v8, v2, :cond_1f

    invoke-virtual {p0, p4, v6}, Landroidx/picker/widget/r0;->b(ILjava/lang/String;)V

    return-void

    :cond_1f
    invoke-virtual {p0}, Landroidx/picker/widget/r0;->a()V

    goto/16 :goto_d

    :cond_20
    iget-object v3, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->r:Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v3}, Landroidx/picker/widget/SeslNumberPicker;->getMinValue()I

    move-result v8

    invoke-virtual {v3}, Landroidx/picker/widget/SeslNumberPicker;->getMaxValue()I

    move-result v3

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    iget-object v10, p0, Landroidx/picker/widget/r0;->k:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v10, p3, :cond_26

    if-ne p3, v5, :cond_26

    if-lt v9, v8, :cond_25

    if-le v9, v3, :cond_21

    goto :goto_c

    :cond_21
    invoke-virtual {p2}, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->k()Z

    move-result p3

    if-eqz p3, :cond_22

    invoke-virtual {v1}, Landroidx/picker/widget/SeslNumberPicker;->getValue()I

    move-result p3

    sub-int/2addr p3, v0

    goto :goto_a

    :cond_22
    invoke-virtual {v1}, Landroidx/picker/widget/SeslNumberPicker;->getValue()I

    move-result p3

    :goto_a
    iget-object v1, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->i:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->clear()V

    iget-object v1, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->i:Ljava/util/Calendar;

    invoke-virtual {v2}, Landroidx/picker/widget/SeslNumberPicker;->getValue()I

    move-result v2

    invoke-virtual {v1, v9, p3, v2}, Ljava/util/Calendar;->set(III)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/Calendar;->clear()V

    iget-object v1, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->j:Ljava/util/Calendar;

    invoke-virtual {v1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iget-object v1, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->j:Ljava/util/Calendar;

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v1

    iget-object v2, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->j:Ljava/util/Calendar;

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {p3, v0, v1, v2}, Ljava/util/Calendar;->set(III)V

    iget-object v0, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->i:Ljava/util/Calendar;

    invoke-virtual {v0, p3}, Ljava/util/Calendar;->before(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_24

    iget-object p3, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->i:Ljava/util/Calendar;

    iget-object p2, p2, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->k:Ljava/util/Calendar;

    invoke-virtual {p3, p2}, Ljava/util/Calendar;->after(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_23

    goto :goto_b

    :cond_23
    invoke-virtual {p0}, Landroidx/picker/widget/r0;->a()V

    goto :goto_d

    :cond_24
    :goto_b
    invoke-virtual {p1, p4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v7, p1}, Landroidx/picker/widget/r0;->b(ILjava/lang/String;)V

    return-void

    :cond_25
    :goto_c
    invoke-virtual {p1, p4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v7, p1}, Landroidx/picker/widget/r0;->b(ILjava/lang/String;)V

    return-void

    :cond_26
    add-int/lit8 p2, p3, -0x1

    int-to-double v1, p2

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v1

    double-to-int v1, v4

    if-eq p3, v0, :cond_27

    invoke-virtual {p1, p4, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    :cond_27
    div-int/2addr v8, v1

    if-lt v9, v8, :cond_28

    div-int/2addr v3, v1

    if-le v9, v3, :cond_29

    :cond_28
    invoke-virtual {p0, p2, v6}, Landroidx/picker/widget/r0;->b(ILjava/lang/String;)V

    :cond_29
    :goto_d
    return-void
.end method
