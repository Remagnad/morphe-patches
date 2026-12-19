.class public final Llf/t;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Llf/u;


# direct methods
.method public synthetic constructor <init>(Llf/u;I)V
    .locals 0

    iput p2, p0, Llf/t;->e:I

    iput-object p1, p0, Llf/t;->h:Llf/u;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Integer;
    .locals 3

    iget v0, p0, Llf/t;->e:I

    iget-object p0, p0, Llf/t;->h:Llf/u;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    iget v0, p0, Llf/u;->c1:I

    const v1, 0x7f0900f7

    .line 2
    invoke-virtual {p0, v1, v0}, Llf/r;->P(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 3
    :pswitch_1
    iget-object v0, p0, Llf/r;->k0:Lmm/j;

    .line 4
    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 5
    iget v1, p0, Llf/u;->h1:I

    add-int/2addr v0, v1

    .line 6
    iget v1, p0, Llf/u;->c1:I

    const v2, 0x7f0901ab

    .line 7
    invoke-virtual {p0, v2, v1}, Llf/r;->P(II)I

    move-result p0

    add-int/2addr p0, v0

    .line 8
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 9
    :goto_0
    invoke-virtual {p0}, Llf/u;->T()I

    move-result v0

    .line 10
    iget p0, p0, Llf/u;->b1:I

    add-int/2addr v0, p0

    .line 11
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget v0, p0, Llf/t;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 12
    :pswitch_0
    new-instance v0, Landroid/graphics/Point;

    .line 13
    iget-object p0, p0, Llf/t;->h:Llf/u;

    iget v1, p0, Llf/z;->u0:I

    .line 14
    iget v2, p0, Llf/z;->L0:I

    sub-int/2addr v1, v2

    .line 15
    invoke-virtual {p0}, Llf/r;->h()I

    move-result v2

    sub-int/2addr v1, v2

    .line 16
    iget v2, p0, Llf/u;->c1:I

    .line 17
    invoke-virtual {p0}, Llf/u;->f()I

    move-result v3

    sub-int/2addr v2, v3

    .line 18
    iget p0, p0, Llf/u;->f1:I

    sub-int/2addr v2, p0

    .line 19
    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    return-object v0

    .line 20
    :pswitch_1
    invoke-virtual {p0}, Llf/t;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 21
    :pswitch_2
    invoke-virtual {p0}, Llf/t;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 22
    :goto_0
    invoke-virtual {p0}, Llf/t;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
