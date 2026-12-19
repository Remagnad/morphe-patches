.class public final Le0/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field public e:Z

.field public h:I

.field public i:I

.field public j:I

.field public k:F

.field public l:Z

.field public final m:[F

.field public final n:[F

.field public o:[Le0/c;

.field public p:I

.field public q:I

.field public r:I


# direct methods
.method public constructor <init>(I)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Le0/i;->h:I

    iput v0, p0, Le0/i;->i:I

    const/4 v0, 0x0

    iput v0, p0, Le0/i;->j:I

    iput-boolean v0, p0, Le0/i;->l:Z

    const/16 v1, 0x9

    new-array v2, v1, [F

    iput-object v2, p0, Le0/i;->m:[F

    new-array v1, v1, [F

    iput-object v1, p0, Le0/i;->n:[F

    const/16 v1, 0x10

    new-array v1, v1, [Le0/c;

    iput-object v1, p0, Le0/i;->o:[Le0/c;

    iput v0, p0, Le0/i;->p:I

    iput v0, p0, Le0/i;->q:I

    iput p1, p0, Le0/i;->r:I

    return-void
.end method


# virtual methods
.method public final a(Le0/c;)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Le0/i;->p:I

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Le0/i;->o:[Le0/c;

    aget-object v1, v1, v0

    if-ne v1, p1, :cond_0

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Le0/i;->o:[Le0/c;

    array-length v2, v0

    if-lt v1, v2, :cond_2

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Le0/c;

    iput-object v0, p0, Le0/i;->o:[Le0/c;

    :cond_2
    iget-object v0, p0, Le0/i;->o:[Le0/c;

    iget v1, p0, Le0/i;->p:I

    aput-object p1, v0, v1

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Le0/i;->p:I

    return-void
.end method

.method public final b(Le0/c;)V
    .locals 4

    iget v0, p0, Le0/i;->p:I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    iget-object v2, p0, Le0/i;->o:[Le0/c;

    aget-object v2, v2, v1

    if-ne v2, p1, :cond_1

    :goto_1
    add-int/lit8 p1, v0, -0x1

    if-ge v1, p1, :cond_0

    iget-object p1, p0, Le0/i;->o:[Le0/c;

    add-int/lit8 v2, v1, 0x1

    aget-object v3, p1, v2

    aput-object v3, p1, v1

    move v1, v2

    goto :goto_1

    :cond_0
    iget p1, p0, Le0/i;->p:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Le0/i;->p:I

    return-void

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final c()V
    .locals 6

    const/4 v0, 0x5

    iput v0, p0, Le0/i;->r:I

    const/4 v0, 0x0

    iput v0, p0, Le0/i;->j:I

    const/4 v1, -0x1

    iput v1, p0, Le0/i;->h:I

    iput v1, p0, Le0/i;->i:I

    const/4 v1, 0x0

    iput v1, p0, Le0/i;->k:F

    iput-boolean v0, p0, Le0/i;->l:Z

    iget v2, p0, Le0/i;->p:I

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_0

    iget-object v4, p0, Le0/i;->o:[Le0/c;

    const/4 v5, 0x0

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iput v0, p0, Le0/i;->p:I

    iput v0, p0, Le0/i;->q:I

    iput-boolean v0, p0, Le0/i;->e:Z

    iget-object p0, p0, Le0/i;->n:[F

    invoke-static {p0, v1}, Ljava/util/Arrays;->fill([FF)V

    return-void
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Le0/i;

    iget p0, p0, Le0/i;->h:I

    iget p1, p1, Le0/i;->h:I

    sub-int/2addr p0, p1

    return p0
.end method

.method public final d(Le0/d;F)V
    .locals 3

    iput p2, p0, Le0/i;->k:F

    const/4 p2, 0x1

    iput-boolean p2, p0, Le0/i;->l:Z

    iget p2, p0, Le0/i;->p:I

    const/4 v0, -0x1

    iput v0, p0, Le0/i;->i:I

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_0

    iget-object v2, p0, Le0/i;->o:[Le0/c;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1, p0, v0}, Le0/c;->h(Le0/d;Le0/i;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iput v0, p0, Le0/i;->p:I

    return-void
.end method

.method public final e(Le0/d;Le0/c;)V
    .locals 4

    iget v0, p0, Le0/i;->p:I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_0

    iget-object v3, p0, Le0/i;->o:[Le0/c;

    aget-object v3, v3, v2

    invoke-virtual {v3, p1, p2, v1}, Le0/c;->i(Le0/d;Le0/c;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iput v1, p0, Le0/i;->p:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Le0/i;->h:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
