.class public final Lm6/a;
.super Lxn/s;
.source "SourceFile"


# instance fields
.field public final synthetic l:I

.field public final synthetic m:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lm6/a;->l:I

    iput-object p2, p0, Lm6/a;->m:Ljava/lang/Object;

    invoke-direct {p0}, Lxn/s;-><init>()V

    return-void
.end method


# virtual methods
.method public final T(I)V
    .locals 0

    iget p1, p0, Lm6/a;->l:I

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    return-void

    :goto_0
    iget-object p0, p0, Lm6/a;->m:Ljava/lang/Object;

    check-cast p0, Lr6/m;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lr6/m;->d:Z

    iget-object p0, p0, Lr6/m;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lr6/l;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lr6/l;->a()V

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final U(Landroid/graphics/Typeface;Z)V
    .locals 0

    iget p1, p0, Lm6/a;->l:I

    iget-object p0, p0, Lm6/a;->m:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Lcom/google/android/material/chip/Chip;

    iget-object p1, p0, Lcom/google/android/material/chip/Chip;->k:Lm6/e;

    iget-boolean p2, p1, Lm6/e;->J0:Z

    if-eqz p2, :cond_0

    iget-object p1, p1, Lm6/e;->K:Ljava/lang/CharSequence;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :goto_1
    if-eqz p2, :cond_1

    goto :goto_2

    :cond_1
    check-cast p0, Lr6/m;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lr6/m;->d:Z

    iget-object p0, p0, Lr6/m;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lr6/l;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Lr6/l;->a()V

    :cond_2
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
