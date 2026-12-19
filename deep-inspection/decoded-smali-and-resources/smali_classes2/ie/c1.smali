.class public final Lie/c1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lie/q1;

.field public final synthetic h:Lde/k;


# direct methods
.method public constructor <init>(Lie/q1;Lde/k;)V
    .locals 0

    iput-object p1, p0, Lie/c1;->e:Lie/q1;

    iput-object p2, p0, Lie/c1;->h:Lde/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;->getEnabled()Z

    move-result p1

    iget-object p2, p0, Lie/c1;->e:Lie/q1;

    iput-boolean p1, p2, Lie/q1;->u:Z

    iget-object v0, p2, Lie/q1;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    if-eqz v0, :cond_0

    invoke-static {p2}, Lie/q1;->a(Lie/q1;)Z

    move-result v1

    iget-object p0, p0, Lie/c1;->h:Lde/k;

    iget-object v2, p0, Lde/k;->e:Lde/a;

    const-string p0, "clearAllContainer"

    invoke-static {v2, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v3, p2, Lie/q1;->x:I

    iget-boolean v4, p2, Lie/q1;->w:Z

    iget v5, p2, Lie/q1;->y:I

    iget-object v6, p2, Lie/q1;->z:Lmm/f;

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->b(ZLde/a;IZILmm/f;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    const-string p0, "containerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
