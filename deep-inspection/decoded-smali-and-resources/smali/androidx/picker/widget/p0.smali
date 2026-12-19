.class public final Landroidx/picker/widget/p0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/picker/widget/p0;->e:I

    iput-object p2, p0, Landroidx/picker/widget/p0;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    iget p1, p0, Landroidx/picker/widget/p0;->e:I

    iget-object p0, p0, Landroidx/picker/widget/p0;->h:Ljava/lang/Object;

    const/4 p3, 0x6

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    if-ne p2, p3, :cond_0

    check-cast p0, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;

    invoke-virtual {p0}, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->i()V

    invoke-virtual {p0, v0}, Landroidx/picker/widget/SeslDatePickerSpinnerLayout;->d(Z)V

    :cond_0
    return v0

    :goto_0
    if-ne p2, p3, :cond_2

    check-cast p0, Landroidx/picker/widget/a2;

    iget-boolean p1, p0, Landroidx/picker/widget/a2;->g:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Landroidx/picker/widget/a2;->i:Landroidx/picker/widget/SeslNumberPicker;

    iget-object p2, p1, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p2}, Landroidx/picker/widget/e1;->t()Z

    move-result p2

    if-nez p2, :cond_1

    invoke-virtual {p1}, Landroidx/picker/widget/SeslNumberPicker;->getValue()I

    move-result p2

    rem-int/lit8 p2, p2, 0x5

    if-eqz p2, :cond_1

    iget-object p1, p1, Landroidx/picker/widget/SeslNumberPicker;->e:Landroidx/picker/widget/e1;

    invoke-virtual {p1, v0}, Landroidx/picker/widget/e1;->b(Z)V

    :cond_1
    invoke-static {p0}, Landroidx/picker/widget/a2;->b(Landroidx/picker/widget/a2;)V

    invoke-virtual {p0, v0}, Landroidx/picker/widget/a2;->g(Z)V

    :cond_2
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
