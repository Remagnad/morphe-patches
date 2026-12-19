.class public final Llf/v;
.super Llf/b;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final f:I

.field public final g:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/Point;I)V
    .locals 5

    iput p4, p0, Llf/v;->e:I

    const/4 v0, 0x0

    const-string v1, "gridStyle"

    const-string v2, "windowBounds"

    const-string v3, "context"

    const/4 v4, 0x1

    if-eq p4, v4, :cond_4

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Llf/b;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iget p1, p3, Landroid/graphics/Point;->y:I

    const/4 p2, 0x6

    if-gt v4, p1, :cond_0

    if-ge p1, p2, :cond_0

    move p1, v4

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    iget p4, p0, Llf/b;->c:I

    if-eqz p1, :cond_1

    const p1, 0x7f090208

    invoke-virtual {p0, p1, p4}, Llf/b;->g(II)I

    move-result p1

    goto :goto_1

    :cond_1
    move p1, v0

    :goto_1
    iput p1, p0, Llf/v;->f:I

    iget p1, p3, Landroid/graphics/Point;->y:I

    if-gt v4, p1, :cond_2

    if-ge p1, p2, :cond_2

    goto :goto_2

    :cond_2
    move v4, v0

    :goto_2
    if-eqz v4, :cond_3

    const p1, 0x7f0901a9

    invoke-virtual {p0, p1, p4}, Llf/b;->g(II)I

    move-result v0

    :cond_3
    iput v0, p0, Llf/v;->g:I

    return-void

    :cond_4
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Llf/b;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iget p1, p3, Landroid/graphics/Point;->x:I

    const/16 p2, 0xa

    if-gt v4, p1, :cond_5

    if-ge p1, p2, :cond_5

    move p1, v4

    goto :goto_3

    :cond_5
    move p1, v0

    :goto_3
    iget p4, p0, Llf/b;->b:I

    if-eqz p1, :cond_6

    const p1, 0x7f090039

    invoke-virtual {p0, p1, p4}, Llf/b;->g(II)I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    goto :goto_4

    :cond_6
    move p1, v0

    :goto_4
    iput p1, p0, Llf/v;->f:I

    iget p1, p3, Landroid/graphics/Point;->x:I

    if-gt v4, p1, :cond_7

    if-ge p1, p2, :cond_7

    goto :goto_5

    :cond_7
    move v4, v0

    :goto_5
    if-eqz v4, :cond_8

    goto :goto_6

    :cond_8
    const p1, 0x7f0901f5

    invoke-virtual {p0, p1, p4}, Llf/b;->g(II)I

    move-result v0

    :goto_6
    iput v0, p0, Llf/v;->g:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Llf/v;->e:I

    packed-switch v0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    iget p0, p0, Llf/v;->f:I

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final c()I
    .locals 1

    iget v0, p0, Llf/v;->e:I

    packed-switch v0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    iget p0, p0, Llf/v;->g:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final d()I
    .locals 1

    iget v0, p0, Llf/v;->e:I

    packed-switch v0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    iget p0, p0, Llf/v;->g:I

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final f()I
    .locals 1

    iget v0, p0, Llf/v;->e:I

    packed-switch v0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    iget p0, p0, Llf/v;->f:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
