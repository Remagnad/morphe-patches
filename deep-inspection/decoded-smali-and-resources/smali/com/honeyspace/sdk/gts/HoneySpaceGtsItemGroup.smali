.class public interface abstract Lcom/honeyspace/sdk/gts/HoneySpaceGtsItemGroup;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract getGtsItemGroups()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;",
            ">;"
        }
    .end annotation
.end method

.method public abstract onSetGtsItemFinished()V
.end method

.method public abstract setGtsItem(Lcom/samsung/android/gtscell/data/GtsItem;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/ResultCallback;)Z
.end method
