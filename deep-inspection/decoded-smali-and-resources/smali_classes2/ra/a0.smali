.class public final Lra/a0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lra/g0;


# direct methods
.method public constructor <init>(Lra/g0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lra/a0;->e:Lra/g0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lra/a0;

    iget-object p0, p0, Lra/a0;->e:Lra/g0;

    invoke-direct {p1, p0, p2}, Lra/a0;-><init>(Lra/g0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lmm/n;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lra/a0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lra/a0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lra/a0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lra/a0;->e:Lra/g0;

    iget-object p1, p0, Lra/g0;->E:Loa/e;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p1, Loa/e;->h:Loa/u;

    if-eqz p1, :cond_0

    iget-object p1, p1, Loa/u;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppsSearchBar;

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setImportantForAccessibility(I)V

    :goto_1
    iget-object p0, p0, Lra/g0;->E:Loa/e;

    if-eqz p0, :cond_2

    iget-object p0, p0, Loa/e;->h:Loa/u;

    if-eqz p0, :cond_2

    iget-object v0, p0, Loa/u;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppsSearchBar;

    :cond_2
    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    const/high16 p0, 0x40000

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->setDescendantFocusability(I)V

    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
