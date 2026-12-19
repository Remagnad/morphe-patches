.class public final Lzk/c;
.super Lzk/b;
.source "SourceFile"


# instance fields
.field public final synthetic k:I


# direct methods
.method public synthetic constructor <init>(Lzk/g;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, Lzk/c;->k:I

    invoke-direct {p0, p1, v0}, Lzk/c;-><init>(Lzk/g;I)V

    return-void
.end method

.method public synthetic constructor <init>(Lzk/g;I)V
    .locals 0

    .line 2
    iput p2, p0, Lzk/c;->k:I

    invoke-direct {p0, p1}, Lzk/b;-><init>(Lzk/g;)V

    return-void
.end method

.method public synthetic constructor <init>(Lzk/g;Ljava/lang/Object;)V
    .locals 0

    .line 3
    const/4 p2, 0x1

    iput p2, p0, Lzk/c;->k:I

    invoke-direct {p0, p1, p2}, Lzk/c;-><init>(Lzk/g;I)V

    return-void
.end method


# virtual methods
.method public final h()Z
    .locals 3

    iget v0, p0, Lzk/c;->k:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lzk/b;->i:I

    if-ne p0, v2, :cond_0

    move v1, v2

    :cond_0
    return v1

    :goto_0
    iget p0, p0, Lzk/b;->i:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    move v1, v2

    :cond_1
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final i(Landroid/view/MotionEvent;)V
    .locals 1

    iget v0, p0, Lzk/c;->k:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-virtual {p0, v0, p1}, Lzk/b;->c(FF)V

    return-void

    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-virtual {p0, v0, p1}, Lzk/b;->c(FF)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
