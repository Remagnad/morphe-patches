.class public final Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/FolderItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AddItemToLastRank"
.end annotation


# instance fields
.field private final byDrop:Z

.field private final fromPicker:Z

.field private final iconItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

.field private final insertDb:Z

.field private final updateIcon:Z


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZ)V
    .locals 1

    const-string v0, "iconItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->iconItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    .line 3
    iput-boolean p2, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->updateIcon:Z

    .line 4
    iput-boolean p3, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->insertDb:Z

    .line 5
    iput-boolean p4, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->byDrop:Z

    .line 6
    iput-boolean p5, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->fromPicker:Z

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZILkotlin/jvm/internal/f;)V
    .locals 7

    and-int/lit8 p7, p6, 0x4

    const/4 v0, 0x0

    if-eqz p7, :cond_0

    move v4, v0

    goto :goto_0

    :cond_0
    move v4, p3

    :goto_0
    and-int/lit8 p3, p6, 0x8

    if-eqz p3, :cond_1

    move v5, v0

    goto :goto_1

    :cond_1
    move v5, p4

    :goto_1
    and-int/lit8 p3, p6, 0x10

    if-eqz p3, :cond_2

    move v6, v0

    goto :goto_2

    :cond_2
    move v6, p5

    :goto_2
    move-object v1, p0

    move-object v2, p1

    move v3, p2

    .line 7
    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->iconItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-boolean p2, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->updateIcon:Z

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-boolean p3, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->insertDb:Z

    :cond_2
    move v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-boolean p4, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->byDrop:Z

    :cond_3
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget-boolean p5, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->fromPicker:Z

    :cond_4
    move v2, p5

    move-object p2, p0

    move-object p3, p1

    move p4, p7

    move p5, v0

    move p6, v1

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->copy(Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZ)Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->iconItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    return-object p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->updateIcon:Z

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->insertDb:Z

    return p0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->byDrop:Z

    return p0
.end method

.method public final component5()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->fromPicker:Z

    return p0
.end method

.method public final copy(Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZ)Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;
    .locals 6

    const-string p0, "iconItem"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;ZZZZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->iconItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->iconItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->updateIcon:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->updateIcon:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->insertDb:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->insertDb:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->byDrop:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->byDrop:Z

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->fromPicker:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->fromPicker:Z

    if-eq p0, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getByDrop()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->byDrop:Z

    return p0
.end method

.method public final getFromPicker()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->fromPicker:Z

    return p0
.end method

.method public final getIconItem()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->iconItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    return-object p0
.end method

.method public final getInsertDb()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->insertDb:Z

    return p0
.end method

.method public final getUpdateIcon()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->updateIcon:Z

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->iconItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->updateIcon:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v1, v2

    :cond_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->insertDb:Z

    if-eqz v1, :cond_1

    move v1, v2

    :cond_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->byDrop:Z

    if-eqz v1, :cond_2

    move v1, v2

    :cond_2
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->fromPicker:Z

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    move v2, p0

    :goto_0
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->iconItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->updateIcon:Z

    iget-boolean v2, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->insertDb:Z

    iget-boolean v3, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->byDrop:Z

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;->fromPicker:Z

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "AddItemToLastRank(iconItem="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", updateIcon="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", insertDb="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", byDrop="

    const-string v1, ", fromPicker="

    invoke-static {v4, v2, v0, v3, v1}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    const-string v0, ")"

    invoke-static {v4, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
