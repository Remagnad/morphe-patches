.class public final Lcom/honeyspace/core/repository/i2;
.super Lg5/f;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lcom/honeyspace/core/repository/l2;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/l2;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/i2;->e:Lcom/honeyspace/core/repository/l2;

    invoke-direct {p0}, Lg5/f;-><init>()V

    return-void
.end method


# virtual methods
.method public final M()V
    .locals 6

    iget-object p0, p0, Lcom/honeyspace/core/repository/i2;->e:Lcom/honeyspace/core/repository/l2;

    iget-object v0, p0, Lcom/honeyspace/core/repository/l2;->e:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/core/repository/h2;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/core/repository/h2;-><init>(Lcom/honeyspace/core/repository/l2;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final f(Landroid/app/ActivityManager$RunningTaskInfo;)V
    .locals 0

    const-string p0, "p0"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final x(Landroid/app/ActivityManager$RunningTaskInfo;)V
    .locals 0

    const-string p0, "p0"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
