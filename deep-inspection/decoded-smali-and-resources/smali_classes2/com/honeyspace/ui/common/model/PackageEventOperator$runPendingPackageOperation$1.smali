.class final Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/model/PackageEventOperator;->runPendingPackageOperation(Ljava/lang/String;Lkotlinx/coroutines/CoroutineScope;Lbn/f;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.model.PackageEventOperator$runPendingPackageOperation$1"
    f = "PackageEventOperator.kt"
    i = {}
    l = {
        0x38d
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $eventOperation:Lbn/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbn/f;"
        }
    .end annotation
.end field

.field final synthetic $logTag:Ljava/lang/String;

.field final synthetic $pendingList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/PackageOperation;",
            ">;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/model/PackageEventOperator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/ui/common/model/PackageEventOperator<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/model/PackageEventOperator;Ljava/lang/String;Ljava/util/List;Lbn/f;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/model/PackageEventOperator<",
            "TT;>;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/sdk/source/entity/PackageOperation;",
            ">;",
            "Lbn/f;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->this$0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iput-object p2, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->$logTag:Ljava/lang/String;

    iput-object p3, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->$pendingList:Ljava/util/List;

    iput-object p4, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->$eventOperation:Lbn/f;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->this$0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iget-object v2, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->$logTag:Ljava/lang/String;

    iget-object v3, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->$pendingList:Ljava/util/List;

    iget-object v4, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->$eventOperation:Lbn/f;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;-><init>(Lcom/honeyspace/ui/common/model/PackageEventOperator;Ljava/lang/String;Ljava/util/List;Lbn/f;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/util/Iterator;

    iget-object v3, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lbn/f;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->this$0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->$logTag:Ljava/lang/String;

    iget-object v3, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->$pendingList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " runPendingPackageOperation "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->$pendingList:Ljava/util/List;

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->$eventOperation:Lbn/f;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v3, v1

    move-object v1, p1

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    move-object v4, v3

    check-cast v4, Lum/e;

    iput-object v3, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->L$0:Ljava/lang/Object;

    iput-object v1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->L$1:Ljava/lang/Object;

    iput v2, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->label:I

    invoke-interface {v4, p1, p0}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_3
    iget-object p1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->this$0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$runPendingPackageOperation$1;->$logTag:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " runPendingPackageOperation end"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
