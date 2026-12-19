.class public final Lvd/c;
.super Lvd/d;
.source "SourceFile"


# instance fields
.field public final A:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public B:I

.field public C:I

.field public final D:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final E:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final F:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final G:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final H:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final I:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public J:I

.field public K:I

.field public L:I

.field public M:I

.field public N:I

.field public final O:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final P:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final Q:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final R:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public S:I

.field public T:I

.field public U:I

.field public V:I

.field public W:I

.field public X:I

.field public Y:I

.field public Z:I

.field public a0:I

.field public b0:I

.field public c0:I

.field public final d0:I

.field public e0:I

.field public f0:I

.field public g0:I

.field public h0:I

.field public final u:Ltd/a;

.field public final v:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final w:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final x:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final y:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final z:Lkotlinx/coroutines/flow/MutableStateFlow;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Ltd/a;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "marqueeLogic"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lvd/d;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iput-object p3, p0, Lvd/c;->u:Ltd/a;

    const p1, 0x7f09014a

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lvd/c;->v:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lvd/c;->w:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lvd/c;->x:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p3, 0x7f090017

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v0

    invoke-virtual {p0, p3, v0}, Lw0/h;->e(II)I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lvd/c;->y:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v0, 0x7f0902e9

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lvd/c;->z:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v1, 0x7f070ada

    invoke-virtual {p0, v1}, Lw0/h;->d(I)I

    move-result v1

    invoke-interface {p3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    add-int/2addr p3, v1

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    add-int/2addr v0, p3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lvd/c;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p3, 0x7f0902e8

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v0

    invoke-virtual {p0, p3, v0}, Lw0/h;->e(II)I

    move-result p3

    iput p3, p0, Lvd/c;->C:I

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lvd/c;->D:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lvd/c;->E:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lvd/c;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lvd/c;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p3, 0x7f0902a9

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v0

    invoke-virtual {p0, p3, v0}, Lw0/h;->e(II)I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lvd/c;->H:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p3, 0x7f0902a7

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v0

    invoke-virtual {p0, p3, v0}, Lw0/h;->e(II)I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lvd/c;->I:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p3, 0x7f0902ad

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v0

    invoke-virtual {p0, p3, v0}, Lw0/h;->e(II)I

    move-result p3

    iput p3, p0, Lvd/c;->J:I

    const p3, 0x7f0902af

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v0

    invoke-virtual {p0, p3, v0}, Lw0/h;->e(II)I

    move-result p3

    iput p3, p0, Lvd/c;->K:I

    const p3, 0x7f0902ab

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v0

    invoke-virtual {p0, p3, v0}, Lw0/h;->e(II)I

    move-result p3

    iput p3, p0, Lvd/c;->L:I

    const p3, 0x7f09017e

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v0

    invoke-virtual {p0, p3, v0}, Lw0/h;->e(II)I

    move-result p3

    iput p3, p0, Lvd/c;->M:I

    const p3, 0x7f09017b

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v0

    invoke-virtual {p0, p3, v0}, Lw0/h;->e(II)I

    move-result p3

    iput p3, p0, Lvd/c;->N:I

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lvd/c;->O:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/c;->P:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p2, 0x7f09024d

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/c;->Q:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p2, 0x7f09024e

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/c;->R:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p2, 0x7f09007f

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/c;->S:I

    const p2, 0x7f090080

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/c;->T:I

    const p2, 0x7f090102

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/c;->U:I

    const p2, 0x7f090103

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/c;->V:I

    const p2, 0x7f090130

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/c;->W:I

    const p2, 0x7f090131

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/c;->X:I

    const p2, 0x7f0702b4

    invoke-virtual {p0, p2}, Lw0/h;->d(I)I

    move-result p2

    iput p2, p0, Lvd/c;->Y:I

    const p2, 0x7f0702b5

    invoke-virtual {p0, p2}, Lw0/h;->d(I)I

    move-result p2

    iput p2, p0, Lvd/c;->Z:I

    const p2, 0x7f0702b6

    invoke-virtual {p0, p2}, Lw0/h;->d(I)I

    move-result p2

    iput p2, p0, Lvd/c;->a0:I

    const p2, 0x7f0702b7

    invoke-virtual {p0, p2}, Lw0/h;->d(I)I

    const p2, 0x7f0702b3

    invoke-virtual {p0, p2}, Lw0/h;->d(I)I

    move-result p2

    iput p2, p0, Lvd/c;->d0:I

    const p2, 0x7f09010e

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    const p2, 0x7f0900fa

    invoke-virtual {p0}, Lvd/d;->y()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    sget-object p2, Lcom/honeyspace/ui/common/util/ResourceUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/ResourceUtil;

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/common/util/ResourceUtil;->getNavbarSize(Z)I

    const p1, 0x7f090100

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    const p1, 0x7f090173

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    move-result p1

    iput p1, p0, Lvd/c;->f0:I

    const p1, 0x7f090176

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    move-result p1

    iput p1, p0, Lvd/c;->g0:I

    const p1, 0x7f090174

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    move-result p1

    iput p1, p0, Lvd/c;->h0:I

    const p1, 0x7f090175

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    return-void
.end method


# virtual methods
.method public final A()I
    .locals 0

    iget p0, p0, Lvd/c;->e0:I

    return p0
.end method

.method public final B()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->v:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final C()I
    .locals 0

    iget p0, p0, Lvd/c;->f0:I

    return p0
.end method

.method public final D()I
    .locals 0

    iget p0, p0, Lvd/c;->h0:I

    return p0
.end method

.method public final E()I
    .locals 0

    iget p0, p0, Lvd/c;->g0:I

    return p0
.end method

.method public final F()I
    .locals 0

    iget p0, p0, Lvd/c;->N:I

    return p0
.end method

.method public final G()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->P:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final H()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->O:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final I()I
    .locals 0

    iget p0, p0, Lvd/c;->L:I

    return p0
.end method

.method public final J()I
    .locals 0

    iget p0, p0, Lvd/c;->J:I

    return p0
.end method

.method public final K()I
    .locals 0

    iget p0, p0, Lvd/c;->K:I

    return p0
.end method

.method public final L()I
    .locals 0

    iget p0, p0, Lvd/c;->M:I

    return p0
.end method

.method public final M()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->Q:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final N()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->R:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final O()I
    .locals 0

    iget p0, p0, Lvd/c;->C:I

    return p0
.end method

.method public final P()I
    .locals 0

    iget p0, p0, Lvd/c;->B:I

    return p0
.end method

.method public final Q()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final R()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->D:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final S()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->E:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final T()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final V(IZZZIZZ)V
    .locals 3

    const/4 p6, 0x0

    invoke-virtual {p0, p2, p3, p4, p6}, Lvd/c;->W(ZZZZ)V

    iget-object p7, p0, Lvd/c;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz p4, :cond_2

    iget p2, p0, Lvd/d;->k:I

    rsub-int/lit8 p3, p1, 0x8

    iget p5, p0, Lvd/d;->n:I

    mul-int/2addr p3, p5

    add-int/2addr p3, p2

    iget p2, p0, Lvd/d;->m:I

    if-ge p3, p2, :cond_0

    :goto_0
    move p3, p2

    goto :goto_1

    :cond_0
    iget p2, p0, Lvd/d;->l:I

    if-le p3, p2, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    iput p3, p0, Lvd/c;->b0:I

    goto/16 :goto_6

    :cond_2
    if-eqz p2, :cond_4

    iget v0, p0, Lvd/c;->V:I

    rsub-int/lit8 v1, p1, 0x8

    iget v2, p0, Lvd/c;->X:I

    mul-int/2addr v1, v2

    add-int/2addr v1, v0

    if-eqz p3, :cond_3

    iget p3, p0, Lvd/c;->a0:I

    goto :goto_2

    :cond_3
    iget p3, p0, Lvd/c;->Z:I

    :goto_2
    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    goto :goto_3

    :cond_4
    iget p3, p0, Lvd/c;->U:I

    rsub-int/lit8 v0, p1, 0x8

    iget v1, p0, Lvd/c;->W:I

    mul-int/2addr v0, v1

    add-int/2addr v0, p3

    iget p3, p0, Lvd/c;->Y:I

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    :goto_3
    iput p3, p0, Lvd/c;->b0:I

    if-eqz p2, :cond_5

    goto :goto_5

    :cond_5
    if-nez p5, :cond_6

    iget p2, p0, Lvd/c;->J:I

    goto :goto_4

    :cond_6
    iget p2, p0, Lvd/c;->K:I

    :goto_4
    iget-object p3, p0, Lvd/c;->H:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    add-int/2addr p3, p2

    mul-int/lit8 p6, p3, 0x3

    :goto_5
    if-eqz p1, :cond_8

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    iget-object p3, p0, Lvd/c;->v:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-interface {p7}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Number;

    invoke-virtual {p5}, Ljava/lang/Number;->intValue()I

    move-result p5

    add-int/2addr p5, p3

    iget p3, p0, Lvd/c;->B:I

    add-int/2addr p5, p3

    iget p3, p0, Lvd/c;->b0:I

    mul-int/2addr p3, p1

    add-int/2addr p3, p5

    iget p5, p0, Lvd/c;->C:I

    add-int/2addr p3, p5

    iget p5, p0, Lvd/c;->T:I

    add-int/2addr p3, p5

    iget p5, p0, Lvd/c;->S:I

    mul-int/lit8 p5, p5, 0x2

    add-int/2addr p5, p3

    add-int/2addr p5, p6

    iget-object p3, p0, Lvd/c;->Q:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    add-int/2addr p3, p5

    iget-object p5, p0, Lvd/c;->R:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Number;

    invoke-virtual {p5}, Ljava/lang/Number;->intValue()I

    move-result p5

    add-int/2addr p5, p3

    sub-int/2addr p2, p5

    mul-int/lit8 p3, p1, 0x2

    div-int/2addr p2, p3

    iget p3, p0, Lvd/c;->d0:I

    if-le p2, p3, :cond_7

    move p2, p3

    :cond_7
    iput p2, p0, Lvd/c;->c0:I

    :cond_8
    :goto_6
    iget-object p2, p0, Lvd/c;->z:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object p3, p0, Lvd/c;->y:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz p4, :cond_9

    iget-object p5, p0, Lvd/d;->i:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p5}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p6

    const v0, 0x7f0900cc

    invoke-virtual {p0, v0, p6}, Lw0/h;->e(II)I

    move-result p6

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    invoke-interface {p3, p6}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p5}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p5

    const p6, 0x7f0900c8

    invoke-virtual {p0, p6, p5}, Lw0/h;->e(II)I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-interface {p2, p5}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget p5, p0, Lvd/c;->b0:I

    const p6, 0x7f0900ca

    invoke-virtual {p0, p6, p5}, Lw0/h;->e(II)I

    move-result p5

    invoke-interface {p3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    add-int/2addr p3, p5

    invoke-interface {p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    add-int/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p7, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_7

    :cond_9
    const p5, 0x7f090017

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p6

    invoke-virtual {p0, p5, p6}, Lw0/h;->e(II)I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-interface {p3, p5}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const p5, 0x7f0902e9

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p6

    invoke-virtual {p0, p5, p6}, Lw0/h;->e(II)I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    invoke-interface {p2, p5}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const p5, 0x7f070ada

    invoke-virtual {p0, p5}, Lw0/h;->d(I)I

    move-result p5

    invoke-interface {p3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    add-int/2addr p3, p5

    invoke-interface {p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    add-int/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p7, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_7
    iget p2, p0, Lvd/c;->b0:I

    if-eqz p4, :cond_b

    const/16 p3, 0x8

    if-ge p1, p3, :cond_a

    iget p3, p0, Lvd/d;->p:I

    goto :goto_8

    :cond_a
    iget p3, p0, Lvd/d;->o:I

    :goto_8
    invoke-interface {p7}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Number;

    invoke-virtual {p5}, Ljava/lang/Number;->intValue()I

    move-result p5

    iget-object p6, p0, Lvd/c;->D:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p6}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Ljava/lang/Number;

    invoke-virtual {p6}, Ljava/lang/Number;->intValue()I

    iget p6, p0, Lvd/c;->b0:I

    add-int p7, p6, p3

    mul-int/2addr p7, p1

    add-int/2addr p7, p5

    iget v0, p0, Lvd/d;->r:I

    if-le p7, v0, :cond_c

    sub-int/2addr v0, p5

    mul-int/2addr p6, p1

    sub-int/2addr v0, p6

    div-int p3, v0, p1

    goto :goto_9

    :cond_b
    iget p1, p0, Lvd/c;->c0:I

    mul-int/lit8 p3, p1, 0x2

    :cond_c
    :goto_9
    add-int/2addr p2, p3

    iput p2, p0, Lvd/c;->e0:I

    const p1, 0x7f0900ce

    const/4 p2, -0x1

    if-eqz p4, :cond_d

    iget p3, p0, Lvd/c;->b0:I

    invoke-virtual {p0, p1, p3}, Lw0/h;->e(II)I

    move-result p3

    iget p5, p0, Lvd/d;->q:I

    invoke-static {p3, p5}, Ljava/lang/Math;->max(II)I

    move-result p3

    goto :goto_a

    :cond_d
    move p3, p2

    :goto_a
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    iget-object p5, p0, Lvd/d;->s:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p5, p3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-eqz p4, :cond_e

    iget p2, p0, Lvd/c;->b0:I

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    move-result p2

    :cond_e
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lvd/d;->j:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final W(ZZZZ)V
    .locals 3

    iget-object p4, p0, Lvd/c;->u:Ltd/a;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    if-eqz p3, :cond_0

    iget-object v1, p0, Lvd/d;->i:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    const v2, 0x7f0900d2

    invoke-virtual {p0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    if-nez p3, :cond_1

    invoke-virtual {p4}, Ltd/a;->a()I

    move-result v1

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lvd/c;->D:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    if-nez p3, :cond_2

    const p2, 0x7f0704e0

    invoke-virtual {p0, p2}, Lw0/h;->d(I)I

    move-result p2

    goto :goto_1

    :cond_2
    move p2, v0

    :goto_1
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v1, p0, Lvd/c;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-nez p3, :cond_3

    if-nez p1, :cond_3

    invoke-virtual {p4}, Ltd/a;->b()I

    move-result p2

    goto :goto_2

    :cond_3
    move p2, v0

    :goto_2
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v1, p0, Lvd/c;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-nez p1, :cond_4

    if-nez p3, :cond_4

    invoke-virtual {p4}, Ltd/a;->b()I

    move-result p2

    goto :goto_3

    :cond_4
    move p2, v0

    :goto_3
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v1, p0, Lvd/c;->O:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-nez p1, :cond_5

    if-nez p3, :cond_5

    invoke-virtual {p4}, Ltd/a;->a()I

    move-result v0

    :cond_5
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lvd/c;->P:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final Y()V
    .locals 3

    const v0, 0x7f09014a

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lvd/c;->v:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const v0, 0x7f090017

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lvd/c;->y:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const v0, 0x7f0902e9

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v0, v2}, Lw0/h;->e(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v2, p0, Lvd/c;->z:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const v0, 0x7f070ada

    invoke-virtual {p0, v0}, Lw0/h;->d(I)I

    move-result v0

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    add-int/2addr v1, v0

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lvd/c;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const/4 v0, 0x0

    iput v0, p0, Lvd/c;->B:I

    const v1, 0x7f0902e8

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/c;->C:I

    const v1, 0x7f0902a9

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lvd/c;->H:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const v1, 0x7f0902a7

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lvd/c;->I:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const v1, 0x7f0902ad

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/c;->J:I

    const v1, 0x7f0902af

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/c;->K:I

    const v1, 0x7f0902ab

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/c;->L:I

    const v1, 0x7f09017e

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/c;->M:I

    const v1, 0x7f09017b

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/c;->N:I

    const v1, 0x7f09024d

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lvd/c;->Q:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const v1, 0x7f09024e

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lvd/c;->R:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const v1, 0x7f09007f

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/c;->S:I

    const v1, 0x7f090080

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/c;->T:I

    const v1, 0x7f090102

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/c;->U:I

    const v1, 0x7f0702b4

    invoke-virtual {p0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, p0, Lvd/c;->Y:I

    const v1, 0x7f0702b5

    invoke-virtual {p0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, p0, Lvd/c;->Z:I

    const v1, 0x7f0702b6

    invoke-virtual {p0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, p0, Lvd/c;->a0:I

    const v1, 0x7f090103

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/c;->V:I

    const v1, 0x7f090130

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/c;->W:I

    const v1, 0x7f090131

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/c;->X:I

    const v1, 0x7f09010e

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    const v1, 0x7f0900fa

    invoke-virtual {p0}, Lvd/d;->y()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lw0/h;->e(II)I

    sget-object v1, Lcom/honeyspace/ui/common/util/ResourceUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/ResourceUtil;

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/common/util/ResourceUtil;->getNavbarSize(Z)I

    const v0, 0x7f090100

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    const v0, 0x7f090173

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    move-result v0

    iput v0, p0, Lvd/c;->f0:I

    const v0, 0x7f090176

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    move-result v0

    iput v0, p0, Lvd/c;->g0:I

    const v0, 0x7f090174

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    move-result v0

    iput v0, p0, Lvd/c;->h0:I

    const v0, 0x7f090175

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lw0/h;->e(II)I

    iget-object v0, p0, Lvd/d;->i:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    const v2, 0x7f0900bd

    invoke-virtual {p0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/d;->k:I

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    const v2, 0x7f0900be

    invoke-virtual {p0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/d;->l:I

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    const v2, 0x7f0900c2

    invoke-virtual {p0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/d;->m:I

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    const v2, 0x7f0900c5

    invoke-virtual {p0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/d;->n:I

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    const v2, 0x7f0900b9

    invoke-virtual {p0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/d;->o:I

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    const v2, 0x7f0900ba

    invoke-virtual {p0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/d;->p:I

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v1

    const v2, 0x7f0900d0

    invoke-virtual {p0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, p0, Lvd/d;->q:I

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v0

    const v1, 0x7f0900d4

    invoke-virtual {p0, v1, v0}, Lw0/h;->e(II)I

    move-result v0

    iput v0, p0, Lvd/d;->r:I

    return-void
.end method

.method public final n()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->x:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final p()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->z:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final s()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->y:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final t()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->w:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final u()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/c;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final w()I
    .locals 0

    iget p0, p0, Lvd/c;->S:I

    return p0
.end method

.method public final x()I
    .locals 0

    iget p0, p0, Lvd/c;->T:I

    return p0
.end method

.method public final z()I
    .locals 0

    iget p0, p0, Lvd/c;->b0:I

    return p0
.end method
