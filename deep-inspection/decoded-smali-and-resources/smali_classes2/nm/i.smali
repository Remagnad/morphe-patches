.class public final Lnm/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lvm/a;


# instance fields
.field public final synthetic e:I

.field public final h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lnm/i;->e:I

    iput-object p2, p0, Lnm/i;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lgf/a;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lnm/i;->e:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnm/i;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 2

    iget v0, p0, Lnm/i;->e:I

    iget-object v1, p0, Lnm/i;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v1, Lcn/j;

    invoke-interface {v1}, Lcn/j;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :pswitch_1
    new-instance p0, Lnm/s;

    check-cast v1, Lum/a;

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Iterator;

    invoke-direct {p0, v0}, Lnm/s;-><init>(Ljava/util/Iterator;)V

    return-object p0

    :pswitch_2
    check-cast v1, [Ljava/lang/Object;

    invoke-static {v1}, Lzn/a;->O([Ljava/lang/Object;)Lx0/f;

    move-result-object p0

    return-object p0

    :goto_0
    new-instance v0, Lx0/f;

    invoke-direct {v0, p0}, Lx0/f;-><init>(Lnm/i;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
