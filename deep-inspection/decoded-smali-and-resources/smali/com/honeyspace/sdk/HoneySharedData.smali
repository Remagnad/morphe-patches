.class public interface abstract Lcom/honeyspace/sdk/HoneySharedData;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract getSharedEvents()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "*>;>;"
        }
    .end annotation
.end method

.method public abstract getSharedStates()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "*>;>;"
        }
    .end annotation
.end method
