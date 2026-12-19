.class public final Lln/i;
.super Lln/g;
.source "SourceFile"


# instance fields
.field public final i:Ljava/util/List;

.field public final j:I

.field public k:I

.field public final l:Lkn/r;


# direct methods
.method public constructor <init>(Lkn/b;Lkn/r;)V
    .locals 1

    const-string v0, "json"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v0}, Lln/g;-><init>(Lkn/b;Lkn/r;Ljava/lang/String;Lhn/g;)V

    iput-object p2, p0, Lln/i;->l:Lkn/r;

    invoke-virtual {p2}, Lkn/r;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-static {p1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lln/i;->i:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    mul-int/lit8 p1, p1, 0x2

    iput p1, p0, Lln/i;->j:I

    const/4 p1, -0x1

    iput p1, p0, Lln/i;->k:I

    return-void
.end method


# virtual methods
.method public final K(Lhn/g;I)Ljava/lang/String;
    .locals 1

    const-string v0, "desc"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    div-int/lit8 p2, p2, 0x2

    iget-object p0, p0, Lln/i;->i:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public final O(Ljava/lang/String;)Lkn/j;
    .locals 1

    const-string v0, "tag"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lln/i;->k:I

    rem-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_0

    new-instance p0, Lkn/m;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lkn/m;-><init>(Ljava/lang/Object;Z)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lln/i;->l:Lkn/r;

    invoke-static {p0, p1}, Lnm/u;->s0(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkn/j;

    :goto_0
    return-object p0
.end method

.method public final Q()Lkn/j;
    .locals 0

    iget-object p0, p0, Lln/i;->l:Lkn/r;

    return-object p0
.end method

.method public final S()Lkn/r;
    .locals 0

    iget-object p0, p0, Lln/i;->l:Lkn/r;

    return-object p0
.end method

.method public final a(Lhn/g;)I
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p1, p0, Lln/i;->k:I

    iget v0, p0, Lln/i;->j:I

    add-int/lit8 v0, v0, -0x1

    if-ge p1, v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lln/i;->k:I

    return p1

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public final f(Lhn/g;)V
    .locals 0

    const-string p0, "descriptor"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
