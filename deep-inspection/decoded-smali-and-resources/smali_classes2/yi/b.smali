.class public final Lyi/b;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lyi/i;


# direct methods
.method public constructor <init>(Lyi/i;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lyi/b;->e:Lyi/i;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lyi/b;

    iget-object p0, p0, Lyi/b;->e:Lyi/i;

    invoke-direct {p1, p0, p2}, Lyi/b;-><init>(Lyi/i;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lmm/n;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lyi/b;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lyi/b;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lyi/b;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lyi/b;->e:Lyi/i;

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->x0()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
