.class public final Lnm/c;
.super Lnm/d;
.source "SourceFile"

# interfaces
.implements Ljava/util/RandomAccess;


# instance fields
.field public final e:Lnm/d;

.field public final h:I

.field public final i:I


# direct methods
.method public constructor <init>(Lnm/d;II)V
    .locals 1

    const-string v0, "list"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lnm/d;-><init>()V

    iput-object p1, p0, Lnm/c;->e:Lnm/d;

    iput p2, p0, Lnm/c;->h:I

    invoke-virtual {p1}, Lnm/a;->s()I

    move-result p1

    invoke-static {p2, p3, p1}, Loc/a;->n(III)V

    sub-int/2addr p3, p2

    iput p3, p0, Lnm/c;->i:I

    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lnm/c;->i:I

    if-ltz p1, :cond_0

    if-ge p1, v0, :cond_0

    iget v0, p0, Lnm/c;->h:I

    add-int/2addr v0, p1

    iget-object p0, p0, Lnm/c;->e:Lnm/d;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    const-string v1, "index: "

    const-string v2, ", size: "

    invoke-static {v1, p1, v2, v0}, Landroid/support/v4/media/e;->m(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final s()I
    .locals 0

    iget p0, p0, Lnm/c;->i:I

    return p0
.end method
