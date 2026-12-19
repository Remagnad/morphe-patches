.class public final Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final addItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

.field private final folderItemId:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/BaseItem;I)V
    .locals 1

    const-string v0, "addItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->addItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    .line 3
    iput p2, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->folderItemId:I

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/source/entity/BaseItem;IILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, -0x1

    .line 4
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;I)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;Lcom/honeyspace/sdk/source/entity/BaseItem;IILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->addItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget p2, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->folderItemId:I

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->copy(Lcom/honeyspace/sdk/source/entity/BaseItem;I)Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->addItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    return-object p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->folderItemId:I

    return p0
.end method

.method public final copy(Lcom/honeyspace/sdk/source/entity/BaseItem;I)Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;
    .locals 0

    const-string p0, "addItem"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;I)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->addItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->addItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget p0, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->folderItemId:I

    iget p1, p1, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->folderItemId:I

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getAddItem()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->addItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    return-object p0
.end method

.method public final getFolderItemId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->folderItemId:I

    return p0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->addItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->folderItemId:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->addItem:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/AddLockedAppFromFolderEventData;->folderItemId:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AddLockedAppFromFolderEventData(addItem="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", folderItemId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
