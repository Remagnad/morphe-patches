.class public final Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;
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
    name = "App"
.end annotation


# instance fields
.field private _isFavorite:Z

.field private _isSelected:Z

.field private final _item:Lcom/honeyspace/sdk/source/entity/IconItem;

.field private final _position:I

.field private _searchWord:Ljava/lang/String;

.field private isAdded:Z

.field private isDummy:Z

.field private isEmpty:Z

.field private isFavorite:Z

.field private isSelected:Z

.field private item:Lcom/honeyspace/sdk/source/entity/IconItem;

.field private key:Ljava/lang/String;

.field private label:Ljava/lang/String;

.field private position:I

.field private searchWord:Ljava/lang/String;

.field private startPos:I

.field private final tag:Ljava/lang/String;

.field private taskId:I

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;)V
    .locals 1

    const-string v0, "_item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "_searchWord"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;-><init>(Lkotlin/jvm/internal/f;)V

    .line 3
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_item:Lcom/honeyspace/sdk/source/entity/IconItem;

    .line 4
    iput p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_position:I

    .line 5
    iput-boolean p3, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_isSelected:Z

    .line 6
    iput-boolean p4, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_isFavorite:Z

    .line 7
    iput-object p5, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_searchWord:Ljava/lang/String;

    const-string p3, "AppsEdge.App"

    .line 8
    iput-object p3, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->tag:Ljava/lang/String;

    .line 9
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    .line 10
    iput p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->position:I

    .line 11
    sget-object p1, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->type:Ljava/lang/String;

    .line 12
    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_isSelected:Z

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isSelected:Z

    .line 13
    iget-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_isFavorite:Z

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isFavorite:Z

    .line 14
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_searchWord:Ljava/lang/String;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->searchWord:Ljava/lang/String;

    const/4 p1, -0x1

    .line 15
    iput p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->startPos:I

    .line 16
    iput p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->taskId:I

    .line 17
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz p2, :cond_0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->key:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;ILkotlin/jvm/internal/f;)V
    .locals 6

    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_0

    const/4 p3, 0x0

    :cond_0
    move v3, p3

    and-int/lit8 p3, p6, 0x8

    if-eqz p3, :cond_1

    const/4 p4, 0x1

    :cond_1
    move v4, p4

    and-int/lit8 p3, p6, 0x10

    if-eqz p3, :cond_2

    const-string p5, ""

    :cond_2
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    .line 1
    invoke-direct/range {v0 .. v5}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;ILjava/lang/Object;)Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_item:Lcom/honeyspace/sdk/source/entity/IconItem;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_position:I

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-boolean p3, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_isSelected:Z

    :cond_2
    move v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-boolean p4, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_isFavorite:Z

    :cond_3
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_searchWord:Ljava/lang/String;

    :cond_4
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move p4, p7

    move p5, v0

    move p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->copy(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;)Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/sdk/source/entity/IconItem;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_item:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-object p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_position:I

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_isSelected:Z

    return p0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_isFavorite:Z

    return p0
.end method

.method public final component5()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_searchWord:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;)Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;
    .locals 6

    .line 1
    const-string p0, "_item"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "_searchWord"

    invoke-static {p5, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;)V

    return-object p0
.end method

.method public copy(Z)Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;
    .locals 6

    .line 2
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_item:Lcom/honeyspace/sdk/source/entity/IconItem;

    .line 3
    iget v2, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_position:I

    .line 4
    iget-boolean v4, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_isFavorite:Z

    .line 5
    iget-object v5, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_searchWord:Ljava/lang/String;

    move-object v0, p0

    move v3, p1

    .line 6
    invoke-virtual/range {v0 .. v5}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->copy(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;)Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    instance-of v0, p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    instance-of v2, v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    goto :goto_0

    :cond_1
    move-object v0, v3

    :goto_0
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    instance-of v4, v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v4, :cond_3

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    :cond_3
    if-eqz v3, :cond_8

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    if-nez v2, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    return v1

    :cond_5
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isSelected()Z

    move-result v0

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isSelected()Z

    move-result v2

    if-eq v0, v2, :cond_6

    return v1

    :cond_6
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->getSearchWord()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->getSearchWord()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    return v1

    :cond_7
    const/4 p0, 0x1

    return p0

    :cond_8
    :goto_1
    return v1
.end method

.method public bridge synthetic getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    return-object p0
.end method

.method public getItem()Lcom/honeyspace/sdk/source/entity/IconItem;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-object p0
.end method

.method public getKey()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->key:Ljava/lang/String;

    return-object p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->label:Ljava/lang/String;

    return-object p0
.end method

.method public getPosition()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->position:I

    return p0
.end method

.method public getSearchWord()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->searchWord:Ljava/lang/String;

    return-object p0
.end method

.method public getStartPos()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->startPos:I

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTaskId()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->taskId:I

    return p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->type:Ljava/lang/String;

    return-object p0
.end method

.method public final get_isFavorite()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_isFavorite:Z

    return p0
.end method

.method public final get_isSelected()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_isSelected:Z

    return p0
.end method

.method public final get_item()Lcom/honeyspace/sdk/source/entity/IconItem;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_item:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-object p0
.end method

.method public final get_position()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_position:I

    return p0
.end method

.method public final get_searchWord()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_searchWord:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public isAdded()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isAdded:Z

    return p0
.end method

.method public isDummy()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isDummy:Z

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isEmpty:Z

    return p0
.end method

.method public isFavorite()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isFavorite:Z

    return p0
.end method

.method public isSelected()Z
    .locals 0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isSelected:Z

    return p0
.end method

.method public setAdded(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isAdded:Z

    return-void
.end method

.method public setDummy(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isDummy:Z

    return-void
.end method

.method public setEmpty(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isEmpty:Z

    return-void
.end method

.method public setFavorite(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isFavorite:Z

    return-void
.end method

.method public setItem(Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->item:Lcom/honeyspace/sdk/source/entity/IconItem;

    return-void
.end method

.method public setKey(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->key:Ljava/lang/String;

    return-void
.end method

.method public final setLabel(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->label:Ljava/lang/String;

    return-void
.end method

.method public setPosition(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->position:I

    return-void
.end method

.method public setSearchWord(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->searchWord:Ljava/lang/String;

    return-void
.end method

.method public setSelected(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->isSelected:Z

    return-void
.end method

.method public setStartPos(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->startPos:I

    return-void
.end method

.method public final setTaskId(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->taskId:I

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->type:Ljava/lang/String;

    return-void
.end method

.method public final set_isFavorite(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_isFavorite:Z

    return-void
.end method

.method public final set_isSelected(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_isSelected:Z

    return-void
.end method

.method public final set_searchWord(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->_searchWord:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "App("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
