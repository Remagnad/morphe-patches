.class public final Landroidx/picker3/widget/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroidx/picker3/widget/SeslColorPicker;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker3/widget/SeslColorPicker;I)V
    .locals 0

    iput p2, p0, Landroidx/picker3/widget/j;->a:I

    iput-object p1, p0, Landroidx/picker3/widget/j;->b:Landroidx/picker3/widget/SeslColorPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 8

    iget v0, p0, Landroidx/picker3/widget/j;->a:I

    const/4 v1, 0x0

    const-string v2, ""

    const-string v3, "%d"

    iget-object p0, p0, Landroidx/picker3/widget/j;->b:Landroidx/picker3/widget/SeslColorPicker;

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    if-eqz p3, :cond_0

    iput-boolean v4, p0, Landroidx/picker3/widget/SeslColorPicker;->k:Z

    iput-boolean v4, p0, Landroidx/picker3/widget/SeslColorPicker;->S:Z

    :cond_0
    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getProgress()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getMax()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p3, v0

    iget-object v0, p0, Landroidx/picker3/widget/SeslColorPicker;->D:Landroidx/picker3/widget/SeslColorSpectrumView;

    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getProgress()I

    move-result p1

    iput p1, v0, Landroidx/picker3/widget/SeslColorSpectrumView;->C:I

    if-ltz p2, :cond_1

    iget-boolean p1, p0, Landroidx/picker3/widget/SeslColorPicker;->Q:Z

    if-ne p1, v4, :cond_1

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->J:Landroid/widget/EditText;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v1

    invoke-static {v5, v3, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->J:Landroid/widget/EditText;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1
    iget-boolean p1, p0, Landroidx/picker3/widget/SeslColorPicker;->U:Z

    if-eqz p1, :cond_2

    iput-boolean v4, p0, Landroidx/picker3/widget/SeslColorPicker;->V:Z

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->J:Landroid/widget/EditText;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->J:Landroid/widget/EditText;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    iput-boolean v1, p0, Landroidx/picker3/widget/SeslColorPicker;->V:Z

    :cond_2
    iget-boolean p1, p0, Landroidx/picker3/widget/SeslColorPicker;->W:Z

    iget-object p2, p0, Landroidx/picker3/widget/SeslColorPicker;->j:Landroidx/picker/widget/c0;

    if-nez p1, :cond_3

    invoke-virtual {p2, p3}, Landroidx/picker/widget/c0;->d(F)V

    :cond_3
    invoke-virtual {p2}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-boolean p3, p0, Landroidx/picker3/widget/SeslColorPicker;->R:Z

    if-eqz p3, :cond_4

    invoke-virtual {p0, p1}, Landroidx/picker3/widget/SeslColorPicker;->g(I)V

    iput-boolean v1, p0, Landroidx/picker3/widget/SeslColorPicker;->R:Z

    :cond_4
    iget-object p3, p0, Landroidx/picker3/widget/SeslColorPicker;->w:Landroid/graphics/drawable/GradientDrawable;

    if-eqz p3, :cond_5

    invoke-virtual {p3, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_5
    iget-object p3, p0, Landroidx/picker3/widget/SeslColorPicker;->z:Landroidx/picker3/widget/SeslOpacitySeekBar;

    if-eqz p3, :cond_6

    iget p2, p2, Landroidx/picker/widget/c0;->c:I

    invoke-virtual {p3, p1, p2}, Landroidx/picker3/widget/SeslOpacitySeekBar;->a(II)V

    :cond_6
    iget-object p0, p0, Landroidx/picker3/widget/SeslColorPicker;->o:Landroidx/picker3/widget/k;

    if-eqz p0, :cond_7

    check-cast p0, Ln0/f;

    invoke-virtual {p0, p1}, Ln0/f;->e(I)V

    :cond_7
    return-void

    :goto_0
    if-eqz p3, :cond_8

    iput-boolean v4, p0, Landroidx/picker3/widget/SeslColorPicker;->k:Z

    :cond_8
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->j:Landroidx/picker/widget/c0;

    invoke-virtual {p1, p2}, Landroidx/picker/widget/c0;->b(I)V

    if-ltz p2, :cond_9

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->K:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v4, :cond_9

    mul-int/lit8 p2, p2, 0x64

    int-to-float p1, p2

    const/high16 p2, 0x437f0000    # 255.0f

    div-float/2addr p1, p2

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-int p1, p1

    iget-object p2, p0, Landroidx/picker3/widget/SeslColorPicker;->K:Landroid/widget/EditText;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v1

    invoke-static {v0, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_9
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->j:Landroidx/picker/widget/c0;

    invoke-virtual {p1}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_b

    iget-object p2, p0, Landroidx/picker3/widget/SeslColorPicker;->w:Landroid/graphics/drawable/GradientDrawable;

    if-eqz p2, :cond_a

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_a
    iget-object p0, p0, Landroidx/picker3/widget/SeslColorPicker;->o:Landroidx/picker3/widget/k;

    if-eqz p0, :cond_b

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    check-cast p0, Ln0/f;

    invoke-virtual {p0, p1}, Ln0/f;->e(I)V

    :cond_b
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    iget p1, p0, Landroidx/picker3/widget/j;->a:I

    const/4 v0, 0x0

    const-string v1, "input_method"

    iget-object p0, p0, Landroidx/picker3/widget/j;->b:Landroidx/picker3/widget/SeslColorPicker;

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->P:Landroid/widget/EditText;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    :cond_0
    :try_start_0
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->h:Landroid/content/Context;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    invoke-virtual {p1, p0, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void

    :goto_1
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->P:Landroid/widget/EditText;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    :cond_1
    :try_start_1
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->h:Landroid/content/Context;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    invoke-virtual {p1, p0, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    iget p1, p0, Landroidx/picker3/widget/j;->a:I

    packed-switch p1, :pswitch_data_0

    return-void

    :pswitch_0
    iget-object p0, p0, Landroidx/picker3/widget/j;->b:Landroidx/picker3/widget/SeslColorPicker;

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/picker3/widget/SeslColorPicker;->S:Z

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
