.class public final Lq7/b;
.super Lq7/y;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lq7/v;


# direct methods
.method public synthetic constructor <init>(Lq7/v;I)V
    .locals 0

    iput p2, p0, Lq7/b;->e:I

    iput-object p1, p0, Lq7/b;->h:Lq7/v;

    invoke-direct {p0}, Lq7/y;-><init>()V

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 2

    iget v0, p0, Lq7/b;->e:I

    iget-object p0, p0, Lq7/b;->h:Lq7/v;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lq7/c;

    check-cast p0, Lq7/y0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lq7/t0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lq7/t0;-><init>(Lq7/y0;I)V

    return-object v0

    :goto_0
    check-cast p0, Lq7/i;

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    check-cast p0, Lq7/y0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lq7/t0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lq7/t0;-><init>(Lq7/y0;I)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final s()Lq7/v;
    .locals 1

    iget v0, p0, Lq7/b;->e:I

    iget-object p0, p0, Lq7/b;->h:Lq7/v;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lq7/c;

    return-object p0

    :goto_0
    check-cast p0, Lq7/i;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final size()I
    .locals 4

    iget v0, p0, Lq7/b;->e:I

    iget-object p0, p0, Lq7/b;->h:Lq7/v;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Lq7/c;

    check-cast p0, Lq7/y0;

    sget-object v0, Lq7/w0;->h:Lq7/v0;

    invoke-virtual {p0, v0}, Lq7/y0;->v(Lq7/w0;)J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const p0, 0x7fffffff

    goto :goto_0

    :cond_0
    const-wide/32 v2, -0x80000000

    cmp-long p0, v0, v2

    if-gez p0, :cond_1

    const/high16 p0, -0x80000000

    goto :goto_0

    :cond_1
    long-to-int p0, v0

    :goto_0
    return p0

    :goto_1
    check-cast p0, Lq7/i;

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0}, Lq7/c;->entrySet()Ljava/util/Set;

    move-result-object p0

    check-cast p0, Lq7/b;

    invoke-virtual {p0}, Lq7/b;->size()I

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
