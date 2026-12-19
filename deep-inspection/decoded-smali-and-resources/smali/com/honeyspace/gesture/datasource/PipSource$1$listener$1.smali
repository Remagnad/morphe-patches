.class public final Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1;
.super Lcom/android/wm/shell/pip/f;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/datasource/PipSource$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/datasource/PipSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/datasource/PipSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/PipSource;

    invoke-direct {p0}, Lcom/android/wm/shell/pip/f;-><init>()V

    return-void
.end method


# virtual methods
.method public onExpandPip()V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/PipSource;

    const-string v0, "onPipAnimationStarted"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public onPipAnimationStarted()V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/PipSource;

    const-string v0, "onPipAnimationStarted"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public onPipResourceDimensionsChanged(II)V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/PipSource;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onPipResourceDimensionsChanged(): cornerRadius = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", shadowRadius = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/PipSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/PipSource;->access$getScope$p(Lcom/honeyspace/gesture/datasource/PipSource;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/PipSource;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, p2, v0}, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;-><init>(Lcom/honeyspace/gesture/datasource/PipSource;IILkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
