.class final Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/f;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/f;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$2$1"
    f = "TaskChangerRepository.kt"
    i = {}
    l = {
        0x5c
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field synthetic L$0:Ljava/lang/Object;

.field synthetic Z$0:Z

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;->invoke(ZLjava/lang/Integer;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(ZLjava/lang/Integer;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/Integer;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-direct {v0, p0, p3}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lkotlin/coroutines/Continuation;)V

    iput-boolean p1, v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;->Z$0:Z

    iput-object p2, v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;->L$0:Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;->Z$0:Z

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;->L$0:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    iget-object v3, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    invoke-static {v3}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->access$get_taskChangerLayout$p(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    if-eqz p1, :cond_2

    const-string p1, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {v1, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->access$getDefaultLayout$cp()I

    move-result p1

    :goto_0
    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    iput v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2$1;->label:I

    invoke-interface {v3, p1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
