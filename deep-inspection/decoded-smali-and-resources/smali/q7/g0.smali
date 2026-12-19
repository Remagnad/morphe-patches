.class public final Lq7/g0;
.super Lq7/q;
.source "SourceFile"


# instance fields
.field public final transient j:Lq7/p;

.field public final transient k:Lq7/o;


# direct methods
.method public constructor <init>(Lq7/p;Lq7/h0;)V
    .locals 0

    invoke-direct {p0}, Lq7/q;-><init>()V

    iput-object p1, p0, Lq7/g0;->j:Lq7/p;

    iput-object p2, p0, Lq7/g0;->k:Lq7/o;

    return-void
.end method


# virtual methods
.method public final contains(Ljava/lang/Object;)Z
    .locals 0

    iget-object p0, p0, Lq7/g0;->j:Lq7/p;

    invoke-virtual {p0, p1}, Lq7/p;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    const/4 v0, 0x0

    iget-object p0, p0, Lq7/g0;->k:Lq7/o;

    invoke-virtual {p0, v0}, Lq7/o;->w(I)Lq7/m;

    move-result-object p0

    return-object p0
.end method

.method public final s([Ljava/lang/Object;)I
    .locals 0

    iget-object p0, p0, Lq7/g0;->k:Lq7/o;

    invoke-virtual {p0, p1}, Lq7/o;->s([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final size()I
    .locals 0

    iget-object p0, p0, Lq7/g0;->j:Lq7/p;

    check-cast p0, Lq7/i0;

    iget p0, p0, Lq7/i0;->l:I

    return p0
.end method
