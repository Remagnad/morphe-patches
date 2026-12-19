.class public final Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final folderId:I

.field private final folderItem:Lcom/honeyspace/sdk/source/entity/FolderItem;

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;ILcom/honeyspace/sdk/source/entity/FolderItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;I",
            "Lcom/honeyspace/sdk/source/entity/FolderItem;",
            ")V"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "folderItem"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->items:Ljava/util/List;

    iput p2, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderId:I

    iput-object p3, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderItem:Lcom/honeyspace/sdk/source/entity/FolderItem;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;Ljava/util/List;ILcom/honeyspace/sdk/source/entity/FolderItem;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->items:Ljava/util/List;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderId:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderItem:Lcom/honeyspace/sdk/source/entity/FolderItem;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->copy(Ljava/util/List;ILcom/honeyspace/sdk/source/entity/FolderItem;)Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->items:Ljava/util/List;

    return-object p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderId:I

    return p0
.end method

.method public final component3()Lcom/honeyspace/sdk/source/entity/FolderItem;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderItem:Lcom/honeyspace/sdk/source/entity/FolderItem;

    return-object p0
.end method

.method public final copy(Ljava/util/List;ILcom/honeyspace/sdk/source/entity/FolderItem;)Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;I",
            "Lcom/honeyspace/sdk/source/entity/FolderItem;",
            ")",
            "Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;"
        }
    .end annotation

    const-string p0, "items"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "folderItem"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;-><init>(Ljava/util/List;ILcom/honeyspace/sdk/source/entity/FolderItem;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->items:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->items:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderId:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderId:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderItem:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iget-object p1, p1, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderItem:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getFolderId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderId:I

    return p0
.end method

.method public final getFolderItem()Lcom/honeyspace/sdk/source/entity/FolderItem;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderItem:Lcom/honeyspace/sdk/source/entity/FolderItem;

    return-object p0
.end method

.method public final getItems()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->items:Ljava/util/List;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->items:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderId:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderItem:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->items:Ljava/util/List;

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderId:I

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;->folderItem:Lcom/honeyspace/sdk/source/entity/FolderItem;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AddFolderItemEventData(items="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", folderId="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", folderItem="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
