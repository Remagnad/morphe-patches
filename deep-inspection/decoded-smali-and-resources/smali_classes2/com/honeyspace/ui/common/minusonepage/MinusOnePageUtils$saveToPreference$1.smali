.class final Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->saveToPreference(Ljava/lang/String;Ljava/lang/Object;)Lkotlinx/coroutines/Job;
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
    c = "com.honeyspace.ui.common.minusonepage.MinusOnePageUtils$saveToPreference$1"
    f = "MinusOnePageUtils.kt"
    i = {}
    l = {
        0xdd,
        0xe1
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $key:Ljava/lang/String;

.field final synthetic $value:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->$value:Ljava/lang/Object;

    iput-object p2, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    iput-object p3, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->$key:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->$value:Ljava/lang/Object;

    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->$key:Ljava/lang/String;

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;-><init>(Ljava/lang/Object;Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->$value:Ljava/lang/Object;

    instance-of v1, p1, Ljava/lang/Boolean;

    if-eqz v1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    invoke-static {p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$getCommonSettingsDataSource$p(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;)Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p1

    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->$key:Ljava/lang/String;

    iget-object v2, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->$value:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iput v3, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->label:I

    invoke-interface {p1, v1, v2, p0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->save(Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_5

    return-object v0

    :cond_3
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    invoke-static {p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->access$getCommonSettingsDataSource$p(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;)Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p1

    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->$key:Ljava/lang/String;

    iget-object v3, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->$value:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iput v2, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->label:I

    invoke-interface {p1, v1, v3, p0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->save(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_5

    return-object v0

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;->this$0:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invalid value type : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_5
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
