.class public final Lw8/f;
.super Lk/d;
.source "SourceFile"


# instance fields
.field public final synthetic d:I


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/data/db/IconDB;I)V
    .locals 0

    iput p2, p0, Lw8/f;->d:I

    invoke-direct {p0, p1}, Lk/d;-><init>(Lf3/d0;)V

    return-void
.end method


# virtual methods
.method public final e()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lw8/f;->d:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "DELETE FROM denylist WHERE length(icon) > (1024*1024)"

    return-object p0

    :pswitch_0
    const-string p0, "DELETE FROM denylist"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
