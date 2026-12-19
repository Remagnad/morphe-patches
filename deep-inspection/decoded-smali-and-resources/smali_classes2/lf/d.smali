.class public final Llf/d;
.super Llf/b;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final f:I

.field public final g:I

.field public final h:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/Point;I)V
    .locals 6

    iput p4, p0, Llf/d;->e:I

    const/4 v0, 0x0

    const/4 v1, 0x6

    const-string v2, "gridStyle"

    const-string v3, "windowBounds"

    const-string v4, "context"

    const/4 v5, 0x1

    if-eq p4, v5, :cond_6

    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Llf/b;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iget p1, p3, Landroid/graphics/Point;->y:I

    if-gt v5, p1, :cond_0

    if-ge p1, v1, :cond_0

    move p1, v5

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    iget p2, p0, Llf/b;->c:I

    if-eqz p1, :cond_1

    const p1, 0x7f090205

    invoke-virtual {p0, p1, p2}, Llf/b;->g(II)I

    move-result p1

    goto :goto_1

    :cond_1
    move p1, v0

    :goto_1
    iput p1, p0, Llf/d;->f:I

    iget p1, p3, Landroid/graphics/Point;->y:I

    if-gt v5, p1, :cond_2

    if-ge p1, v1, :cond_2

    move p1, v5

    goto :goto_2

    :cond_2
    move p1, v0

    :goto_2
    if-eqz p1, :cond_3

    const p1, 0x7f0901a6

    invoke-virtual {p0, p1, p2}, Llf/b;->g(II)I

    move-result p1

    goto :goto_3

    :cond_3
    move p1, v0

    :goto_3
    iput p1, p0, Llf/d;->g:I

    iget p1, p3, Landroid/graphics/Point;->x:I

    if-gt v5, p1, :cond_4

    const/4 p2, 0x5

    if-ge p1, p2, :cond_4

    goto :goto_4

    :cond_4
    move v5, v0

    :goto_4
    if-eqz v5, :cond_5

    goto :goto_5

    :cond_5
    const p1, 0x7f090034

    iget p2, p0, Llf/b;->b:I

    invoke-virtual {p0, p1, p2}, Llf/b;->g(II)I

    move-result p1

    div-int/lit8 v0, p1, 0x2

    :goto_5
    iput v0, p0, Llf/d;->h:I

    return-void

    :cond_6
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Llf/b;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iget p1, p3, Landroid/graphics/Point;->y:I

    if-gt v5, p1, :cond_7

    if-ge p1, v1, :cond_7

    move p1, v5

    goto :goto_6

    :cond_7
    move p1, v0

    :goto_6
    iget p2, p0, Llf/b;->c:I

    if-eqz p1, :cond_8

    const p1, 0x7f0901a7

    invoke-virtual {p0, p1, p2}, Llf/b;->g(II)I

    move-result p1

    goto :goto_7

    :cond_8
    move p1, v0

    :goto_7
    iput p1, p0, Llf/d;->f:I

    iget p1, p3, Landroid/graphics/Point;->x:I

    if-gt v5, p1, :cond_9

    if-ge p1, v1, :cond_9

    move p1, v5

    goto :goto_8

    :cond_9
    move p1, v0

    :goto_8
    if-eqz p1, :cond_a

    const p1, 0x7f090036

    iget p4, p0, Llf/b;->b:I

    invoke-virtual {p0, p1, p4}, Llf/b;->g(II)I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    goto :goto_9

    :cond_a
    move p1, v0

    :goto_9
    iput p1, p0, Llf/d;->g:I

    iget p1, p3, Landroid/graphics/Point;->y:I

    if-gt v5, p1, :cond_b

    if-ge p1, v1, :cond_b

    goto :goto_a

    :cond_b
    move v5, v0

    :goto_a
    if-eqz v5, :cond_c

    const p1, 0x7f09003d

    invoke-virtual {p0, p1, p2}, Llf/b;->g(II)I

    move-result p1

    div-int/lit8 v0, p1, 0x2

    :cond_c
    iput v0, p0, Llf/d;->h:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Llf/d;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Llf/d;->h:I

    return p0

    :goto_0
    iget p0, p0, Llf/d;->g:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Llf/d;->e:I

    packed-switch v0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    iget p0, p0, Llf/d;->h:I

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final c()I
    .locals 1

    iget v0, p0, Llf/d;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Llf/d;->g:I

    return p0

    :goto_0
    iget p0, p0, Llf/d;->f:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final f()I
    .locals 1

    iget v0, p0, Llf/d;->e:I

    packed-switch v0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    iget p0, p0, Llf/d;->f:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
