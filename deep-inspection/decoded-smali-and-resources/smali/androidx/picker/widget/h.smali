.class public final Landroidx/picker/widget/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/picker/widget/SeslAppPickerSelectLayout;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;I)V
    .locals 0

    iput p2, p0, Landroidx/picker/widget/h;->e:I

    iput-object p1, p0, Landroidx/picker/widget/h;->h:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    iget p1, p0, Landroidx/picker/widget/h;->e:I

    iget-object p0, p0, Landroidx/picker/widget/h;->h:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-boolean p1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->t:Z

    if-eqz p1, :cond_0

    sub-int/2addr p5, p3

    iput p5, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->w:I

    new-instance p1, Landroidx/picker/widget/e;

    const/4 p2, 0x6

    invoke-direct {p1, p0, p2}, Landroidx/picker/widget/e;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void

    :pswitch_1
    iget-boolean p1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->t:Z

    if-eqz p1, :cond_1

    sub-int/2addr p5, p3

    iput p5, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->v:I

    new-instance p1, Landroidx/picker/widget/e;

    const/4 p2, 0x5

    invoke-direct {p1, p0, p2}, Landroidx/picker/widget/e;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void

    :goto_0
    iget-boolean p1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->t:Z

    if-eqz p1, :cond_2

    sub-int/2addr p5, p3

    iput p5, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->u:I

    new-instance p1, Landroidx/picker/widget/e;

    const/4 p2, 0x7

    invoke-direct {p1, p0, p2}, Landroidx/picker/widget/e;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
