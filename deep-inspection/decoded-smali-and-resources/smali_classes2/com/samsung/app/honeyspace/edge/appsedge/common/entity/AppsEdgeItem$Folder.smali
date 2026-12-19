.class public final Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;
.super Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Folder"
.end annotation


# instance fields
.field private _isFavorite:Z

.field private final _item:Lcom/honeyspace/sdk/source/entity/IconItem;

.field private final _position:I

.field private isAdded:Z

.field private isDummy:Z

.field private isEmpty:Z

.field private isFavorite:Z

.field private isSelected:Z

.field private item:Lcom/honeyspace/sdk/source/entity/IconItem;

.field private key:Ljava/lang/String;

.field private position:I

.field private searchWord:Ljava/lang/String;

.field private startPos:I

.field private final tag:Ljava/lang/String;

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZ)V
    .locals 1

    const-string v0, "_item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;-><init>(Lkotlin/jvm/internal/f;)V

    .line 3
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_item:Lcom/honeyspace/sdk/source/entity/IconItem;

    .line 4
    iput p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_position:I

    .line 5
    iput-boolean p3, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_isFavorite:Z

    const-string p3, "AppsEdge.Folder"

    .line 6
    iput-object p3, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->tag:Ljava/lang/String;

    .line 7
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    .line 8
    iput p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->position:I

    .line 9
    sget-object p1, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->type:Ljava/lang/String;

    .line 10
    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_isFavorite:Z

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->isFavorite:Z

    const-string p1, ""

    .line 11
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->searchWord:Ljava/lang/String;

    const/4 p1, -0x1

    .line 12
    iput p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->startPos:I

    .line 13
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p2, :cond_0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->key:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x1

    .line 1
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;Lcom/honeyspace/sdk/source/entity/IconItem;IZILjava/lang/Object;)Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_item:Lcom/honeyspace/sdk/source/entity/IconItem;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_position:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_isFavorite:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->copy(Lcom/honeyspace/sdk/source/entity/IconItem;IZ)Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/sdk/source/entity/IconItem;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_item:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-object p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_position:I

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_isFavorite:Z

    return p0
.end method

.method public final copy(Lcom/honeyspace/sdk/source/entity/IconItem;IZ)Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;
    .locals 0

    .line 1
    const-string p0, "_item"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;

    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZ)V

    return-object p0
.end method

.method public copy(Z)Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;
    .locals 2

    .line 2
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->getPosition()I

    move-result v0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->isFavorite()Z

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->copy(Lcom/honeyspace/sdk/source/entity/IconItem;IZ)Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    instance-of v0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    check-cast p0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    goto :goto_0

    :cond_1
    move-object p0, v2

    :goto_0
    if-nez p0, :cond_2

    return v1

    :cond_2
    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v0, :cond_3

    move-object v2, p1

    check-cast v2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    :cond_3
    if-nez v2, :cond_4

    return v1

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    return v1

    :cond_5
    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getColor()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getColor()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    return v1

    :cond_6
    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    if-eq p0, p1, :cond_7

    return v1

    :cond_7
    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    return-object p0
.end method

.method public getItem()Lcom/honeyspace/sdk/source/entity/IconItem;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-object p0
.end method

.method public getKey()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->key:Ljava/lang/String;

    return-object p0
.end method

.method public getPosition()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->position:I

    return p0
.end method

.method public getSearchWord()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->searchWord:Ljava/lang/String;

    return-object p0
.end method

.method public getStartPos()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->startPos:I

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->type:Ljava/lang/String;

    return-object p0
.end method

.method public final get_isFavorite()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_isFavorite:Z

    return p0
.end method

.method public final get_item()Lcom/honeyspace/sdk/source/entity/IconItem;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_item:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-object p0
.end method

.method public final get_position()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_position:I

    return p0
.end method

.method public hashCode()I
    .locals 0

    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public isAdded()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->isAdded:Z

    return p0
.end method

.method public isDummy()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->isDummy:Z

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->isEmpty:Z

    return p0
.end method

.method public isFavorite()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->isFavorite:Z

    return p0
.end method

.method public isSelected()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->isSelected:Z

    return p0
.end method

.method public setAdded(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->isAdded:Z

    return-void
.end method

.method public setDummy(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->isDummy:Z

    return-void
.end method

.method public setEmpty(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->isEmpty:Z

    return-void
.end method

.method public setFavorite(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->isFavorite:Z

    return-void
.end method

.method public setItem(Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-void
.end method

.method public setKey(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->key:Ljava/lang/String;

    return-void
.end method

.method public setPosition(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->position:I

    return-void
.end method

.method public setSearchWord(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->searchWord:Ljava/lang/String;

    return-void
.end method

.method public setSelected(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->isSelected:Z

    return-void
.end method

.method public setStartPos(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->startPos:I

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->type:Ljava/lang/String;

    return-void
.end method

.method public final set_isFavorite(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->_isFavorite:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    instance-of v0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Folder("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_2
    const-string p0, ""

    :goto_2
    return-object p0
.end method
