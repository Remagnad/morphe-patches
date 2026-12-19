.class public final Lq7/n;
.super Lq7/o;
.source "SourceFile"


# instance fields
.field public final transient i:I

.field public final transient j:I

.field public final synthetic k:Lq7/o;


# direct methods
.method public constructor <init>(Lq7/o;II)V
    .locals 0

    iput-object p1, p0, Lq7/n;->k:Lq7/o;

    invoke-direct {p0}, Lq7/o;-><init>()V

    iput p2, p0, Lq7/n;->i:I

    iput p3, p0, Lq7/n;->j:I

    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lq7/n;->j:I

    invoke-static {p1, v0}, Lxn/s;->g(II)V

    iget v0, p0, Lq7/n;->i:I

    add-int/2addr p1, v0

    iget-object p0, p0, Lq7/n;->k:Lq7/o;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lq7/o;->w(I)Lq7/m;

    move-result-object p0

    return-object p0
.end method

.method public final listIterator()Ljava/util/ListIterator;
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, v0}, Lq7/o;->w(I)Lq7/m;

    move-result-object p0

    return-object p0
.end method

.method public final bridge synthetic listIterator(I)Ljava/util/ListIterator;
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lq7/o;->w(I)Lq7/m;

    move-result-object p0

    return-object p0
.end method

.method public final size()I
    .locals 0

    iget p0, p0, Lq7/n;->j:I

    return p0
.end method

.method public final bridge synthetic subList(II)Ljava/util/List;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lq7/n;->x(II)Lq7/o;

    move-result-object p0

    return-object p0
.end method

.method public final t()[Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lq7/n;->k:Lq7/o;

    invoke-virtual {p0}, Lq7/l;->t()[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final u()I
    .locals 2

    iget-object v0, p0, Lq7/n;->k:Lq7/o;

    invoke-virtual {v0}, Lq7/l;->v()I

    move-result v0

    iget v1, p0, Lq7/n;->i:I

    add-int/2addr v0, v1

    iget p0, p0, Lq7/n;->j:I

    add-int/2addr v0, p0

    return v0
.end method

.method public final v()I
    .locals 1

    iget-object v0, p0, Lq7/n;->k:Lq7/o;

    invoke-virtual {v0}, Lq7/l;->v()I

    move-result v0

    iget p0, p0, Lq7/n;->i:I

    add-int/2addr v0, p0

    return v0
.end method

.method public final x(II)Lq7/o;
    .locals 1

    iget v0, p0, Lq7/n;->j:I

    invoke-static {p1, p2, v0}, Lxn/s;->j(III)V

    iget v0, p0, Lq7/n;->i:I

    add-int/2addr p1, v0

    add-int/2addr p2, v0

    iget-object p0, p0, Lq7/n;->k:Lq7/o;

    invoke-virtual {p0, p1, p2}, Lq7/o;->x(II)Lq7/o;

    move-result-object p0

    return-object p0
.end method
