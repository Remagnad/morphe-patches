.class public interface abstract Lcom/honeyspace/sdk/source/HoneySpacePackageSource;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract getActiveItems()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getHiddenItems()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getHiddenItems(Lcom/honeyspace/sdk/database/field/HiddenType;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/database/field/HiddenType;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation
.end method

.method public abstract reloadActiveItems()V
.end method

.method public abstract reloadHiddenItems()V
.end method

.method public abstract updateGameItems()V
.end method

.method public abstract updateHiddenItem(Lcom/honeyspace/sdk/source/entity/ComponentKey;)V
.end method

.method public abstract updateUnHiddenItem(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;)V"
        }
    .end annotation
.end method
