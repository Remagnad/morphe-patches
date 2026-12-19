.class public interface abstract Lcom/honeyspace/sdk/source/RecentTaskDataSource;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/RecentTaskDataSource$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract getCachedList()Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/util/List<",
            "Lcom/android/wm/shell/util/GroupedRecentTaskInfo;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract getRecentTaskData(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "+",
            "Lcom/android/wm/shell/util/GroupedRecentTaskInfo;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method
