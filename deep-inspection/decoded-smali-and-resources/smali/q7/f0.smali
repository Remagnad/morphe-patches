.class public final Lq7/f0;
.super Lq7/q;
.source "SourceFile"


# instance fields
.field public final transient j:Lq7/p;

.field public final transient k:[Ljava/lang/Object;

.field public final transient l:I

.field public final transient m:I


# direct methods
.method public constructor <init>(Lq7/p;[Ljava/lang/Object;I)V
    .locals 0

    invoke-direct {p0}, Lq7/q;-><init>()V

    iput-object p1, p0, Lq7/f0;->j:Lq7/p;

    iput-object p2, p0, Lq7/f0;->k:[Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, p0, Lq7/f0;->l:I

    iput p3, p0, Lq7/f0;->m:I

    return-void
.end method


# virtual methods
.method public final contains(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Ljava/util/Map$Entry;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lq7/f0;->j:Lq7/p;

    invoke-virtual {p0, v0}, Lq7/p;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    iget-object v0, p0, Lq7/q;->h:Lq7/o;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lq7/f0;->z()Lq7/o;

    move-result-object v0

    iput-object v0, p0, Lq7/q;->h:Lq7/o;

    :cond_0
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lq7/o;->w(I)Lq7/m;

    move-result-object p0

    return-object p0
.end method

.method public final s([Ljava/lang/Object;)I
    .locals 1

    iget-object v0, p0, Lq7/q;->h:Lq7/o;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lq7/f0;->z()Lq7/o;

    move-result-object v0

    iput-object v0, p0, Lq7/q;->h:Lq7/o;

    :cond_0
    invoke-virtual {v0, p1}, Lq7/o;->s([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final size()I
    .locals 0

    iget p0, p0, Lq7/f0;->m:I

    return p0
.end method

.method public final z()Lq7/o;
    .locals 1

    new-instance v0, Lq7/e0;

    invoke-direct {v0, p0}, Lq7/e0;-><init>(Lq7/f0;)V

    return-object v0
.end method
