.class public final Lfc/c;
.super Lfc/i;
.source "SourceFile"


# instance fields
.field public final j:Lcom/honeyspace/sdk/source/entity/AppItem;

.field public k:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/AppItem;I)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lfc/i;-><init>()V

    iput-object p1, p0, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    iput p2, p0, Lfc/c;->k:I

    return-void
.end method


# virtual methods
.method public final b()Lcom/honeyspace/sdk/source/entity/IconItem;
    .locals 0

    iget-object p0, p0, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    return-object p0
.end method

.method public final badgeCounts()I
    .locals 0

    iget-object p0, p0, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getBadgeCount()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :goto_0
    return p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lfc/c;->k:I

    return p0
.end method

.method public final d(I)V
    .locals 0

    iput p1, p0, Lfc/c;->k:I

    return-void
.end method

.method public final e()Lcom/honeyspace/sdk/source/entity/AppItem;
    .locals 0

    iget-object p0, p0, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lfc/c;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lfc/c;

    iget-object v1, p1, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v3, p0, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-static {v3, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget p0, p0, Lfc/c;->k:I

    iget p1, p1, Lfc/c;->k:I

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    return-object p0
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lfc/c;->k:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final isApplicationItem()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lfc/c;->k:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "App(item="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ", rank="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
