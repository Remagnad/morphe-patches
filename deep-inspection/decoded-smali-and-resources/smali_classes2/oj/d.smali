.class public final Loj/d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lni/d;

.field public final synthetic i:Loj/g;

.field public final synthetic j:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Lni/d;Loj/g;Landroidx/recyclerview/widget/RecyclerView;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Loj/d;->h:Lni/d;

    iput-object p2, p0, Loj/d;->i:Loj/g;

    iput-object p3, p0, Loj/d;->j:Landroidx/recyclerview/widget/RecyclerView;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    new-instance v0, Loj/d;

    iget-object v1, p0, Loj/d;->i:Loj/g;

    iget-object v2, p0, Loj/d;->j:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p0, p0, Loj/d;->h:Lni/d;

    invoke-direct {v0, p0, v1, v2, p2}, Loj/d;-><init>(Lni/d;Loj/g;Landroidx/recyclerview/widget/RecyclerView;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Loj/d;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/util/List;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Loj/d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Loj/d;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Loj/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Loj/d;->e:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    iget-object v0, p0, Loj/d;->h:Lni/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "list"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lhc/u2;

    const/4 v2, 0x1

    invoke-direct {v1, v0, p1, v2}, Lhc/u2;-><init>(Landroidx/recyclerview/widget/k1;Ljava/util/List;I)V

    invoke-static {v1}, Lk9/a;->g(Lzn/a;)Landroidx/recyclerview/widget/t;

    move-result-object v1

    iget-object v2, v0, Lni/d;->l:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v2, Landroidx/recyclerview/widget/y0;

    invoke-direct {v2, v0}, Landroidx/recyclerview/widget/y0;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/t;->a(Landroidx/recyclerview/widget/x0;)V

    iget-object v0, p0, Loj/d;->i:Loj/g;

    iget v1, v0, Loj/g;->l:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-eq v1, v2, :cond_0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, v0, Loj/g;->l:I

    iget-object p0, p0, Loj/d;->j:Landroidx/recyclerview/widget/RecyclerView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
