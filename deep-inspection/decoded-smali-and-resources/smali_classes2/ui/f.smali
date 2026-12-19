.class public final Lui/f;
.super Lk/d;
.source "SourceFile"


# instance fields
.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(Lf3/d0;I)V
    .locals 0

    iput p2, p0, Lui/f;->d:I

    invoke-direct {p0, p1}, Lk/d;-><init>(Lf3/d0;)V

    return-void
.end method


# virtual methods
.method public final e()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lui/f;->d:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "DELETE FROM item WHERE container_id == ?"

    return-object p0

    :pswitch_0
    const-string p0, "DELETE FROM item WHERE id == ?"

    return-object p0

    :pswitch_1
    const-string p0, "DELETE FROM item"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
