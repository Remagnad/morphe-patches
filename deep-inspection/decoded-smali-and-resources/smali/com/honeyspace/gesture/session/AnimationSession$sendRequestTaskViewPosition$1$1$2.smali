.class final Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->emit(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic $$this$launch:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic this$0:Lcom/honeyspace/gesture/session/AnimationSession;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1$2;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    iput-object p2, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1$2;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1$2;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1$2;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v0}, Lcom/honeyspace/gesture/session/AnimationSession;->access$requestFinishRecentAnimation(Lcom/honeyspace/gesture/session/AnimationSession;)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1$2;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, v0}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-void
.end method
