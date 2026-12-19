.class public final Lqk/h;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lqk/b;

.field public final synthetic i:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Lqk/b;Landroidx/recyclerview/widget/RecyclerView;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lqk/h;->h:Lqk/b;

    iput-object p2, p0, Lqk/h;->i:Landroidx/recyclerview/widget/RecyclerView;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lqk/h;

    iget-object v1, p0, Lqk/h;->h:Lqk/b;

    iget-object p0, p0, Lqk/h;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {v0, v1, p0, p2}, Lqk/h;-><init>(Lqk/b;Landroidx/recyclerview/widget/RecyclerView;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lqk/h;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/util/List;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lqk/h;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lqk/h;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lqk/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lqk/h;->e:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    iget-object v0, p0, Lqk/h;->h:Lqk/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "list"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lhc/u2;

    const/4 v2, 0x2

    invoke-direct {v1, v0, p1, v2}, Lhc/u2;-><init>(Landroidx/recyclerview/widget/k1;Ljava/util/List;I)V

    invoke-static {v1}, Lk9/a;->g(Lzn/a;)Landroidx/recyclerview/widget/t;

    move-result-object v1

    iget-object v2, v0, Lqk/b;->w:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0, v2}, Lqk/b;->c(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v0, Lqk/b;->v:Ljava/util/List;

    new-instance p1, Landroidx/recyclerview/widget/y0;

    invoke-direct {p1, v0}, Landroidx/recyclerview/widget/y0;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, p1}, Landroidx/recyclerview/widget/t;->a(Landroidx/recyclerview/widget/x0;)V

    iget-object p0, p0, Lqk/h;->i:Landroidx/recyclerview/widget/RecyclerView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
