.class public interface abstract Lcom/honeyspace/sdk/source/BadgeDataSource;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract clear()V
.end method

.method public abstract get(Lcom/honeyspace/sdk/source/entity/ComponentKey;)I
.end method

.method public abstract get(Lcom/honeyspace/sdk/source/entity/PackageKey;)I
.end method

.method public abstract getCounter()Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/sdk/source/BadgeData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract notify(Lcom/honeyspace/sdk/source/entity/PackageKey;)V
.end method

.method public abstract notifyAllPackages()V
.end method

.method public abstract registerBadgeObserver()V
.end method

.method public abstract remove(Lcom/honeyspace/sdk/source/entity/PackageKey;Ljava/lang/String;I)V
.end method

.method public abstract unregisterBadgeObserver()V
.end method

.method public abstract update(Lcom/honeyspace/sdk/source/entity/PackageKey;Ljava/lang/String;IZZ)V
.end method
