.class public final Landroidx/picker/widget/y0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/picker/widget/e1;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker/widget/e1;I)V
    .locals 0

    iput p2, p0, Landroidx/picker/widget/y0;->e:I

    iput-object p1, p0, Landroidx/picker/widget/y0;->h:Landroidx/picker/widget/e1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget v0, p0, Landroidx/picker/widget/y0;->e:I

    iget-object v1, p0, Landroidx/picker/widget/y0;->h:Landroidx/picker/widget/e1;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {v1}, Landroidx/picker/widget/e1;->M()V

    return-void

    :pswitch_1
    iget-object v0, v1, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    const-string v2, "input_method"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    iget-boolean v2, v1, Landroidx/picker/widget/e1;->g0:Z

    if-eqz v2, :cond_0

    iget-object v2, v1, Landroidx/picker/widget/e1;->e:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/view/View;->isFocused()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, v1, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslNumberPicker;

    new-instance v1, Landroidx/picker/widget/m1;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p0}, Landroidx/picker/widget/m1;-><init>(ILjava/lang/Object;)V

    const-wide/16 v2, 0x14

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void

    :goto_0
    const/4 p0, 0x1

    iput-boolean p0, v1, Landroidx/picker/widget/e1;->T:Z

    iput-boolean p0, v1, Landroidx/picker/widget/e1;->U:Z

    iget-boolean v0, v1, Landroidx/picker/widget/e1;->q:Z

    xor-int/2addr p0, v0

    invoke-virtual {v1, p0}, Landroidx/picker/widget/e1;->b(Z)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
