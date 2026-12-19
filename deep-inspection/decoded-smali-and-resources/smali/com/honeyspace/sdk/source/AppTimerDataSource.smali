.class public interface abstract Lcom/honeyspace/sdk/source/AppTimerDataSource;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract getEvent()Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/sdk/source/entity/PackageOperation;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getIconState(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/sdk/source/entity/IconState;
.end method

.method public abstract getIconState(Ljava/lang/String;Landroid/os/UserHandle;Z)Lcom/honeyspace/sdk/source/entity/IconState;
.end method

.method public abstract getItems()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getReason()Ljava/lang/String;
.end method

.method public abstract updateApps(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/AppItem;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation
.end method

.method public abstract updateIconStateIfNeeded(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/AppItem;)V
.end method
