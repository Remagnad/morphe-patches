.class final Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/parser/DataParser;->setFrontHomeGridInfo(II)V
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
    c = "com.honeyspace.ui.common.parser.DataParser$setFrontHomeGridInfo$1"
    f = "DataParser.kt"
    i = {}
    l = {
        0x600,
        0x605
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $cols:I

.field final synthetic $rows:I

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/parser/DataParser;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/parser/DataParser;IILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/parser/DataParser;",
            "II",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->this$0:Lcom/honeyspace/ui/common/parser/DataParser;

    iput p2, p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->$cols:I

    iput p3, p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->$rows:I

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

    new-instance p1, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;

    iget-object v0, p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->this$0:Lcom/honeyspace/ui/common/parser/DataParser;

    iget v1, p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->$cols:I

    iget p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->$rows:I

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;IILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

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

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->this$0:Lcom/honeyspace/ui/common/parser/DataParser;

    invoke-static {p1}, Lcom/honeyspace/ui/common/parser/DataParser;->access$getPreference$p(Lcom/honeyspace/ui/common/parser/DataParser;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p1

    iget v1, p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->$cols:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v4, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput v3, p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->label:I

    const-string v3, "Workspace.CellX"

    invoke-interface {p1, v3, v1, v4, p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->save(Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->this$0:Lcom/honeyspace/ui/common/parser/DataParser;

    invoke-static {p1}, Lcom/honeyspace/ui/common/parser/DataParser;->access$getPreference$p(Lcom/honeyspace/ui/common/parser/DataParser;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p1

    iget v1, p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->$rows:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput v2, p0, Lcom/honeyspace/ui/common/parser/DataParser$setFrontHomeGridInfo$1;->label:I

    const-string v2, "Workspace.CellY"

    invoke-interface {p1, v2, v1, v3, p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->save(Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
