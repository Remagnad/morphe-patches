.class final Lcom/honeyspace/ui/common/trace/TraceUtils$setTagSuspend$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/trace/TraceUtils;->setTagSuspend(Ljava/lang/String;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lkotlin/coroutines/jvm/internal/ContinuationImpl;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.trace.TraceUtils"
    f = "TraceUtils.kt"
    i = {}
    l = {
        0x13
    }
    m = "setTagSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/honeyspace/ui/common/trace/TraceUtils;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/trace/TraceUtils;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/trace/TraceUtils;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/trace/TraceUtils$setTagSuspend$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/trace/TraceUtils$setTagSuspend$1;->this$0:Lcom/honeyspace/ui/common/trace/TraceUtils;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/honeyspace/ui/common/trace/TraceUtils$setTagSuspend$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/honeyspace/ui/common/trace/TraceUtils$setTagSuspend$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/honeyspace/ui/common/trace/TraceUtils$setTagSuspend$1;->label:I

    iget-object p1, p0, Lcom/honeyspace/ui/common/trace/TraceUtils$setTagSuspend$1;->this$0:Lcom/honeyspace/ui/common/trace/TraceUtils;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTagSuspend(Ljava/lang/String;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
