.class public final Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/shared/system/TaskStackChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/datasource/TopTaskSource$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$onActivityPinned$s-392251577(Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;Ljava/lang/String;III)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/systemui/shared/system/TaskStackChangeListener;->onActivityPinned(Ljava/lang/String;III)V

    return-void
.end method

.method public static final synthetic access$onActivityUnpinned$s-392251577(Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;)V
    .locals 0

    invoke-super {p0}, Lcom/android/systemui/shared/system/TaskStackChangeListener;->onActivityUnpinned()V

    return-void
.end method


# virtual methods
.method public onActivityPinned(Ljava/lang/String;III)V
    .locals 12

    move-object v6, p0

    iget-object v0, v6, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$getScope$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    iget-object v0, v6, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$getDispatcher$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v9

    const/4 v10, 0x0

    new-instance v11, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;

    iget-object v1, v6, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    const/4 v7, 0x0

    move-object v0, v11

    move-object v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;-><init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;Ljava/lang/String;IIILcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v1, v8

    move-object v2, v9

    move-object v3, v10

    move-object v4, v11

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onActivityUnpinned()V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$getScope$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$getDispatcher$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v2

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityUnpinned$1;

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v0, v5}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityUnpinned$1;-><init>(Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;Lcom/honeyspace/gesture/datasource/TopTaskSource;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onTaskFocusChanged(IZ)V
    .locals 10

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$getScope$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$getDispatcher$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v2

    const/4 v3, 0x0

    new-instance v0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;

    iget-object v6, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    const/4 v9, 0x0

    move-object v4, v0

    move v5, p2

    move v7, p1

    move-object v8, p0

    invoke-direct/range {v4 .. v9}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskFocusChanged$1;-><init>(ZLcom/honeyspace/gesture/datasource/TopTaskSource;ILcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onTaskMovedToFront(Landroid/app/ActivityManager$RunningTaskInfo;)V
    .locals 7

    const-string v0, "taskInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$getScope$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$getDispatcher$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v2

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskMovedToFront$1;

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskMovedToFront$1;-><init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;Landroid/app/ActivityManager$RunningTaskInfo;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onTaskRemoved(I)V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$getScope$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$getDispatcher$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v2

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskRemoved$1;

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskRemoved$1;-><init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;ILkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onTaskWindowingModeChanged(I)V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$getScope$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$getDispatcher$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v2

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskWindowingModeChanged$1;-><init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;ILkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
