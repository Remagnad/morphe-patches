.class public interface abstract Lcom/honeyspace/sdk/database/HoneyDataSource;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract clearAll(Ljava/lang/String;)V
.end method

.method public abstract close()V
.end method

.method public abstract deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V
.end method

.method public abstract deleteItemGroup(Lcom/honeyspace/sdk/database/entity/ItemGroupData;Ljava/lang/String;)V
.end method

.method public abstract deleteMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;Ljava/lang/String;)V
.end method

.method public abstract getAllHoneyData()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getAllHoneyGroupData()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/ItemGroupData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getAllScreens()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/ItemGroupData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getHiddenAppList()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;
.end method

.method public abstract getHoneyData(ILjava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/database/field/ContainerType;",
            "I)",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getHoneyData(Lcom/honeyspace/sdk/database/field/ItemType;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/database/field/ItemType;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getHoneyDeepShortcutData(Ljava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getHoneyGroupData(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;
.end method

.method public abstract getHoneyGroupData(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;
.end method

.method public abstract getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/honeyspace/sdk/database/field/DisplayType;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/ItemGroupData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/honeyspace/sdk/database/field/DisplayType;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/ItemGroupData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getHoneyGroupDataById(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;
.end method

.method public abstract getMultiDisplayPosition(I)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
.end method

.method public abstract getNewHoneyGroupId()I
.end method

.method public abstract getNewHoneyId()I
.end method

.method public abstract getNewMultiDisplayPositionId()I
.end method

.method public abstract getScreen(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;
.end method

.method public abstract getScreen(Ljava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/ItemGroupData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getUnhiddenAppList()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/ItemData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V
.end method

.method public abstract insertItemGroup(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V
.end method

.method public abstract insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V
.end method

.method public abstract updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V
.end method

.method public abstract updateItemGroup(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V
.end method

.method public abstract updateMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V
.end method
