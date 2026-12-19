.class public final Lhj/l;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lhj/z;


# direct methods
.method public constructor <init>(Lhj/z;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhj/l;->h:Lhj/z;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lhj/l;

    iget-object p0, p0, Lhj/l;->h:Lhj/z;

    invoke-direct {v0, p0, p2}, Lhj/l;-><init>(Lhj/z;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lhj/l;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/view/View;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhj/l;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhj/l;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhj/l;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lhj/l;->e:Ljava/lang/Object;

    check-cast p1, Landroid/view/View;

    iget-object p0, p0, Lhj/l;->h:Lhj/z;

    iget-object v0, p0, Lhj/z;->p:Lhj/c0;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lhj/z;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->o:Lli/a;

    invoke-virtual {p0, v1, v2}, Lli/a;->a(Lcom/honeyspace/sdk/source/entity/ComponentKey;Z)Landroid/content/ClipData;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lhj/c0;->j(Landroid/view/View;Landroid/content/ClipData;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    const-string p0, "dragOperator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
