.class public final Lvd/a;
.super Lvd/d;
.source "SourceFile"


# instance fields
.field public final A:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final B:I

.field public final C:I

.field public final D:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final E:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final F:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final G:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final H:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final I:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final J:I

.field public final K:I

.field public final L:I

.field public final M:I

.field public final N:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final O:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final P:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final Q:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final R:I

.field public final S:I

.field public final T:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final U:I

.field public final V:I

.field public final W:I

.field public X:I

.field public final Y:I

.field public Z:I

.field public final a0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final b0:I

.field public final c0:I

.field public final d0:I

.field public final u:Ltd/a;

.field public final v:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final w:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final x:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final y:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final z:Lkotlinx/coroutines/flow/MutableStateFlow;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Ltd/a;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "marqueeLogic"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lvd/d;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iput-object p3, p0, Lvd/a;->u:Ltd/a;

    const p1, 0x7f09014a

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lvd/a;->v:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/a;->w:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/a;->x:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    const p3, 0x7f090017

    invoke-virtual {p0, p3, p2}, Lw0/h;->e(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/a;->y:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p3, p2}, Lw0/h;->e(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/a;->z:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p2, 0x7f090018

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/a;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p2, 0x7f0902e9

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/a;->B:I

    const p2, 0x7f0902e8

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/a;->C:I

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/a;->D:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/a;->E:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/a;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/a;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p2, 0x7f090179

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/a;->H:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p2, 0x7f090178

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/a;->I:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    const p3, 0x7f09017d

    invoke-virtual {p0, p3, p2}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/a;->J:I

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p3, p2}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/a;->K:I

    const p2, 0x7f09017e

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/a;->L:I

    const p2, 0x7f09017b

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/a;->M:I

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/a;->N:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lvd/a;->O:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p1, 0x7f09024d

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lvd/a;->P:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p1, 0x7f09024e

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lvd/a;->Q:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p1, 0x7f09007f

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    move-result p1

    iput p1, p0, Lvd/a;->R:I

    const p1, 0x7f090080

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    move-result p1

    iput p1, p0, Lvd/a;->S:I

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lvd/a;->T:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p2, 0x7f090102

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/a;->U:I

    const p2, 0x7f090103

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    const p2, 0x7f090130

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    move-result p2

    iput p2, p0, Lvd/a;->V:I

    const p2, 0x7f090131

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    const p2, 0x7f0702b4

    invoke-virtual {p0, p2}, Lw0/h;->d(I)I

    move-result p2

    iput p2, p0, Lvd/a;->W:I

    const p2, 0x7f0702b5

    invoke-virtual {p0, p2}, Lw0/h;->d(I)I

    const p2, 0x7f0702b6

    invoke-virtual {p0, p2}, Lw0/h;->d(I)I

    const p2, 0x7f0702b7

    invoke-virtual {p0, p2}, Lw0/h;->d(I)I

    const p2, 0x7f0702b3

    invoke-virtual {p0, p2}, Lw0/h;->d(I)I

    move-result p2

    iput p2, p0, Lvd/a;->Y:I

    const p2, 0x7f09010e

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    invoke-virtual {p0, p2, p3}, Lw0/h;->e(II)I

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lvd/a;->a0:Lkotlinx/coroutines/flow/MutableStateFlow;

    const p1, 0x7f090173

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    move-result p1

    iput p1, p0, Lvd/a;->b0:I

    const p1, 0x7f090176

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    move-result p1

    iput p1, p0, Lvd/a;->c0:I

    const p1, 0x7f090174

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    move-result p1

    iput p1, p0, Lvd/a;->d0:I

    const p1, 0x7f090175

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lw0/h;->e(II)I

    return-void
.end method


# virtual methods
.method public final A()I
    .locals 0

    iget p0, p0, Lvd/a;->Z:I

    return p0
.end method

.method public final B()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->v:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final C()I
    .locals 0

    iget p0, p0, Lvd/a;->b0:I

    return p0
.end method

.method public final D()I
    .locals 0

    iget p0, p0, Lvd/a;->d0:I

    return p0
.end method

.method public final E()I
    .locals 0

    iget p0, p0, Lvd/a;->c0:I

    return p0
.end method

.method public final F()I
    .locals 0

    iget p0, p0, Lvd/a;->M:I

    return p0
.end method

.method public final G()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->O:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final H()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->N:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final I()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final J()I
    .locals 0

    iget p0, p0, Lvd/a;->J:I

    return p0
.end method

.method public final K()I
    .locals 0

    iget p0, p0, Lvd/a;->K:I

    return p0
.end method

.method public final L()I
    .locals 0

    iget p0, p0, Lvd/a;->L:I

    return p0
.end method

.method public final M()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->P:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final N()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->Q:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final O()I
    .locals 0

    iget p0, p0, Lvd/a;->C:I

    return p0
.end method

.method public final P()I
    .locals 0

    iget p0, p0, Lvd/a;->B:I

    return p0
.end method

.method public final Q()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final R()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->D:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final S()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->E:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final T()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final V(IZZZIZZ)V
    .locals 0

    rsub-int/lit8 p2, p1, 0x8

    iget p3, p0, Lvd/a;->V:I

    mul-int/2addr p2, p3

    iget p3, p0, Lvd/a;->U:I

    add-int/2addr p2, p3

    iget p3, p0, Lvd/a;->W:I

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p0, Lvd/a;->X:I

    iget-object p2, p0, Lvd/a;->H:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    iget p3, p0, Lvd/a;->J:I

    add-int/2addr p2, p3

    mul-int/lit8 p2, p2, 0x3

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result p3

    iget-object p4, p0, Lvd/a;->v:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    iget-object p5, p0, Lvd/a;->y:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Number;

    invoke-virtual {p5}, Ljava/lang/Number;->intValue()I

    move-result p5

    add-int/2addr p5, p4

    iget-object p4, p0, Lvd/a;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    add-int/2addr p4, p5

    iget p5, p0, Lvd/a;->B:I

    add-int/2addr p4, p5

    iget p5, p0, Lvd/a;->X:I

    mul-int/2addr p5, p1

    add-int/2addr p5, p4

    iget p4, p0, Lvd/a;->C:I

    add-int/2addr p5, p4

    iget p4, p0, Lvd/a;->S:I

    add-int/2addr p5, p4

    iget p4, p0, Lvd/a;->R:I

    mul-int/lit8 p4, p4, 0x2

    add-int/2addr p4, p5

    add-int/2addr p4, p2

    iget-object p2, p0, Lvd/a;->P:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    add-int/2addr p2, p4

    iget-object p4, p0, Lvd/a;->Q:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    add-int/2addr p4, p2

    sub-int/2addr p3, p4

    mul-int/lit8 p1, p1, 0x2

    div-int/2addr p3, p1

    iget p1, p0, Lvd/a;->Y:I

    if-le p3, p1, :cond_0

    move p3, p1

    :cond_0
    iget p1, p0, Lvd/a;->X:I

    mul-int/lit8 p3, p3, 0x2

    add-int/2addr p3, p1

    iput p3, p0, Lvd/a;->Z:I

    :cond_1
    return-void
.end method

.method public final W(ZZZZ)V
    .locals 2

    iget-object p2, p0, Lvd/a;->u:Ltd/a;

    const/4 p4, 0x0

    if-eqz p1, :cond_0

    if-nez p3, :cond_0

    invoke-virtual {p2}, Ltd/a;->a()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, p4

    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lvd/a;->D:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-nez p3, :cond_1

    if-nez p1, :cond_1

    invoke-virtual {p2}, Ltd/a;->b()I

    move-result v0

    goto :goto_1

    :cond_1
    move v0, p4

    :goto_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lvd/a;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-nez p1, :cond_2

    if-nez p3, :cond_2

    invoke-virtual {p2}, Ltd/a;->b()I

    move-result v0

    goto :goto_2

    :cond_2
    move v0, p4

    :goto_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lvd/a;->N:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-nez p1, :cond_3

    if-nez p3, :cond_3

    invoke-virtual {p2}, Ltd/a;->a()I

    move-result p4

    :cond_3
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lvd/a;->O:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final Y()V
    .locals 0

    return-void
.end method

.method public final n()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->x:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final p()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->z:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final s()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->y:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final t()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->w:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final u()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final v()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/a;->a0:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final w()I
    .locals 0

    iget p0, p0, Lvd/a;->R:I

    return p0
.end method

.method public final x()I
    .locals 0

    iget p0, p0, Lvd/a;->S:I

    return p0
.end method

.method public final z()I
    .locals 0

    iget p0, p0, Lvd/a;->X:I

    return p0
.end method
