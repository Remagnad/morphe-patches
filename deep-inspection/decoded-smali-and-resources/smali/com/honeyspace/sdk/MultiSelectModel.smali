.class public interface abstract Lcom/honeyspace/sdk/MultiSelectModel;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract addItem(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
.end method

.method public abstract getSelectedItems()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/BaseItem;",
            ">;"
        }
    .end annotation
.end method

.method public abstract removeItem(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
.end method
