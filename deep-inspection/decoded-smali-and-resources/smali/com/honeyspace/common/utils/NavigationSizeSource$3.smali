.class final Lcom/honeyspace/common/utils/NavigationSizeSource$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/NavigationSizeSource;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/TaskChangerSource;)V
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
    c = "com.honeyspace.common.utils.NavigationSizeSource$3"
    f = "NavigationSizeSource.kt"
    i = {
        0x0
    }
    l = {
        0x8f
    }
    m = "invokeSuspend"
    n = {
        "callbacks"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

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
            "Lcom/honeyspace/common/utils/NavigationSizeSource$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0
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

    new-instance p1, Lcom/honeyspace/common/utils/NavigationSizeSource$3;

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/common/utils/NavigationSizeSource$3;-><init>(Lcom/honeyspace/common/utils/NavigationSizeSource;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/common/utils/NavigationSizeSource$3$callbacks$1;

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Lcom/honeyspace/common/utils/NavigationSizeSource$3$callbacks$1;

    iget-object v1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-direct {p1, v1}, Lcom/honeyspace/common/utils/NavigationSizeSource$3$callbacks$1;-><init>(Lcom/honeyspace/common/utils/NavigationSizeSource;)V

    :try_start_1
    iget-object v1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {v1}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$getWindowContext(Lcom/honeyspace/common/utils/NavigationSizeSource;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    iget-object v1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {v1}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$getDensity$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iget-object v3, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {v3}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$getWindowContext(Lcom/honeyspace/common/utils/NavigationSizeSource;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->densityDpi:I

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->label:I

    invoke-static {p0}, Lkotlinx/coroutines/DelayKt;->awaitCancellation(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, p1

    :goto_0
    :try_start_2
    new-instance p1, Landroidx/fragment/app/y;

    invoke-direct {p1}, Landroidx/fragment/app/y;-><init>()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_1
    move-exception v0

    move-object v4, v0

    move-object v0, p1

    move-object p1, v4

    :goto_1
    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$3;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$getWindowContext(Lcom/honeyspace/common/utils/NavigationSizeSource;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    throw p1
.end method
