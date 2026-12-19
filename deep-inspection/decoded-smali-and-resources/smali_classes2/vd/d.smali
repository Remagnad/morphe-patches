.class public abstract Lvd/d;
.super Lw0/h;
.source "SourceFile"


# instance fields
.field public final i:Lcom/honeyspace/common/ui/window/WindowBounds;

.field public final j:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:I

.field public q:I

.field public r:I

.field public final s:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final t:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lw0/h;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lvd/d;->i:Lcom/honeyspace/common/ui/window/WindowBounds;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lvd/d;->j:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v0, 0x7f0900bd

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    move-result v0

    iput v0, p0, Lvd/d;->k:I

    const v0, 0x7f0900be

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    move-result v0

    iput v0, p0, Lvd/d;->l:I

    const v0, 0x7f0900c2

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    move-result v0

    iput v0, p0, Lvd/d;->m:I

    const v0, 0x7f0900c5

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    move-result v0

    iput v0, p0, Lvd/d;->n:I

    const v0, 0x7f0900b9

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    move-result v0

    iput v0, p0, Lvd/d;->o:I

    const v0, 0x7f0900ba

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    move-result v0

    iput v0, p0, Lvd/d;->p:I

    const v0, 0x7f0900d0

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    move-result v0

    iput v0, p0, Lvd/d;->q:I

    const v0, 0x7f0900d4

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p2

    invoke-virtual {p0, v0, p2}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/d;->r:I

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lvd/d;->s:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p1, 0x7f070b23

    invoke-virtual {p0, p1}, Lw0/h;->d(I)I

    move-result p1

    iput p1, p0, Lvd/d;->t:I

    return-void
.end method


# virtual methods
.method public abstract A()I
.end method

.method public abstract B()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract C()I
.end method

.method public abstract D()I
.end method

.method public abstract E()I
.end method

.method public abstract F()I
.end method

.method public abstract G()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract H()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract I()I
.end method

.method public abstract J()I
.end method

.method public abstract K()I
.end method

.method public abstract L()I
.end method

.method public abstract M()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract N()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract O()I
.end method

.method public abstract P()I
.end method

.method public abstract Q()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract R()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract S()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract T()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public final U()I
    .locals 0

    iget-object p0, p0, Lvd/d;->i:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p0

    return p0
.end method

.method public abstract V(IZZZIZZ)V
.end method

.method public abstract W(ZZZZ)V
.end method

.method public X(I)V
    .locals 0

    return-void
.end method

.method public abstract Y()V
.end method

.method public abstract n()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract p()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract s()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract t()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public abstract u()Lkotlinx/coroutines/flow/MutableStateFlow;
.end method

.method public v()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/d;->s:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public abstract w()I
.end method

.method public abstract x()I
.end method

.method public final y()I
    .locals 0

    iget-object p0, p0, Lvd/d;->i:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p0

    return p0
.end method

.method public abstract z()I
.end method
