.class final Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/Widget;->createAddWidgetHoney(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyState;)V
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
    c = "com.honeyspace.ui.common.quickoption.Widget$createAddWidgetHoney$1"
    f = "Widget.kt"
    i = {}
    l = {
        0x4f
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $packageName:Ljava/lang/String;

.field final synthetic $type:Lcom/honeyspace/sdk/HoneyState;

.field final synthetic $userId:Landroid/os/UserHandle;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/quickoption/Widget;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/quickoption/Widget;Lcom/honeyspace/sdk/HoneyState;Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/quickoption/Widget;",
            "Lcom/honeyspace/sdk/HoneyState;",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->this$0:Lcom/honeyspace/ui/common/quickoption/Widget;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->$type:Lcom/honeyspace/sdk/HoneyState;

    iput-object p3, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->$packageName:Ljava/lang/String;

    iput-object p4, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->$userId:Landroid/os/UserHandle;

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

    new-instance p1, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->this$0:Lcom/honeyspace/ui/common/quickoption/Widget;

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->$type:Lcom/honeyspace/sdk/HoneyState;

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->$packageName:Ljava/lang/String;

    iget-object v4, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->$userId:Landroid/os/UserHandle;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;-><init>(Lcom/honeyspace/ui/common/quickoption/Widget;Lcom/honeyspace/sdk/HoneyState;Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->label:I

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

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->this$0:Lcom/honeyspace/ui/common/quickoption/Widget;

    invoke-static {p1}, Lcom/honeyspace/ui/common/quickoption/Widget;->access$getHoneySharedData$p(Lcom/honeyspace/ui/common/quickoption/Widget;)Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p1

    const-string v1, "OpenWidgetGlobalOptions"

    invoke-static {p1, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v1, Lcom/honeyspace/sdk/source/entity/OpenWidgetGlobalOptionsData;

    iget-object v4, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->$type:Lcom/honeyspace/sdk/HoneyState;

    iget-object v5, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->$packageName:Ljava/lang/String;

    const-string v3, "packageName"

    invoke-static {v5, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->this$0:Lcom/honeyspace/ui/common/quickoption/Widget;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getHoneyPot()Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getType()Ljava/lang/String;

    move-result-object v6

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->this$0:Lcom/honeyspace/ui/common/quickoption/Widget;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getHoneyPot()Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getParent()Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-interface {v3}, Lcom/honeyspace/sdk/Honey;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    move-object v7, v3

    iget-object v8, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->$userId:Landroid/os/UserHandle;

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/sdk/source/entity/OpenWidgetGlobalOptionsData;-><init>(Lcom/honeyspace/sdk/HoneyState;Ljava/lang/String;Ljava/lang/String;Lcom/honeyspace/sdk/Honey;Landroid/os/UserHandle;)V

    iput v2, p0, Lcom/honeyspace/ui/common/quickoption/Widget$createAddWidgetHoney$1;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
