.class public final Lie/m1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/f;


# instance fields
.field public synthetic e:Lmm/f;

.field public synthetic h:Z

.field public final synthetic i:Lie/q1;

.field public final synthetic j:Lde/a;


# direct methods
.method public constructor <init>(Lie/q1;Lde/a;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lie/m1;->i:Lie/q1;

    iput-object p2, p0, Lie/m1;->j:Lde/a;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lmm/f;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    check-cast p3, Lkotlin/coroutines/Continuation;

    new-instance v0, Lie/m1;

    iget-object v1, p0, Lie/m1;->i:Lie/q1;

    iget-object p0, p0, Lie/m1;->j:Lde/a;

    invoke-direct {v0, v1, p0, p3}, Lie/m1;-><init>(Lie/q1;Lde/a;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lie/m1;->e:Lmm/f;

    iput-boolean p2, v0, Lie/m1;->h:Z

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v0, p0}, Lie/m1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lie/m1;->e:Lmm/f;

    iget-boolean v4, p0, Lie/m1;->h:Z

    iget-object v0, p0, Lie/m1;->i:Lie/q1;

    iput-boolean v4, v0, Lie/q1;->w:Z

    new-instance v1, Lmm/f;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p1, Lmm/f;->e:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getFloat(I)F

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object p1, p1, Lmm/f;->h:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/content/res/Resources;->getFloat(I)F

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, v0, Lie/q1;->z:Lmm/f;

    iget-object p1, v0, Lie/q1;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    if-eqz p1, :cond_0

    invoke-static {v0}, Lie/q1;->a(Lie/q1;)Z

    move-result v1

    iget-object v2, p0, Lie/m1;->j:Lde/a;

    iget v3, v0, Lie/q1;->x:I

    iget v5, v0, Lie/q1;->y:I

    iget-object v6, v0, Lie/q1;->z:Lmm/f;

    move-object v0, p1

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->b(ZLde/a;IZILmm/f;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    const-string p0, "containerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
