.class public final synthetic Landroidx/picker/widget/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/picker/widget/j;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker/widget/j;I)V
    .locals 0

    iput p2, p0, Landroidx/picker/widget/i;->e:I

    iput-object p1, p0, Landroidx/picker/widget/i;->h:Landroidx/picker/widget/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Landroidx/picker/widget/i;->e:I

    const/4 v1, 0x1

    iget-object p0, p0, Landroidx/picker/widget/i;->h:Landroidx/picker/widget/j;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Landroidx/picker/widget/j;->e:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    invoke-virtual {p0, v1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i(Z)V

    return-void

    :goto_0
    iget-object p0, p0, Landroidx/picker/widget/j;->e:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    invoke-virtual {p0, v1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i(Z)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
