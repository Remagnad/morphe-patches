.class final Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->emit(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard$startSearch$1$1$2"
    f = "BasePluginHoneyBoard.kt"
    i = {
        0x1
    }
    l = {
        0xbc,
        0xc4,
        0xcc
    }
    m = "emit"
    n = {
        "this"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2<",
            "-TT;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->label:I

    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->emit(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
