.class public final Lof/e;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:F

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lof/e;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lof/e;

    iget-object p0, p0, Lof/e;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    invoke-direct {v0, p0, p2}, Lof/e;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p0

    iput p0, v0, Lof/e;->e:F

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lof/e;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/e;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/e;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p1, p0, Lof/e;->e:F

    iget-object p0, p0, Lof/e;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    iput p1, p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->o:F

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->g(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;)V

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->h(Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;I)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
