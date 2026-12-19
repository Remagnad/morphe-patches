.class final Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->awaitRecentsAnimationFinished(Lum/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.gesture.inputconsumer.SearcleInputConsumer"
    f = "SearcleInputConsumer.kt"
    i = {
        0x0
    }
    l = {
        0x59
    }
    m = "awaitRecentsAnimationFinished"
    n = {
        "callback"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;->label:I

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$awaitRecentsAnimationFinished$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->access$awaitRecentsAnimationFinished(Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;Lum/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
