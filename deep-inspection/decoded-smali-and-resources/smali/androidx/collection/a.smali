.class public final Landroidx/collection/a;
.super Landroidx/collection/j;
.source "SourceFile"


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/collection/a;->d:I

    iput-object p2, p0, Landroidx/collection/a;->e:Ljava/lang/Object;

    invoke-direct {p0}, Landroidx/collection/j;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget v0, p0, Landroidx/collection/a;->d:I

    iget-object p0, p0, Landroidx/collection/a;->e:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroidx/collection/b;

    invoke-virtual {p0}, Landroidx/collection/k;->clear()V

    return-void

    :goto_0
    check-cast p0, Landroidx/collection/c;

    invoke-virtual {p0}, Landroidx/collection/c;->clear()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(II)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Landroidx/collection/a;->d:I

    iget-object p0, p0, Landroidx/collection/a;->e:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroidx/collection/b;

    iget-object p0, p0, Landroidx/collection/k;->mArray:[Ljava/lang/Object;

    shl-int/lit8 p1, p1, 0x1

    add-int/2addr p1, p2

    aget-object p0, p0, p1

    return-object p0

    :goto_0
    check-cast p0, Landroidx/collection/c;

    iget-object p0, p0, Landroidx/collection/c;->h:[Ljava/lang/Object;

    aget-object p0, p0, p1

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c()Landroidx/collection/b;
    .locals 1

    iget v0, p0, Landroidx/collection/a;->d:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Landroidx/collection/a;->e:Ljava/lang/Object;

    check-cast p0, Landroidx/collection/b;

    return-object p0

    :goto_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "not a map"

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final d()I
    .locals 1

    iget v0, p0, Landroidx/collection/a;->d:I

    iget-object p0, p0, Landroidx/collection/a;->e:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroidx/collection/b;

    iget p0, p0, Landroidx/collection/k;->mSize:I

    return p0

    :goto_0
    check-cast p0, Landroidx/collection/c;

    iget p0, p0, Landroidx/collection/c;->i:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final e(Ljava/lang/Object;)I
    .locals 1

    iget v0, p0, Landroidx/collection/a;->d:I

    iget-object p0, p0, Landroidx/collection/a;->e:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroidx/collection/b;

    invoke-virtual {p0, p1}, Landroidx/collection/k;->indexOfKey(Ljava/lang/Object;)I

    move-result p0

    return p0

    :goto_0
    check-cast p0, Landroidx/collection/c;

    invoke-virtual {p0, p1}, Landroidx/collection/c;->indexOf(Ljava/lang/Object;)I

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final f(I)V
    .locals 1

    iget v0, p0, Landroidx/collection/a;->d:I

    iget-object p0, p0, Landroidx/collection/a;->e:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroidx/collection/b;

    invoke-virtual {p0, p1}, Landroidx/collection/k;->removeAt(I)Ljava/lang/Object;

    return-void

    :goto_0
    check-cast p0, Landroidx/collection/c;

    invoke-virtual {p0, p1}, Landroidx/collection/c;->w(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
