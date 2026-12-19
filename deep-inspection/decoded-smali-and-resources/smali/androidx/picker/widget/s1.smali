.class public final Landroidx/picker/widget/s1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public h:I

.field public i:I

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/picker/widget/s1;->e:I

    iput-object p2, p0, Landroidx/picker/widget/s1;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 3

    iget v0, p0, Landroidx/picker/widget/s1;->e:I

    iget-object v1, p0, Landroidx/picker/widget/s1;->j:Ljava/lang/Object;

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Landroidx/picker/widget/s1;->c()V

    iput v2, p0, Landroidx/picker/widget/s1;->i:I

    iput p1, p0, Landroidx/picker/widget/s1;->h:I

    check-cast v1, Landroidx/picker/widget/t1;

    iget-object p1, v1, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p1, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-static {}, Landroid/view/ViewConfiguration;->getTapTimeout()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, p0, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :goto_0
    invoke-virtual {p0}, Landroidx/picker/widget/s1;->c()V

    iput v2, p0, Landroidx/picker/widget/s1;->i:I

    iput p1, p0, Landroidx/picker/widget/s1;->h:I

    check-cast v1, Landroidx/picker/widget/e1;

    iget-object p1, v1, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p1, Landroidx/picker/widget/SeslNumberPicker;

    invoke-static {}, Landroid/view/ViewConfiguration;->getTapTimeout()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, p0, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(I)V
    .locals 3

    iget v0, p0, Landroidx/picker/widget/s1;->e:I

    iget-object v1, p0, Landroidx/picker/widget/s1;->j:Ljava/lang/Object;

    const/4 v2, 0x2

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Landroidx/picker/widget/s1;->c()V

    iput v2, p0, Landroidx/picker/widget/s1;->i:I

    iput p1, p0, Landroidx/picker/widget/s1;->h:I

    check-cast v1, Landroidx/picker/widget/t1;

    iget-object p1, v1, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p1, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p1, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :goto_0
    invoke-virtual {p0}, Landroidx/picker/widget/s1;->c()V

    iput v2, p0, Landroidx/picker/widget/s1;->i:I

    iput p1, p0, Landroidx/picker/widget/s1;->h:I

    check-cast v1, Landroidx/picker/widget/e1;

    iget-object p1, v1, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p1, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p1, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c()V
    .locals 6

    iget v0, p0, Landroidx/picker/widget/s1;->e:I

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/picker/widget/s1;->j:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v2, Landroidx/picker/widget/t1;

    iget-object v0, v2, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    iget-object v3, v2, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    move-object v4, v3

    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v4

    iput v1, p0, Landroidx/picker/widget/s1;->i:I

    iput v1, p0, Landroidx/picker/widget/s1;->h:I

    move-object v5, v3

    check-cast v5, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v5, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-boolean p0, v2, Landroidx/picker/widget/t1;->R:Z

    if-eqz p0, :cond_0

    iput-boolean v1, v2, Landroidx/picker/widget/t1;->R:Z

    move-object p0, v3

    check-cast p0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget v5, v2, Landroidx/picker/widget/t1;->O:I

    invoke-virtual {p0, v1, v5, v0, v4}, Landroid/view/View;->invalidate(IIII)V

    :cond_0
    iget-boolean p0, v2, Landroidx/picker/widget/t1;->S:Z

    if-eqz p0, :cond_1

    iput-boolean v1, v2, Landroidx/picker/widget/t1;->S:Z

    check-cast v3, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget p0, v2, Landroidx/picker/widget/t1;->N:I

    invoke-virtual {v3, v1, v1, v0, p0}, Landroid/view/View;->invalidate(IIII)V

    :cond_1
    return-void

    :goto_0
    check-cast v2, Landroidx/picker/widget/e1;

    iget-object v0, v2, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    iget-object v3, v2, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    move-object v4, v3

    check-cast v4, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v4}, Landroid/view/View;->getBottom()I

    move-result v4

    iput v1, p0, Landroidx/picker/widget/s1;->i:I

    iput v1, p0, Landroidx/picker/widget/s1;->h:I

    move-object v5, v3

    check-cast v5, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v5, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-boolean p0, v2, Landroidx/picker/widget/e1;->Z:Z

    if-eqz p0, :cond_2

    iput-boolean v1, v2, Landroidx/picker/widget/e1;->Z:Z

    move-object p0, v3

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    iget v5, v2, Landroidx/picker/widget/e1;->X:I

    invoke-virtual {p0, v1, v5, v0, v4}, Landroid/view/View;->invalidate(IIII)V

    :cond_2
    iget-boolean p0, v2, Landroidx/picker/widget/e1;->a0:Z

    if-eqz p0, :cond_3

    iput-boolean v1, v2, Landroidx/picker/widget/e1;->a0:Z

    check-cast v3, Landroidx/picker/widget/SeslNumberPicker;

    iget p0, v2, Landroidx/picker/widget/e1;->W:I

    invoke-virtual {v3, v1, v1, v0, p0}, Landroid/view/View;->invalidate(IIII)V

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final run()V
    .locals 9

    iget v0, p0, Landroidx/picker/widget/s1;->e:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    iget-object v4, p0, Landroidx/picker/widget/s1;->j:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    check-cast v4, Landroidx/picker/widget/t1;

    iget-object v0, v4, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    iget-object v5, v4, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    move-object v6, v5

    check-cast v6, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v6

    iget v7, p0, Landroidx/picker/widget/s1;->i:I

    if-eq v7, v1, :cond_5

    if-eq v7, v3, :cond_0

    goto :goto_0

    :cond_0
    iget v7, p0, Landroidx/picker/widget/s1;->h:I

    if-eq v7, v1, :cond_3

    if-eq v7, v3, :cond_1

    goto :goto_0

    :cond_1
    iget-boolean v3, v4, Landroidx/picker/widget/t1;->S:Z

    if-nez v3, :cond_2

    move-object v3, v5

    check-cast v3, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-static {}, Landroid/view/ViewConfiguration;->getPressedStateDuration()I

    move-result v6

    int-to-long v6, v6

    invoke-virtual {v3, p0, v6, v7}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    iget-boolean p0, v4, Landroidx/picker/widget/t1;->S:Z

    xor-int/2addr p0, v1

    int-to-byte p0, p0

    iput-boolean p0, v4, Landroidx/picker/widget/t1;->S:Z

    check-cast v5, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget p0, v4, Landroidx/picker/widget/t1;->N:I

    invoke-virtual {v5, v2, v2, v0, p0}, Landroid/view/View;->invalidate(IIII)V

    goto :goto_0

    :cond_3
    iget-boolean v3, v4, Landroidx/picker/widget/t1;->R:Z

    if-nez v3, :cond_4

    move-object v3, v5

    check-cast v3, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-static {}, Landroid/view/ViewConfiguration;->getPressedStateDuration()I

    move-result v7

    int-to-long v7, v7

    invoke-virtual {v3, p0, v7, v8}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    iget-boolean p0, v4, Landroidx/picker/widget/t1;->R:Z

    xor-int/2addr p0, v1

    int-to-byte p0, p0

    iput-boolean p0, v4, Landroidx/picker/widget/t1;->R:Z

    check-cast v5, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget p0, v4, Landroidx/picker/widget/t1;->O:I

    invoke-virtual {v5, v2, p0, v0, v6}, Landroid/view/View;->invalidate(IIII)V

    goto :goto_0

    :cond_5
    iget p0, p0, Landroidx/picker/widget/s1;->h:I

    if-eq p0, v1, :cond_7

    if-eq p0, v3, :cond_6

    goto :goto_0

    :cond_6
    iput-boolean v1, v4, Landroidx/picker/widget/t1;->S:Z

    check-cast v5, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget p0, v4, Landroidx/picker/widget/t1;->N:I

    invoke-virtual {v5, v2, v2, v0, p0}, Landroid/view/View;->invalidate(IIII)V

    goto :goto_0

    :cond_7
    iput-boolean v1, v4, Landroidx/picker/widget/t1;->R:Z

    check-cast v5, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget p0, v4, Landroidx/picker/widget/t1;->O:I

    invoke-virtual {v5, v2, p0, v0, v6}, Landroid/view/View;->invalidate(IIII)V

    :goto_0
    return-void

    :goto_1
    check-cast v4, Landroidx/picker/widget/e1;

    iget-object v0, v4, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    iget-object v5, v4, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    move-object v6, v5

    check-cast v6, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v6

    iget v7, p0, Landroidx/picker/widget/s1;->i:I

    if-eq v7, v1, :cond_d

    if-eq v7, v3, :cond_8

    goto :goto_2

    :cond_8
    iget v7, p0, Landroidx/picker/widget/s1;->h:I

    if-eq v7, v1, :cond_b

    if-eq v7, v3, :cond_9

    goto :goto_2

    :cond_9
    iget-boolean v3, v4, Landroidx/picker/widget/e1;->a0:Z

    if-nez v3, :cond_a

    move-object v3, v5

    check-cast v3, Landroidx/picker/widget/SeslNumberPicker;

    invoke-static {}, Landroid/view/ViewConfiguration;->getPressedStateDuration()I

    move-result v6

    int-to-long v6, v6

    invoke-virtual {v3, p0, v6, v7}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_a
    iget-boolean p0, v4, Landroidx/picker/widget/e1;->a0:Z

    xor-int/2addr p0, v1

    int-to-byte p0, p0

    iput-boolean p0, v4, Landroidx/picker/widget/e1;->a0:Z

    check-cast v5, Landroidx/picker/widget/SeslNumberPicker;

    iget p0, v4, Landroidx/picker/widget/e1;->W:I

    invoke-virtual {v5, v2, v2, v0, p0}, Landroid/view/View;->invalidate(IIII)V

    goto :goto_2

    :cond_b
    iget-boolean v3, v4, Landroidx/picker/widget/e1;->Z:Z

    if-nez v3, :cond_c

    move-object v3, v5

    check-cast v3, Landroidx/picker/widget/SeslNumberPicker;

    invoke-static {}, Landroid/view/ViewConfiguration;->getPressedStateDuration()I

    move-result v7

    int-to-long v7, v7

    invoke-virtual {v3, p0, v7, v8}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_c
    iget-boolean p0, v4, Landroidx/picker/widget/e1;->Z:Z

    xor-int/2addr p0, v1

    int-to-byte p0, p0

    iput-boolean p0, v4, Landroidx/picker/widget/e1;->Z:Z

    check-cast v5, Landroidx/picker/widget/SeslNumberPicker;

    iget p0, v4, Landroidx/picker/widget/e1;->X:I

    invoke-virtual {v5, v2, p0, v0, v6}, Landroid/view/View;->invalidate(IIII)V

    goto :goto_2

    :cond_d
    iget p0, p0, Landroidx/picker/widget/s1;->h:I

    if-eq p0, v1, :cond_f

    if-eq p0, v3, :cond_e

    goto :goto_2

    :cond_e
    iput-boolean v1, v4, Landroidx/picker/widget/e1;->a0:Z

    check-cast v5, Landroidx/picker/widget/SeslNumberPicker;

    iget p0, v4, Landroidx/picker/widget/e1;->W:I

    invoke-virtual {v5, v2, v2, v0, p0}, Landroid/view/View;->invalidate(IIII)V

    goto :goto_2

    :cond_f
    iput-boolean v1, v4, Landroidx/picker/widget/e1;->Z:Z

    check-cast v5, Landroidx/picker/widget/SeslNumberPicker;

    iget p0, v4, Landroidx/picker/widget/e1;->X:I

    invoke-virtual {v5, v2, p0, v0, v6}, Landroid/view/View;->invalidate(IIII)V

    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
