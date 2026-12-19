.class public final Lhc/g;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lkotlin/jvm/internal/z;

.field public h:I

.field public final synthetic i:Lkotlin/jvm/internal/z;

.field public final synthetic j:Lhc/k;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/z;Lhc/k;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhc/g;->i:Lkotlin/jvm/internal/z;

    iput-object p2, p0, Lhc/g;->j:Lhc/k;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lhc/g;

    iget-object v0, p0, Lhc/g;->i:Lkotlin/jvm/internal/z;

    iget-object p0, p0, Lhc/g;->j:Lhc/k;

    invoke-direct {p1, v0, p0, p2}, Lhc/g;-><init>(Lkotlin/jvm/internal/z;Lhc/k;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhc/g;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhc/g;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhc/g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lhc/g;->h:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object p0, p0, Lhc/g;->e:Lkotlin/jvm/internal/z;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lhc/g;->j:Lhc/k;

    iget-object v1, p1, Lhc/k;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object p1, p1, Lhc/k;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result p1

    iget-object v3, p0, Lhc/g;->i:Lkotlin/jvm/internal/z;

    iput-object v3, p0, Lhc/g;->e:Lkotlin/jvm/internal/z;

    iput v2, p0, Lhc/g;->h:I

    invoke-virtual {v1, p1, p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->H(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    move-object p0, v3

    :goto_0
    iput-object p1, p0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
