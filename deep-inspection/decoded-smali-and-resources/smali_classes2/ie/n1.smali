.class public final Lie/n1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/f;


# instance fields
.field public synthetic e:I

.field public synthetic h:I

.field public final synthetic i:Lie/q1;

.field public final synthetic j:Lde/a;


# direct methods
.method public constructor <init>(Lie/q1;Lde/a;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lie/n1;->i:Lie/q1;

    iput-object p2, p0, Lie/n1;->j:Lde/a;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    check-cast p3, Lkotlin/coroutines/Continuation;

    new-instance v0, Lie/n1;

    iget-object v1, p0, Lie/n1;->i:Lie/q1;

    iget-object p0, p0, Lie/n1;->j:Lde/a;

    invoke-direct {v0, v1, p0, p3}, Lie/n1;-><init>(Lie/q1;Lde/a;Lkotlin/coroutines/Continuation;)V

    iput p1, v0, Lie/n1;->e:I

    iput p2, v0, Lie/n1;->h:I

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v0, p0}, Lie/n1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget v3, p0, Lie/n1;->e:I

    iget v5, p0, Lie/n1;->h:I

    iget-object p1, p0, Lie/n1;->i:Lie/q1;

    iput v3, p1, Lie/q1;->x:I

    iput v5, p1, Lie/q1;->y:I

    iget-object v0, p1, Lie/q1;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    if-eqz v0, :cond_0

    invoke-static {p1}, Lie/q1;->a(Lie/q1;)Z

    move-result v1

    iget-object v2, p0, Lie/n1;->j:Lde/a;

    iget-boolean v4, p1, Lie/q1;->w:Z

    iget-object v6, p1, Lie/q1;->z:Lmm/f;

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->b(ZLde/a;IZILmm/f;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    const-string p0, "containerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
