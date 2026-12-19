.class public final Lw8/z;
.super Lk/d;
.source "SourceFile"


# instance fields
.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(Lf3/d0;I)V
    .locals 0

    iput p2, p0, Lw8/z;->d:I

    invoke-direct {p0, p1}, Lk/d;-><init>(Lf3/d0;)V

    return-void
.end method


# virtual methods
.method public final e()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lw8/z;->d:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "UPDATE item SET icon = null"

    return-object p0

    :pswitch_0
    const-string p0, "UPDATE item SET icon = null WHERE length(icon) > (1024*1024)"

    return-object p0

    :pswitch_1
    const-string p0, "DELETE FROM multi_display_position"

    return-object p0

    :pswitch_2
    const-string p0, "DELETE FROM item_group"

    return-object p0

    :pswitch_3
    const-string p0, "DELETE FROM item"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
