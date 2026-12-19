.class public final Ls8/o;
.super Lcom/android/wm/shell/splitscreen/f;
.source "SourceFile"


# instance fields
.field public final synthetic e:Ls8/p;


# direct methods
.method public constructor <init>(Ls8/p;)V
    .locals 0

    iput-object p1, p0, Ls8/o;->e:Ls8/p;

    invoke-direct {p0}, Lcom/android/wm/shell/splitscreen/f;-><init>()V

    return-void
.end method


# virtual methods
.method public final onStagePositionChanged(II)V
    .locals 6

    iget-object p0, p0, Ls8/o;->e:Ls8/p;

    iget-object v0, p0, Ls8/p;->e:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Ls8/m;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, p2, v4}, Ls8/m;-><init>(Ls8/p;IILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onTaskStageChanged(IIZ)V
    .locals 9

    iget-object v1, p0, Ls8/o;->e:Ls8/p;

    iget-object p0, v1, Ls8/p;->e:Lkotlinx/coroutines/CoroutineScope;

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Ls8/n;

    const/4 v5, 0x0

    move-object v0, v8

    move v2, p1

    move v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Ls8/n;-><init>(Ls8/p;IIZLkotlin/coroutines/Continuation;)V

    const/4 p1, 0x3

    const/4 p2, 0x0

    move-object v2, p0

    move-object v3, v6

    move-object v4, v7

    move-object v5, v8

    move v6, p1

    move-object v7, p2

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
