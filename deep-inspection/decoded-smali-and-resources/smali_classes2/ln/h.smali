.class public final Lln/h;
.super Lln/a;
.source "SourceFile"


# instance fields
.field public final e:I

.field public f:I

.field public final g:Lkn/d;


# direct methods
.method public constructor <init>(Lkn/b;Lkn/d;)V
    .locals 1

    const-string v0, "json"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lln/a;-><init>(Lkn/b;)V

    iput-object p2, p0, Lln/h;->g:Lkn/d;

    invoke-virtual {p2}, Lkn/d;->size()I

    move-result p1

    iput p1, p0, Lln/h;->e:I

    const/4 p1, -0x1

    iput p1, p0, Lln/h;->f:I

    return-void
.end method


# virtual methods
.method public final K(Lhn/g;I)Ljava/lang/String;
    .locals 0

    const-string p0, "desc"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final O(Ljava/lang/String;)Lkn/j;
    .locals 1

    const-string v0, "tag"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object p0, p0, Lln/h;->g:Lkn/d;

    iget-object p0, p0, Lkn/d;->e:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "get(...)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lkn/j;

    return-object p0
.end method

.method public final Q()Lkn/j;
    .locals 0

    iget-object p0, p0, Lln/h;->g:Lkn/d;

    return-object p0
.end method

.method public final a(Lhn/g;)I
    .locals 1

    const-string v0, "descriptor"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p1, p0, Lln/h;->f:I

    iget v0, p0, Lln/h;->e:I

    add-int/lit8 v0, v0, -0x1

    if-ge p1, v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lln/h;->f:I

    return p1

    :cond_0
    const/4 p0, -0x1

    return p0
.end method
