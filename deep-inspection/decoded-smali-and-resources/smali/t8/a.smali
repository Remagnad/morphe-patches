.class public final synthetic Lt8/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic e:Lt8/u;


# direct methods
.method public synthetic constructor <init>(Lt8/u;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt8/a;->e:Lt8/u;

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .locals 7

    const-string v0, "this$0"

    iget-object p0, p0, Lt8/a;->e:Lt8/u;

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lt8/b;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lt8/b;-><init>(Lt8/u;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
