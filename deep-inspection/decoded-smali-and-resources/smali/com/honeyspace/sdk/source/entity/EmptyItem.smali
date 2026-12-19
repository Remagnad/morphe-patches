.class public final Lcom/honeyspace/sdk/source/entity/EmptyItem;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/BaseItem;


# instance fields
.field private final id:I

.field private final spanX:I

.field private final spanY:I


# direct methods
.method public constructor <init>(III)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->id:I

    .line 3
    iput p2, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanX:I

    .line 4
    iput p3, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanY:I

    return-void
.end method

.method public synthetic constructor <init>(IIIILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p4, p4, 0x1

    if-eqz p4, :cond_0

    const/4 p1, -0x1

    .line 5
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/entity/EmptyItem;-><init>(III)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/EmptyItem;IIIILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/EmptyItem;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/EmptyItem;->getId()I

    move-result p1

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanX:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanY:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/entity/EmptyItem;->copy(III)Lcom/honeyspace/sdk/source/entity/EmptyItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/EmptyItem;->getId()I

    move-result p0

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanX:I

    return p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanY:I

    return p0
.end method

.method public final copy(III)Lcom/honeyspace/sdk/source/entity/EmptyItem;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/entity/EmptyItem;-><init>(III)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/EmptyItem;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/EmptyItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/EmptyItem;->getId()I

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/EmptyItem;->getId()I

    move-result v3

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanX:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanX:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget p0, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanY:I

    iget p1, p1, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanY:I

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public getId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->id:I

    return p0
.end method

.method public final getSpanX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanX:I

    return p0
.end method

.method public final getSpanY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanY:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/EmptyItem;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanX:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanY:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/EmptyItem;->getId()I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanX:I

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/EmptyItem;->spanY:I

    const-string v2, "EmptyItem(id="

    const-string v3, ", spanX="

    const-string v4, ", spanY="

    invoke-static {v2, v0, v3, v1, v4}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-static {v0, p0, v1}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
