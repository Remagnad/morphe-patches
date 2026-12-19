.class public final Ls8/h;
.super Lg5/f;
.source "SourceFile"


# instance fields
.field public final synthetic e:Ls8/k;


# direct methods
.method public constructor <init>(Ls8/k;)V
    .locals 0

    iput-object p1, p0, Ls8/h;->e:Ls8/k;

    invoke-direct {p0}, Lg5/f;-><init>()V

    return-void
.end method


# virtual methods
.method public final M()V
    .locals 6

    iget-object p0, p0, Ls8/h;->e:Ls8/k;

    iget-object v0, p0, Ls8/k;->e:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Ls8/e;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Ls8/e;-><init>(Ls8/k;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final f(Landroid/app/ActivityManager$RunningTaskInfo;)V
    .locals 6

    const-string v0, "taskInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ls8/h;->e:Ls8/k;

    iget-object v0, p0, Ls8/k;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Ls8/k;->k:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Ls8/g;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Ls8/g;-><init>(Ls8/k;Landroid/app/ActivityManager$RunningTaskInfo;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final x(Landroid/app/ActivityManager$RunningTaskInfo;)V
    .locals 6

    const-string v0, "taskInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ls8/h;->e:Ls8/k;

    iget-object v0, p0, Ls8/k;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Ls8/k;->k:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Ls8/f;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Ls8/f;-><init>(Ls8/k;Landroid/app/ActivityManager$RunningTaskInfo;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
