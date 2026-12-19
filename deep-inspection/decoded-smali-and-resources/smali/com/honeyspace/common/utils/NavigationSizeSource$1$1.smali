.class final Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/h;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/NavigationSizeSource$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/h;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.common.utils.NavigationSizeSource$1$1"
    f = "NavigationSizeSource.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field synthetic L$0:Ljava/lang/Object;

.field synthetic L$1:Ljava/lang/Object;

.field synthetic Z$0:Z

.field label:I

.field final synthetic this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/NavigationSizeSource;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/utils/NavigationSizeSource;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    const/4 p1, 0x5

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    move-object v2, p2

    check-cast v2, Ljava/lang/Float;

    move-object v3, p3

    check-cast v3, Ljava/lang/Integer;

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result v4

    move-object v5, p5

    check-cast v5, Lkotlin/coroutines/Continuation;

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;->invoke(ZLjava/lang/Float;Ljava/lang/Integer;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(ZLjava/lang/Float;Ljava/lang/Integer;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/Float;",
            "Ljava/lang/Integer;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/k;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    new-instance p4, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-direct {p4, p0, p5}, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;-><init>(Lcom/honeyspace/common/utils/NavigationSizeSource;Lkotlin/coroutines/Continuation;)V

    iput-boolean p1, p4, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;->Z$0:Z

    iput-object p2, p4, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;->L$0:Ljava/lang/Object;

    iput-object p3, p4, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;->L$1:Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {p4, p0}, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;->Z$0:Z

    iget-object v0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Float;

    iget-object v1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    iget-object v2, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "hint = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", sensitivity = "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", taskChangerGestureSize = "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$1;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$loadGestureBarHeight(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lmm/k;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
