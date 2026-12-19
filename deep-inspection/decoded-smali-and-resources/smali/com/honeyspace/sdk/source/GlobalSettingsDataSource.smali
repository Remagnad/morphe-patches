.class public interface abstract Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "TT;>;)",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "TT;>;"
        }
    .end annotation
.end method

.method public abstract put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "TT;>;TT;)V"
        }
    .end annotation
.end method
