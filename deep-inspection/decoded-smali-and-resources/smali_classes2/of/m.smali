.class public final Lof/m;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lof/m;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lof/m;

    iget-object p0, p0, Lof/m;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;

    invoke-direct {v0, p0, p2}, Lof/m;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lof/m;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lof/m;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/m;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/m;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lof/m;->e:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p0, p0, Lof/m;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->d(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->f(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->i(Z)V

    :cond_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
