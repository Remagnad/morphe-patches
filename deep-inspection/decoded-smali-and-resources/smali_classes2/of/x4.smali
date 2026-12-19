.class public final Lof/x4;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lof/b5;

.field public final synthetic h:Ljava/util/List;


# direct methods
.method public constructor <init>(Lof/b5;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lof/x4;->e:Lof/b5;

    iput-object p2, p0, Lof/x4;->h:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lof/x4;

    iget-object v0, p0, Lof/x4;->e:Lof/b5;

    iget-object p0, p0, Lof/x4;->h:Ljava/util/List;

    invoke-direct {p1, v0, p0, p2}, Lof/x4;-><init>(Lof/b5;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lof/x4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/x4;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/x4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 p1, 0x1

    iget-object v0, p0, Lof/x4;->e:Lof/b5;

    invoke-static {v0, p1}, Lof/b5;->d(Lof/b5;Z)V

    iget-object p1, v0, Lof/b5;->q:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

    iget-object p0, p0, Lof/x4;->h:Ljava/util/List;

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;->syncNonActiveAutoRotation(Ljava/util/List;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
