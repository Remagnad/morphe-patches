.class public final Lcom/honeyspace/ui/common/dex/CombinedDexInfo$special$$inlined$map$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/Flow;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/dex/CombinedDexInfo;-><init>(Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/DisplayHelper;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/Flow<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic $this_unsafeTransform$inlined:Lkotlinx/coroutines/flow/Flow;

.field final synthetic this$0:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/flow/Flow;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo$special$$inlined$map$1;->$this_unsafeTransform$inlined:Lkotlinx/coroutines/flow/Flow;

    iput-object p2, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo$special$$inlined$map$1;->this$0:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo$special$$inlined$map$1;->$this_unsafeTransform$inlined:Lkotlinx/coroutines/flow/Flow;

    new-instance v1, Lcom/honeyspace/ui/common/dex/CombinedDexInfo$special$$inlined$map$1$2;

    iget-object p0, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo$special$$inlined$map$1;->this$0:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-direct {v1, p1, p0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo$special$$inlined$map$1$2;-><init>(Lkotlinx/coroutines/flow/FlowCollector;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V

    invoke-interface {v0, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
