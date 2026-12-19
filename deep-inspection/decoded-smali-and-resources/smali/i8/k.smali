.class public final Li8/k;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/core/background/CapturedBlurView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/background/CapturedBlurView;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Li8/k;->e:Lcom/honeyspace/core/background/CapturedBlurView;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Li8/k;

    iget-object p0, p0, Li8/k;->e:Lcom/honeyspace/core/background/CapturedBlurView;

    invoke-direct {p1, p0, p2}, Li8/k;-><init>(Lcom/honeyspace/core/background/CapturedBlurView;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Li8/k;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Li8/k;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Li8/k;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Li8/k;->e:Lcom/honeyspace/core/background/CapturedBlurView;

    invoke-static {p0}, Lcom/honeyspace/core/background/CapturedBlurView;->a(Lcom/honeyspace/core/background/CapturedBlurView;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
