.class final Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/hint/GestureHintHelper;->moveDistance(ILandroid/view/MotionEvent;)V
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
    c = "com.honeyspace.gesture.hint.GestureHintHelper$moveDistance$1"
    f = "GestureHintHelper.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $displacementX:I

.field final synthetic $displacementY:I

.field final synthetic $id:I

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/hint/GestureHintHelper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/hint/GestureHintHelper;IIILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/hint/GestureHintHelper;",
            "III",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->this$0:Lcom/honeyspace/gesture/hint/GestureHintHelper;

    iput p2, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->$id:I

    iput p3, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->$displacementX:I

    iput p4, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->$displacementY:I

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

    new-instance p1, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;

    iget-object v1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->this$0:Lcom/honeyspace/gesture/hint/GestureHintHelper;

    iget v2, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->$id:I

    iget v3, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->$displacementX:I

    iget v4, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->$displacementY:I

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;-><init>(Lcom/honeyspace/gesture/hint/GestureHintHelper;IIILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->this$0:Lcom/honeyspace/gesture/hint/GestureHintHelper;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/hint/GestureHintHelper;->getSystemUiProxy()Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->$id:I

    iget v2, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->$displacementX:I

    iget v3, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->$displacementY:I

    const-wide/16 v4, 0x0

    invoke-interface/range {v0 .. v5}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->moveHintDistance(IIIJ)V

    iget-object p1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->this$0:Lcom/honeyspace/gesture/hint/GestureHintHelper;

    invoke-static {p1}, Lcom/honeyspace/gesture/hint/GestureHintHelper;->access$getTaskbarController(Lcom/honeyspace/gesture/hint/GestureHintHelper;)Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    move-result-object p1

    if-eqz p1, :cond_0

    iget v0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->$id:I

    iget v1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->$displacementX:I

    iget p0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper$moveDistance$1;->$displacementY:I

    const/4 v2, 0x0

    invoke-interface {p1, v0, v1, p0, v2}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->moveHintDistance(IIII)V

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
