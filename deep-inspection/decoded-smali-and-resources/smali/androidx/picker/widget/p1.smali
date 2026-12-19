.class public final Landroidx/picker/widget/p1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/i;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/picker/widget/p1;->a:I

    iput-object p2, p0, Landroidx/picker/widget/p1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/dynamicanimation/animation/k;FF)V
    .locals 2

    iget v0, p0, Landroidx/picker/widget/p1;->a:I

    const/4 v1, 0x0

    iget-object p0, p0, Landroidx/picker/widget/p1;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Landroidx/picker/widget/t1;

    iget p3, p0, Landroidx/picker/widget/t1;->A:F

    sub-float p3, p2, p3

    iget-boolean v0, p0, Landroidx/picker/widget/t1;->G0:Z

    if-nez v0, :cond_0

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroidx/dynamicanimation/animation/k;->c()V

    invoke-virtual {p0, v1}, Landroidx/picker/widget/t1;->j(I)Z

    goto :goto_0

    :cond_0
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p1

    if-nez p1, :cond_1

    iput-boolean v1, p0, Landroidx/picker/widget/t1;->G0:Z

    :cond_1
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/picker/widget/t1;->J(I)V

    iput p2, p0, Landroidx/picker/widget/t1;->A:F

    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :goto_0
    return-void

    :goto_1
    check-cast p0, Landroidx/picker/widget/e1;

    const/4 v0, 0x0

    cmpl-float v0, p3, v0

    if-lez v0, :cond_2

    goto :goto_2

    :cond_2
    neg-float p3, p3

    :goto_2
    iput p3, p0, Landroidx/picker/widget/e1;->T0:F

    iget p3, p0, Landroidx/picker/widget/e1;->G:F

    sub-float p3, p2, p3

    iget-boolean v0, p0, Landroidx/picker/widget/e1;->S0:Z

    if-nez v0, :cond_3

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroidx/dynamicanimation/animation/k;->c()V

    invoke-virtual {p0, v1}, Landroidx/picker/widget/e1;->l(I)Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Landroidx/picker/widget/e1;->r0()Z

    goto :goto_3

    :cond_3
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p1

    if-nez p1, :cond_4

    iput-boolean v1, p0, Landroidx/picker/widget/e1;->S0:Z

    :cond_4
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/picker/widget/e1;->Q(I)V

    iput p2, p0, Landroidx/picker/widget/e1;->G:F

    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslNumberPicker;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_5
    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
