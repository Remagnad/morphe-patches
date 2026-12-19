.class final Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;->subscribeWidgetFocus(I)V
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
    c = "com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager$subscribeWidgetFocus$1"
    f = "IntelligentPlatformManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $stackedWidgetId:I

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;ILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;->this$0:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

    iput p2, p0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;->$stackedWidgetId:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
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

    new-instance p1, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;

    iget-object v0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;->this$0:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

    iget p0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;->$stackedWidgetId:I

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;-><init>(Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;->this$0:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

    iget v0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;->$stackedWidgetId:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "subscribeWidgetFocus() id: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;->this$0:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

    invoke-static {p1}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;->access$getWidgetRotation(Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;)Lgg/a;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;->this$0:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

    iget p0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager$subscribeWidgetFocus$1;->$stackedWidgetId:I

    invoke-static {v0, p1, p0}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;->access$subscribeWidgetFocus(Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;Lgg/a;I)Z

    move-result p0

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
