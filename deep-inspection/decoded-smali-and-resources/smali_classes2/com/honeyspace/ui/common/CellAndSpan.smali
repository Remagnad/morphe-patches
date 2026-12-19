.class public final Lcom/honeyspace/ui/common/CellAndSpan;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private cellX:I

.field private cellY:I

.field private spanX:I

.field private spanY:I


# direct methods
.method public constructor <init>()V
    .locals 7

    .line 1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xf

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/CellAndSpan;-><init>(IIIIILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput p1, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellX:I

    .line 4
    iput p2, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellY:I

    .line 5
    iput p3, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanX:I

    .line 6
    iput p4, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanY:I

    return-void
.end method

.method public synthetic constructor <init>(IIIIILkotlin/jvm/internal/f;)V
    .locals 1

    and-int/lit8 p6, p5, 0x1

    const/4 v0, -0x1

    if-eqz p6, :cond_0

    move p1, v0

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    move p2, v0

    :cond_1
    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x1

    if-eqz p6, :cond_2

    move p3, v0

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    move p4, v0

    .line 7
    :cond_3
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/CellAndSpan;-><init>(IIII)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/CellAndSpan;IIIIILjava/lang/Object;)Lcom/honeyspace/ui/common/CellAndSpan;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellX:I

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellY:I

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanX:I

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget p4, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanY:I

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/CellAndSpan;->copy(IIII)Lcom/honeyspace/ui/common/CellAndSpan;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellX:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellY:I

    return p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanX:I

    return p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanY:I

    return p0
.end method

.method public final copy(IIII)Lcom/honeyspace/ui/common/CellAndSpan;
    .locals 0

    new-instance p0, Lcom/honeyspace/ui/common/CellAndSpan;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/CellAndSpan;-><init>(IIII)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/CellAndSpan;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/CellAndSpan;

    iget v1, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellX:I

    iget v3, p1, Lcom/honeyspace/ui/common/CellAndSpan;->cellX:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellY:I

    iget v3, p1, Lcom/honeyspace/ui/common/CellAndSpan;->cellY:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanX:I

    iget v3, p1, Lcom/honeyspace/ui/common/CellAndSpan;->spanX:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget p0, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanY:I

    iget p1, p1, Lcom/honeyspace/ui/common/CellAndSpan;->spanY:I

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getCellX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellX:I

    return p0
.end method

.method public final getCellY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellY:I

    return p0
.end method

.method public final getSpanX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanX:I

    return p0
.end method

.method public final getSpanY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanY:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellX:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellY:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanX:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget p0, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanY:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final setCellX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellX:I

    return-void
.end method

.method public final setCellY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellY:I

    return-void
.end method

.method public final setSpanX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanX:I

    return-void
.end method

.method public final setSpanY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanY:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellX:I

    iget v1, p0, Lcom/honeyspace/ui/common/CellAndSpan;->cellY:I

    iget v2, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanX:I

    iget p0, p0, Lcom/honeyspace/ui/common/CellAndSpan;->spanY:I

    const-string v3, "CellAndSpan(cellX="

    const-string v4, ", cellY="

    const-string v5, ", spanX="

    invoke-static {v3, v0, v4, v1, v5}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", spanY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
