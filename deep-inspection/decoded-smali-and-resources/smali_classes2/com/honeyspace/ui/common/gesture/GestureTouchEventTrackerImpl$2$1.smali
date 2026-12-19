.class final Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl$2$1;->this$0:Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Landroid/view/MotionEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl$2$1;->this$0:Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;

    const/4 p2, 0x1

    invoke-static {p0, p2, p1}, Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;->access$motionHandle(Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;ILandroid/view/MotionEvent;)V

    .line 3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/view/MotionEvent;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl$2$1;->emit(Landroid/view/MotionEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
