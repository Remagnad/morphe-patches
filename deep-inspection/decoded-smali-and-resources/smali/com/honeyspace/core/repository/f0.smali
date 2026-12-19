.class public final Lcom/honeyspace/core/repository/f0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/Flow;


# instance fields
.field public final synthetic e:Lkotlinx/coroutines/flow/Flow;

.field public final synthetic h:Lcom/honeyspace/core/repository/g0;

.field public final synthetic i:Lcom/honeyspace/sdk/source/entity/SettingsKey;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/flow/StateFlow;Lcom/honeyspace/core/repository/g0;Lcom/honeyspace/sdk/source/entity/SettingsKey;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/f0;->e:Lkotlinx/coroutines/flow/Flow;

    iput-object p2, p0, Lcom/honeyspace/core/repository/f0;->h:Lcom/honeyspace/core/repository/g0;

    iput-object p3, p0, Lcom/honeyspace/core/repository/f0;->i:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    new-instance v0, Lcom/honeyspace/core/repository/e0;

    iget-object v1, p0, Lcom/honeyspace/core/repository/f0;->i:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/honeyspace/core/repository/f0;->h:Lcom/honeyspace/core/repository/g0;

    invoke-direct {v0, p1, v3, v2, v1}, Lcom/honeyspace/core/repository/e0;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/f0;->e:Lkotlinx/coroutines/flow/Flow;

    invoke-interface {p0, v0, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
