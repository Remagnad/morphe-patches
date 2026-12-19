.class public final Lcom/honeyspace/gesture/datasource/SplitTaskSource$2$listener$1;
.super Lcom/android/wm/shell/splitscreen/f;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/datasource/SplitTaskSource$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/datasource/SplitTaskSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/datasource/SplitTaskSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource$2$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/SplitTaskSource;

    invoke-direct {p0}, Lcom/android/wm/shell/splitscreen/f;-><init>()V

    return-void
.end method


# virtual methods
.method public onStagePositionChanged(II)V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource$2$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/SplitTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/SplitTaskSource;->access$getScope$p(Lcom/honeyspace/gesture/datasource/SplitTaskSource;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/datasource/SplitTaskSource$2$listener$1$onStagePositionChanged$1;

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource$2$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/SplitTaskSource;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, p2, v0}, Lcom/honeyspace/gesture/datasource/SplitTaskSource$2$listener$1$onStagePositionChanged$1;-><init>(Lcom/honeyspace/gesture/datasource/SplitTaskSource;IILkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onTaskStageChanged(IIZ)V
    .locals 10

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource$2$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/SplitTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/SplitTaskSource;->access$getScope$p(Lcom/honeyspace/gesture/datasource/SplitTaskSource;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v0, Lcom/honeyspace/gesture/datasource/SplitTaskSource$2$listener$1$onTaskStageChanged$1;

    iget-object v5, p0, Lcom/honeyspace/gesture/datasource/SplitTaskSource$2$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/SplitTaskSource;

    const/4 v9, 0x0

    move-object v4, v0

    move v6, p1

    move v7, p2

    move v8, p3

    invoke-direct/range {v4 .. v9}, Lcom/honeyspace/gesture/datasource/SplitTaskSource$2$listener$1$onTaskStageChanged$1;-><init>(Lcom/honeyspace/gesture/datasource/SplitTaskSource;IIZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
