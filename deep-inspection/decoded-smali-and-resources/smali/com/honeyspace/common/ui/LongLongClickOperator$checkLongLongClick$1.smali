.class final Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/ui/LongLongClickOperator;->checkLongLongClick(Landroid/view/DragEvent;)V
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
    c = "com.honeyspace.common.ui.LongLongClickOperator$checkLongLongClick$1"
    f = "LongLongClickOperator.kt"
    i = {}
    l = {
        0x20
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/common/ui/LongLongClickOperator;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/ui/LongLongClickOperator;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/ui/LongLongClickOperator;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;->this$0:Lcom/honeyspace/common/ui/LongLongClickOperator;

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

    new-instance p1, Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;

    iget-object p0, p0, Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;->this$0:Lcom/honeyspace/common/ui/LongLongClickOperator;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;-><init>(Lcom/honeyspace/common/ui/LongLongClickOperator;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x3fe00000    # 1.75f

    mul-float/2addr p1, v1

    float-to-long v3, p1

    iput v2, p0, Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;->label:I

    invoke-static {v3, v4, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;->this$0:Lcom/honeyspace/common/ui/LongLongClickOperator;

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/LongLongClickOperator;->isLongLongClickEnable()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;->this$0:Lcom/honeyspace/common/ui/LongLongClickOperator;

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/LongLongClickOperator;->getLongLongClickListener()Lum/a;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/common/ui/LongLongClickOperator$checkLongLongClick$1;->this$0:Lcom/honeyspace/common/ui/LongLongClickOperator;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/ui/LongLongClickOperator;->setLongLongClickEnable(Z)V

    :cond_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
