.class public final Lg4/a;
.super Lw0/h;
.source "SourceFile"


# instance fields
.field public final synthetic i:I


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;I)V
    .locals 0

    iput p2, p0, Lg4/a;->i:I

    const/4 p2, 0x4

    invoke-direct {p0, p2, p1}, Lw0/h;-><init>(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final o()Ld4/e;
    .locals 2

    iget v0, p0, Lg4/a;->i:I

    iget-object p0, p0, Lw0/h;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance v0, Ld4/o;

    check-cast p0, Ljava/util/List;

    invoke-direct {v0, p0}, Ld4/o;-><init>(Ljava/util/List;)V

    return-object v0

    :pswitch_1
    new-instance v0, Ld4/j;

    check-cast p0, Ljava/util/List;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Ld4/j;-><init>(Ljava/util/List;I)V

    return-object v0

    :pswitch_2
    new-instance v0, Ld4/j;

    check-cast p0, Ljava/util/List;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Ld4/j;-><init>(Ljava/util/List;I)V

    return-object v0

    :pswitch_3
    new-instance v0, Ld4/k;

    check-cast p0, Ljava/util/List;

    invoke-direct {v0, p0}, Ld4/k;-><init>(Ljava/util/List;)V

    return-object v0

    :pswitch_4
    new-instance v0, Ld4/j;

    check-cast p0, Ljava/util/List;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ld4/j;-><init>(Ljava/util/List;I)V

    return-object v0

    :pswitch_5
    new-instance v0, Ld4/f;

    check-cast p0, Ljava/util/List;

    invoke-direct {v0, p0}, Ld4/f;-><init>(Ljava/util/List;)V

    return-object v0

    :goto_0
    new-instance v0, Ld4/r;

    check-cast p0, Ljava/util/List;

    invoke-direct {v0, p0}, Ld4/r;-><init>(Ljava/util/List;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
