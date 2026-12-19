.class public final Lha/l;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public b:I

.field public c:I

.field public d:Z


# direct methods
.method public constructor <init>(IIIZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lha/l;->a:I

    iput p2, p0, Lha/l;->b:I

    iput p3, p0, Lha/l;->c:I

    iput-boolean p4, p0, Lha/l;->d:Z

    return-void
.end method

.method public static a(Lha/l;)Lha/l;
    .locals 4

    iget v0, p0, Lha/l;->a:I

    iget v1, p0, Lha/l;->b:I

    iget v2, p0, Lha/l;->c:I

    iget-boolean v3, p0, Lha/l;->d:Z

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lha/l;

    invoke-direct {p0, v0, v1, v2, v3}, Lha/l;-><init>(IIIZ)V

    return-object p0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lha/l;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lha/l;

    iget v1, p1, Lha/l;->a:I

    iget v3, p0, Lha/l;->a:I

    if-eq v3, v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lha/l;->b:I

    iget v3, p1, Lha/l;->b:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lha/l;->c:I

    iget v3, p1, Lha/l;->c:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-boolean p0, p0, Lha/l;->d:Z

    iget-boolean p1, p1, Lha/l;->d:Z

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final hashCode()I
    .locals 3

    iget v0, p0, Lha/l;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lha/l;->b:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lha/l;->c:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-boolean p0, p0, Lha/l;->d:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    :cond_0
    add-int/2addr v0, p0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lha/l;->b:I

    iget v1, p0, Lha/l;->c:I

    iget-boolean v2, p0, Lha/l;->d:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ItemPosition(id="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lha/l;->a:I

    const-string v4, ", pageRank="

    const-string v5, ", rank="

    invoke-static {v3, p0, v4, v0, v5}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", animate="

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
