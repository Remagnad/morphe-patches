.class public final Laj/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lkotlinx/coroutines/flow/FlowCollector;

.field public final synthetic h:Laj/n;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/flow/FlowCollector;Laj/n;)V
    .locals 0

    iput-object p1, p0, Laj/f;->e:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p2, p0, Laj/f;->h:Laj/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lui/i;

    sget-object v0, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    iget-object v1, p0, Laj/f;->h:Laj/n;

    iget-object v1, v1, Laj/n;->k:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-virtual {v1, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/Outcome$Companion;->success(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object p1

    iget-object p0, p0, Laj/f;->e:Lkotlinx/coroutines/flow/FlowCollector;

    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    :goto_0
    return-object p0
.end method
