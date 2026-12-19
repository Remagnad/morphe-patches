.class public final Landroidx/picker/widget/n1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:I

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .locals 0

    iput p2, p0, Landroidx/picker/widget/n1;->e:I

    iput-object p3, p0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    iput p1, p0, Landroidx/picker/widget/n1;->h:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    iget v0, p0, Landroidx/picker/widget/n1;->e:I

    const-wide/16 v1, 0x64

    iget v3, p0, Landroidx/picker/widget/n1;->h:I

    iget-object v4, p0, Landroidx/picker/widget/n1;->i:Ljava/lang/Object;

    const/4 v5, 0x5

    const/4 v6, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_7

    :pswitch_0
    check-cast v4, Landroidx/picker/widget/e1;

    iget v0, v4, Landroidx/picker/widget/e1;->z:I

    if-nez v0, :cond_0

    iput-boolean v6, v4, Landroidx/picker/widget/e1;->n0:Z

    goto :goto_5

    :cond_0
    iput-boolean v6, v4, Landroidx/picker/widget/e1;->m0:Z

    iget-object v1, v4, Landroidx/picker/widget/e1;->o0:Landroid/widget/Scroller;

    iput-object v1, v4, Landroidx/picker/widget/e1;->C:Landroid/widget/Scroller;

    iget v1, v4, Landroidx/picker/widget/e1;->o:I

    iget v2, v4, Landroidx/picker/widget/e1;->m:I

    if-eq v1, v2, :cond_1

    move v7, v0

    goto :goto_0

    :cond_1
    neg-int v7, v0

    :goto_0
    sub-int/2addr v1, v2

    iget-boolean v2, v4, Landroidx/picker/widget/e1;->P:Z

    if-nez v2, :cond_2

    if-ge v1, v5, :cond_2

    move v8, v1

    goto :goto_1

    :cond_2
    move v8, v5

    :goto_1
    if-nez v2, :cond_3

    if-ge v1, v5, :cond_3

    int-to-float v1, v1

    const v2, 0x3ecccccd    # 0.4f

    add-float/2addr v1, v2

    goto :goto_2

    :cond_3
    const v1, 0x40accccd    # 5.4f

    :goto_2
    iget-boolean v2, v4, Landroidx/picker/widget/e1;->e0:Z

    if-eqz v2, :cond_4

    move v8, v7

    goto :goto_3

    :cond_4
    mul-int/2addr v8, v0

    :goto_3
    if-eqz v2, :cond_5

    goto :goto_4

    :cond_5
    int-to-float v0, v0

    mul-float/2addr v0, v1

    float-to-int v7, v0

    :goto_4
    invoke-virtual {v4, v8}, Landroidx/picker/widget/e1;->Q(I)V

    iget-object v0, v4, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Landroidx/picker/widget/n1;

    invoke-direct {v1, v7, v6, p0}, Landroidx/picker/widget/n1;-><init>(IILjava/lang/Object;)V

    int-to-long v2, v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_5
    return-void

    :pswitch_1
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v3, Landroidx/picker/widget/m1;

    invoke-direct {v3, v5, p0}, Landroidx/picker/widget/m1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :pswitch_2
    check-cast v4, Landroidx/picker/widget/t1;

    iget v0, v4, Landroidx/picker/widget/t1;->t:I

    if-nez v0, :cond_6

    iput-boolean v6, v4, Landroidx/picker/widget/t1;->g0:Z

    goto :goto_6

    :cond_6
    iput-boolean v6, v4, Landroidx/picker/widget/t1;->f0:Z

    iget-object v1, v4, Landroidx/picker/widget/t1;->h0:Landroid/widget/Scroller;

    iput-object v1, v4, Landroidx/picker/widget/t1;->w:Landroid/widget/Scroller;

    mul-int/lit8 v1, v0, 0x5

    int-to-double v5, v0

    const-wide v7, 0x401599999999999aL    # 5.4

    mul-double/2addr v5, v7

    double-to-int v0, v5

    invoke-virtual {v4, v1}, Landroidx/picker/widget/t1;->J(I)V

    iget-object v1, v4, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v1, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v2, Landroidx/picker/widget/n1;

    const/4 v4, 0x3

    invoke-direct {v2, v0, v4, p0}, Landroidx/picker/widget/n1;-><init>(IILjava/lang/Object;)V

    int-to-long v3, v3

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_6
    return-void

    :goto_7
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v3, Landroidx/picker/widget/m1;

    invoke-direct {v3, v6, p0}, Landroidx/picker/widget/m1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
