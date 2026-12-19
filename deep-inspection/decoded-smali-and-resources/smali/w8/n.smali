.class public final Lw8/n;
.super Lk/d;
.source "SourceFile"


# instance fields
.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/data/db/IconDB;I)V
    .locals 0

    iput p2, p0, Lw8/n;->d:I

    invoke-direct {p0, p1}, Lk/d;-><init>(Lf3/d0;)V

    return-void
.end method


# virtual methods
.method public final e()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lw8/n;->d:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "DELETE FROM icon"

    return-object p0

    :pswitch_0
    const-string p0, "DELETE FROM icon WHERE component_name LIKE ? || \'/%\' AND profile_id = ?"

    return-object p0

    :pswitch_1
    const-string p0, "DELETE FROM icon WHERE component_name = ? AND profile_id = ?"

    return-object p0

    :pswitch_2
    const-string p0, "DELETE FROM icon WHERE profile_id = ?"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
