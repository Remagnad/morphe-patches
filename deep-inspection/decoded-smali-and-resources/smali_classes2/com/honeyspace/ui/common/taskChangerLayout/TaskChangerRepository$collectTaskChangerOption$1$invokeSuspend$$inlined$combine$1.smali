.class public final Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/Flow;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/Flow<",
        "Lmm/n;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic $callback$inlined:Lum/a;

.field final synthetic $flows$inlined:[Lkotlinx/coroutines/flow/Flow;

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;


# direct methods
.method public constructor <init>([Lkotlinx/coroutines/flow/Flow;Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lum/a;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1;->$flows$inlined:[Lkotlinx/coroutines/flow/Flow;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    iput-object p3, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1;->$callback$inlined:Lum/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1;->$flows$inlined:[Lkotlinx/coroutines/flow/Flow;

    new-instance v1, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$2;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$2;-><init>([Lkotlinx/coroutines/flow/Flow;)V

    new-instance v2, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;

    iget-object v3, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1;->$callback$inlined:Lum/a;

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3, p0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3;-><init>(Lkotlin/coroutines/Continuation;Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lum/a;)V

    invoke-static {p1, v0, v1, v2, p2}, Lkotlinx/coroutines/flow/internal/CombineKt;->combineInternal(Lkotlinx/coroutines/flow/FlowCollector;[Lkotlinx/coroutines/flow/Flow;Lum/a;Lum/f;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
