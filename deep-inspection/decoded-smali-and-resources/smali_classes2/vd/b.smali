.class public final Lvd/b;
.super Lvd/d;
.source "SourceFile"


# instance fields
.field public final A:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final B:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final C:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public D:I

.field public E:I

.field public final F:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final G:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final H:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final I:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final J:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final K:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public L:I

.field public M:I

.field public N:I

.field public O:I

.field public P:I

.field public final Q:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final R:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final S:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final T:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public U:I

.field public V:I

.field public W:I

.field public X:I

.field public Y:I

.field public Z:I

.field public a0:I

.field public b0:I

.field public c0:I

.field public d0:I

.field public e0:I

.field public f0:I

.field public final g0:I

.field public h0:I

.field public i0:I

.field public j0:I

.field public k0:I

.field public l0:I

.field public m0:I

.field public n0:I

.field public o0:I

.field public p0:I

.field public q0:I

.field public r0:I

.field public s0:I

.field public final t0:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final synthetic u:I

.field public u0:I

.field public final v:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

.field public v0:I

.field public final w:Ltd/a;

.field public final x:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final y:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final z:Lkotlinx/coroutines/flow/MutableStateFlow;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Ltd/a;I)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    iput v5, v0, Lvd/b;->u:I

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v12, 0x1

    const v6, 0x7f0902b0

    const v13, 0x7f0902ae

    const v14, 0x7f0902a8

    const v15, 0x7f0902aa

    const v8, 0x7f070ada

    const-string v9, "marqueeLogic"

    const-string v10, "windowBounds"

    const-string v11, "context"

    if-eq v5, v12, :cond_0

    invoke-static {v1, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p2}, Lvd/d;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iput-object v3, v0, Lvd/b;->v:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iput-object v4, v0, Lvd/b;->w:Ltd/a;

    const v1, 0x7f09008a

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->x:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->y:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->z:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v1, 0x7f090088

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v3, 0x7f090087

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Lw0/h;->e(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    iput-object v3, v0, Lvd/b;->B:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {v0, v8}, Lw0/h;->d(I)I

    move-result v4

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    add-int/2addr v1, v4

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    add-int/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->C:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v1, 0x7f090090

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->E:I

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->H:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->I:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {v0, v15, v1}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->J:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {v0, v14, v1}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->K:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {v0, v13, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->L:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {v0, v6, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->M:I

    const v1, 0x7f0902ab

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->N:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f09017e

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->O:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f09017b

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->P:I

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->Q:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->R:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v1, 0x7f09008b

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->S:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v1, 0x7f09008c

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->T:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f09007f

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->U:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f090080

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->V:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f090102

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->W:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f090103

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->X:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f090130

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->Y:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f090131

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->Z:I

    const v1, 0x7f0702b4

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, v0, Lvd/b;->a0:I

    const v1, 0x7f0702b5

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, v0, Lvd/b;->b0:I

    const v1, 0x7f0702b6

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, v0, Lvd/b;->c0:I

    const v1, 0x7f0702b7

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, v0, Lvd/b;->d0:I

    const v1, 0x7f0702b3

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, v0, Lvd/b;->g0:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f09010e

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f090101

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v1

    const v3, 0x7f0900fb

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    sget-object v1, Lcom/honeyspace/ui/common/util/ResourceUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/ResourceUtil;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/common/util/ResourceUtil;->getNavbarSize(Z)I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v3, 0x7f090173

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->i0:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v3, 0x7f090176

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->j0:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v3, 0x7f090174

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->k0:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v3, 0x7f090175

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    const v3, 0x7f0900c7

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->l0:I

    const v1, 0x7f0900c1

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->m0:I

    const v1, 0x7f0900c3

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->n0:I

    const v1, 0x7f0900c6

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->o0:I

    const v1, 0x7f0900c0

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->p0:I

    const v1, 0x7f0900bf

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->q0:I

    const v1, 0x7f0900d1

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->r0:I

    const v1, 0x7f0900d5

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->s0:I

    const v1, 0x7f0900cf

    invoke-virtual/range {p0 .. p0}, Lvd/b;->z()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->t0:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v1, 0x7f09008d

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->u0:I

    const v1, 0x7f09008e

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->v0:I

    return-void

    :cond_0
    invoke-static {v1, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p2}, Lvd/d;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iput-object v3, v0, Lvd/b;->v:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iput-object v4, v0, Lvd/b;->w:Ltd/a;

    const v1, 0x7f09014a

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    const v3, 0x7f0704dd

    invoke-virtual {v0, v3}, Lw0/h;->d(I)I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->x:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->y:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->z:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v1, 0x7f090017

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v4

    invoke-virtual {v0, v1, v4}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v4, 0x7f0902e9

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v5

    invoke-virtual {v0, v4, v5}, Lw0/h;->e(II)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    iput-object v4, v0, Lvd/b;->B:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual {v0, v8}, Lw0/h;->d(I)I

    move-result v5

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    add-int/2addr v1, v5

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    add-int/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->C:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v1, 0x7f0902e8

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v4

    invoke-virtual {v0, v1, v4}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->E:I

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->H:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->I:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {v0, v15, v1}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->J:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {v0, v14, v1}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->K:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {v0, v13, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->L:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {v0, v6, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->M:I

    const v1, 0x7f0902ac

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v4

    invoke-virtual {v0, v1, v4}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->N:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v4, 0x7f09017e

    invoke-virtual {v0, v4, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->O:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v4, 0x7f09017b

    invoke-virtual {v0, v4, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->P:I

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->Q:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v7}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->R:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v1, 0x7f09024d

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v4

    invoke-virtual {v0, v1, v4}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->S:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v1, 0x7f09024e

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v4

    invoke-virtual {v0, v1, v4}, Lw0/h;->e(II)I

    move-result v1

    invoke-virtual {v0, v3}, Lw0/h;->d(I)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->T:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f09007f

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->U:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f090080

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->V:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f090102

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->W:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f090103

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->X:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f090130

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->Y:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f090131

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->Z:I

    const v1, 0x7f0702b4

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, v0, Lvd/b;->a0:I

    const v1, 0x7f0702b5

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, v0, Lvd/b;->b0:I

    const v1, 0x7f0702b6

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, v0, Lvd/b;->c0:I

    const v1, 0x7f0702b7

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, v0, Lvd/b;->d0:I

    const v1, 0x7f0702b3

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, v0, Lvd/b;->g0:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f09010e

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v3, 0x7f090101

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v1

    const v3, 0x7f0900fb

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    sget-object v1, Lcom/honeyspace/ui/common/util/ResourceUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/ResourceUtil;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/common/util/ResourceUtil;->getNavbarSize(Z)I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v3, 0x7f090173

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->i0:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v3, 0x7f090176

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->j0:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v3, 0x7f090174

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->k0:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v3, 0x7f090175

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    const v3, 0x7f0900c7

    invoke-virtual {v0, v3, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->l0:I

    const v1, 0x7f0900c1

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->m0:I

    const v1, 0x7f0900c3

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->n0:I

    const v1, 0x7f0900c6

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->o0:I

    const v1, 0x7f0900c0

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->p0:I

    const v1, 0x7f0900bf

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->q0:I

    const v1, 0x7f0900d1

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->r0:I

    const v1, 0x7f0900d5

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->s0:I

    const v1, 0x7f0900cf

    invoke-virtual/range {p0 .. p0}, Lvd/b;->z()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lvd/b;->t0:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v1, 0x7f09008d

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->u0:I

    const v1, 0x7f09008e

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->v0:I

    return-void
.end method


# virtual methods
.method public final A()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->h0:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->h0:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final B()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->x:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final C()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->i0:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->i0:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final D()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->k0:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->k0:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final E()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->j0:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->j0:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final F()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->P:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->P:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final G()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->R:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final H()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->Q:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final I()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->N:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->N:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final J()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->L:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->L:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final K()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->M:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->M:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final L()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->O:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->O:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final M()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->S:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final N()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->T:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final O()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->E:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->E:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final P()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->D:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->D:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final Q()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->I:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final R()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final S()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final T()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->H:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final V(IZZZIZZ)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    iget v5, v0, Lvd/b;->g0:I

    iget-object v6, v0, Lvd/b;->T:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v7, v0, Lvd/b;->S:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v8, v0, Lvd/b;->C:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v9, v0, Lvd/b;->x:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget v10, v0, Lvd/b;->u:I

    const-wide/high16 v12, 0x4024000000000000L    # 10.0

    iget-object v14, v0, Lw0/h;->h:Ljava/lang/Object;

    iget-object v15, v0, Lvd/b;->v:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    packed-switch v10, :pswitch_data_0

    goto/16 :goto_14

    :pswitch_0
    move/from16 v11, p7

    invoke-virtual {v0, v2, v3, v4, v11}, Lvd/b;->W(ZZZZ)V

    if-eqz v4, :cond_2

    packed-switch v10, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    iget v2, v0, Lvd/b;->l0:I

    goto :goto_1

    :goto_0
    iget v2, v0, Lvd/b;->l0:I

    :goto_1
    rsub-int/lit8 v3, v1, 0xa

    packed-switch v10, :pswitch_data_2

    goto :goto_2

    :pswitch_2
    iget v5, v0, Lvd/b;->o0:I

    goto :goto_3

    :goto_2
    iget v5, v0, Lvd/b;->o0:I

    :goto_3
    mul-int/2addr v5, v3

    add-int/2addr v5, v2

    invoke-virtual/range {p0 .. p0}, Lvd/b;->c0()I

    move-result v2

    if-ge v5, v2, :cond_0

    invoke-virtual/range {p0 .. p0}, Lvd/b;->c0()I

    move-result v5

    goto :goto_4

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lvd/b;->b0()I

    move-result v2

    if-le v5, v2, :cond_1

    invoke-virtual/range {p0 .. p0}, Lvd/b;->b0()I

    move-result v5

    :cond_1
    :goto_4
    invoke-virtual {v0, v5}, Lvd/b;->j0(I)V

    goto/16 :goto_13

    :cond_2
    invoke-virtual {v15}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v11

    invoke-interface {v11}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Boolean;

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    if-eqz v11, :cond_9

    sget-object v11, Lcom/honeyspace/ui/common/util/ResourceUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/ResourceUtil;

    move-object v15, v14

    check-cast v15, Landroid/content/Context;

    invoke-virtual {v11, v15}, Lcom/honeyspace/ui/common/util/ResourceUtil;->getScreenInches(Landroid/content/Context;)D

    move-result-wide v16

    cmpl-double v11, v16, v12

    if-ltz v11, :cond_5

    if-eqz v2, :cond_4

    iget v11, v0, Lvd/b;->u0:I

    rsub-int/lit8 v12, v1, 0x8

    invoke-virtual/range {p0 .. p0}, Lvd/b;->h0()I

    move-result v13

    mul-int/2addr v13, v12

    add-int/2addr v13, v11

    if-eqz v3, :cond_3

    invoke-virtual/range {p0 .. p0}, Lvd/b;->f0()I

    move-result v3

    goto :goto_5

    :cond_3
    invoke-virtual/range {p0 .. p0}, Lvd/b;->e0()I

    move-result v3

    :goto_5
    invoke-static {v13, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto/16 :goto_e

    :cond_4
    iget v3, v0, Lvd/b;->u0:I

    rsub-int/lit8 v11, v1, 0x8

    invoke-virtual/range {p0 .. p0}, Lvd/b;->g0()I

    move-result v12

    mul-int/2addr v12, v11

    add-int/2addr v12, v3

    invoke-virtual/range {p0 .. p0}, Lvd/b;->d0()I

    move-result v3

    invoke-static {v12, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto/16 :goto_e

    :cond_5
    if-eqz v2, :cond_7

    iget v11, v0, Lvd/b;->v0:I

    rsub-int/lit8 v12, v1, 0xa

    invoke-virtual/range {p0 .. p0}, Lvd/b;->h0()I

    move-result v13

    mul-int/2addr v13, v12

    add-int/2addr v13, v11

    if-eqz v3, :cond_6

    invoke-virtual/range {p0 .. p0}, Lvd/b;->f0()I

    move-result v3

    goto :goto_6

    :cond_6
    invoke-virtual/range {p0 .. p0}, Lvd/b;->e0()I

    move-result v3

    :goto_6
    invoke-static {v13, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_e

    :cond_7
    iget v11, v0, Lvd/b;->v0:I

    rsub-int/lit8 v12, v1, 0xa

    invoke-virtual/range {p0 .. p0}, Lvd/b;->g0()I

    move-result v13

    mul-int/2addr v13, v12

    add-int/2addr v13, v11

    if-eqz v3, :cond_8

    invoke-virtual/range {p0 .. p0}, Lvd/b;->f0()I

    move-result v3

    goto :goto_7

    :cond_8
    invoke-virtual/range {p0 .. p0}, Lvd/b;->d0()I

    move-result v3

    :goto_7
    invoke-static {v13, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_e

    :cond_9
    if-eqz v2, :cond_b

    packed-switch v10, :pswitch_data_3

    goto :goto_8

    :pswitch_3
    iget v11, v0, Lvd/b;->X:I

    goto :goto_9

    :goto_8
    iget v11, v0, Lvd/b;->X:I

    :goto_9
    rsub-int/lit8 v12, v1, 0x8

    invoke-virtual/range {p0 .. p0}, Lvd/b;->h0()I

    move-result v13

    mul-int/2addr v13, v12

    add-int/2addr v13, v11

    if-eqz v3, :cond_a

    packed-switch v10, :pswitch_data_4

    goto :goto_a

    :pswitch_4
    iget v3, v0, Lvd/b;->c0:I

    goto :goto_b

    :goto_a
    iget v3, v0, Lvd/b;->c0:I

    goto :goto_b

    :cond_a
    invoke-virtual/range {p0 .. p0}, Lvd/b;->e0()I

    move-result v3

    :goto_b
    invoke-static {v13, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_e

    :cond_b
    packed-switch v10, :pswitch_data_5

    goto :goto_c

    :pswitch_5
    iget v3, v0, Lvd/b;->W:I

    goto :goto_d

    :goto_c
    iget v3, v0, Lvd/b;->W:I

    :goto_d
    rsub-int/lit8 v11, v1, 0x8

    invoke-virtual/range {p0 .. p0}, Lvd/b;->g0()I

    move-result v12

    mul-int/2addr v12, v11

    add-int/2addr v12, v3

    invoke-virtual/range {p0 .. p0}, Lvd/b;->d0()I

    move-result v3

    invoke-static {v12, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    :goto_e
    invoke-virtual {v0, v3}, Lvd/b;->j0(I)V

    if-eqz v2, :cond_c

    const/4 v3, 0x0

    goto :goto_f

    :cond_c
    invoke-virtual/range {p0 .. p0}, Lvd/b;->L()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lvd/b;->F()I

    move-result v3

    add-int/2addr v3, v2

    mul-int/lit8 v3, v3, 0x3

    :goto_f
    if-eqz p6, :cond_d

    check-cast v14, Landroid/content/Context;

    invoke-virtual {v14}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v14}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v11

    iget v11, v11, Landroid/util/DisplayMetrics;->widthPixels:I

    const/4 v12, 0x1

    const v13, 0x7f09015c

    invoke-virtual {v2, v13, v11, v12}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v2

    float-to-int v2, v2

    invoke-virtual/range {p0 .. p0}, Lvd/b;->z()I

    move-result v11

    add-int/2addr v11, v2

    goto :goto_10

    :cond_d
    const/4 v11, 0x0

    :goto_10
    if-eqz v1, :cond_f

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v2

    invoke-interface {v9}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    invoke-interface {v8}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    add-int/2addr v8, v9

    invoke-virtual/range {p0 .. p0}, Lvd/b;->P()I

    move-result v9

    add-int/2addr v9, v8

    invoke-virtual/range {p0 .. p0}, Lvd/b;->z()I

    move-result v8

    mul-int/2addr v8, v1

    add-int/2addr v8, v9

    add-int/2addr v8, v11

    invoke-virtual/range {p0 .. p0}, Lvd/b;->O()I

    move-result v9

    add-int/2addr v9, v8

    invoke-virtual/range {p0 .. p0}, Lvd/b;->x()I

    move-result v8

    add-int/2addr v8, v9

    invoke-virtual/range {p0 .. p0}, Lvd/b;->w()I

    move-result v9

    mul-int/lit8 v9, v9, 0x2

    add-int/2addr v9, v8

    add-int/2addr v9, v3

    invoke-interface {v7}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    add-int/2addr v3, v9

    invoke-interface {v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    add-int/2addr v6, v3

    sub-int/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    mul-int/lit8 v3, v1, 0x2

    div-int/2addr v2, v3

    if-le v2, v5, :cond_e

    goto :goto_11

    :cond_e
    move v5, v2

    :goto_11
    packed-switch v10, :pswitch_data_6

    goto :goto_12

    :pswitch_6
    iput v5, v0, Lvd/b;->f0:I

    goto :goto_13

    :goto_12
    iput v5, v0, Lvd/b;->f0:I

    :cond_f
    :goto_13
    invoke-virtual {v0, v4}, Lvd/b;->l0(Z)V

    invoke-virtual {v0, v1, v4}, Lvd/b;->k0(IZ)V

    invoke-virtual {v0, v4}, Lvd/b;->m0(Z)V

    invoke-virtual {v0, v4}, Lvd/b;->n0(Z)V

    return-void

    :goto_14
    const/4 v11, 0x0

    invoke-virtual {v0, v2, v3, v4, v11}, Lvd/b;->W(ZZZZ)V

    if-eqz v4, :cond_12

    packed-switch v10, :pswitch_data_7

    goto :goto_15

    :pswitch_7
    iget v2, v0, Lvd/b;->l0:I

    goto :goto_16

    :goto_15
    iget v2, v0, Lvd/b;->l0:I

    :goto_16
    rsub-int/lit8 v3, v1, 0xa

    packed-switch v10, :pswitch_data_8

    goto :goto_17

    :pswitch_8
    iget v5, v0, Lvd/b;->o0:I

    goto :goto_18

    :goto_17
    iget v5, v0, Lvd/b;->o0:I

    :goto_18
    mul-int/2addr v5, v3

    add-int/2addr v5, v2

    invoke-virtual/range {p0 .. p0}, Lvd/b;->c0()I

    move-result v2

    if-ge v5, v2, :cond_10

    invoke-virtual/range {p0 .. p0}, Lvd/b;->c0()I

    move-result v5

    goto :goto_19

    :cond_10
    invoke-virtual/range {p0 .. p0}, Lvd/b;->b0()I

    move-result v2

    if-le v5, v2, :cond_11

    invoke-virtual/range {p0 .. p0}, Lvd/b;->b0()I

    move-result v5

    :cond_11
    :goto_19
    invoke-virtual {v0, v5}, Lvd/b;->j0(I)V

    goto/16 :goto_28

    :cond_12
    invoke-virtual {v15}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v15

    invoke-interface {v15}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Boolean;

    invoke-virtual {v15}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    if-eqz v15, :cond_19

    sget-object v15, Lcom/honeyspace/ui/common/util/ResourceUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/ResourceUtil;

    check-cast v14, Landroid/content/Context;

    invoke-virtual {v15, v14}, Lcom/honeyspace/ui/common/util/ResourceUtil;->getScreenInches(Landroid/content/Context;)D

    move-result-wide v14

    cmpl-double v12, v14, v12

    if-ltz v12, :cond_15

    if-eqz v2, :cond_14

    iget v12, v0, Lvd/b;->u0:I

    rsub-int/lit8 v13, v1, 0x8

    invoke-virtual/range {p0 .. p0}, Lvd/b;->h0()I

    move-result v14

    mul-int/2addr v14, v13

    add-int/2addr v14, v12

    if-eqz v3, :cond_13

    invoke-virtual/range {p0 .. p0}, Lvd/b;->f0()I

    move-result v3

    goto :goto_1a

    :cond_13
    invoke-virtual/range {p0 .. p0}, Lvd/b;->e0()I

    move-result v3

    :goto_1a
    invoke-static {v14, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto/16 :goto_23

    :cond_14
    iget v3, v0, Lvd/b;->u0:I

    rsub-int/lit8 v12, v1, 0x8

    invoke-virtual/range {p0 .. p0}, Lvd/b;->g0()I

    move-result v13

    mul-int/2addr v13, v12

    add-int/2addr v13, v3

    invoke-virtual/range {p0 .. p0}, Lvd/b;->d0()I

    move-result v3

    invoke-static {v13, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto/16 :goto_23

    :cond_15
    if-eqz v2, :cond_17

    iget v12, v0, Lvd/b;->v0:I

    rsub-int/lit8 v13, v1, 0xa

    invoke-virtual/range {p0 .. p0}, Lvd/b;->h0()I

    move-result v14

    mul-int/2addr v14, v13

    add-int/2addr v14, v12

    if-eqz v3, :cond_16

    invoke-virtual/range {p0 .. p0}, Lvd/b;->f0()I

    move-result v3

    goto :goto_1b

    :cond_16
    invoke-virtual/range {p0 .. p0}, Lvd/b;->e0()I

    move-result v3

    :goto_1b
    invoke-static {v14, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_23

    :cond_17
    iget v12, v0, Lvd/b;->v0:I

    rsub-int/lit8 v13, v1, 0xa

    invoke-virtual/range {p0 .. p0}, Lvd/b;->g0()I

    move-result v14

    mul-int/2addr v14, v13

    add-int/2addr v14, v12

    if-eqz v3, :cond_18

    invoke-virtual/range {p0 .. p0}, Lvd/b;->f0()I

    move-result v3

    goto :goto_1c

    :cond_18
    invoke-virtual/range {p0 .. p0}, Lvd/b;->d0()I

    move-result v3

    :goto_1c
    invoke-static {v14, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_23

    :cond_19
    if-eqz v2, :cond_1b

    packed-switch v10, :pswitch_data_9

    goto :goto_1d

    :pswitch_9
    iget v12, v0, Lvd/b;->X:I

    goto :goto_1e

    :goto_1d
    iget v12, v0, Lvd/b;->X:I

    :goto_1e
    rsub-int/lit8 v13, v1, 0x8

    invoke-virtual/range {p0 .. p0}, Lvd/b;->h0()I

    move-result v14

    mul-int/2addr v14, v13

    add-int/2addr v14, v12

    if-eqz v3, :cond_1a

    packed-switch v10, :pswitch_data_a

    goto :goto_1f

    :pswitch_a
    iget v3, v0, Lvd/b;->c0:I

    goto :goto_20

    :goto_1f
    iget v3, v0, Lvd/b;->c0:I

    goto :goto_20

    :cond_1a
    invoke-virtual/range {p0 .. p0}, Lvd/b;->e0()I

    move-result v3

    :goto_20
    invoke-static {v14, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_23

    :cond_1b
    packed-switch v10, :pswitch_data_b

    goto :goto_21

    :pswitch_b
    iget v3, v0, Lvd/b;->W:I

    goto :goto_22

    :goto_21
    iget v3, v0, Lvd/b;->W:I

    :goto_22
    rsub-int/lit8 v12, v1, 0x8

    invoke-virtual/range {p0 .. p0}, Lvd/b;->g0()I

    move-result v13

    mul-int/2addr v13, v12

    add-int/2addr v13, v3

    invoke-virtual/range {p0 .. p0}, Lvd/b;->d0()I

    move-result v3

    invoke-static {v13, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    :goto_23
    invoke-virtual {v0, v3}, Lvd/b;->j0(I)V

    if-eqz v2, :cond_1c

    goto :goto_25

    :cond_1c
    if-nez p5, :cond_1d

    invoke-virtual/range {p0 .. p0}, Lvd/b;->J()I

    move-result v2

    goto :goto_24

    :cond_1d
    invoke-virtual/range {p0 .. p0}, Lvd/b;->K()I

    move-result v2

    :goto_24
    iget-object v3, v0, Lvd/b;->J:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    add-int/2addr v3, v2

    mul-int/lit8 v11, v3, 0x3

    :goto_25
    if-eqz v1, :cond_1f

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v2

    invoke-interface {v9}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-interface {v8}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    add-int/2addr v8, v3

    invoke-virtual/range {p0 .. p0}, Lvd/b;->P()I

    move-result v3

    add-int/2addr v3, v8

    invoke-virtual/range {p0 .. p0}, Lvd/b;->z()I

    move-result v8

    mul-int/2addr v8, v1

    add-int/2addr v8, v3

    invoke-virtual/range {p0 .. p0}, Lvd/b;->O()I

    move-result v3

    add-int/2addr v3, v8

    invoke-virtual/range {p0 .. p0}, Lvd/b;->x()I

    move-result v8

    add-int/2addr v8, v3

    invoke-virtual/range {p0 .. p0}, Lvd/b;->w()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v8

    add-int/2addr v3, v11

    invoke-interface {v7}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    add-int/2addr v7, v3

    invoke-interface {v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    add-int/2addr v3, v7

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    mul-int/lit8 v3, v1, 0x2

    div-int/2addr v2, v3

    if-le v2, v5, :cond_1e

    goto :goto_26

    :cond_1e
    move v5, v2

    :goto_26
    packed-switch v10, :pswitch_data_c

    goto :goto_27

    :pswitch_c
    iput v5, v0, Lvd/b;->f0:I

    goto :goto_28

    :goto_27
    iput v5, v0, Lvd/b;->f0:I

    :cond_1f
    :goto_28
    invoke-virtual {v0, v4}, Lvd/b;->l0(Z)V

    invoke-virtual {v0, v1, v4}, Lvd/b;->k0(IZ)V

    invoke-virtual {v0, v4}, Lvd/b;->m0(Z)V

    invoke-virtual {v0, v4}, Lvd/b;->n0(Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_2
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_3
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x0
        :pswitch_4
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x0
        :pswitch_5
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x0
        :pswitch_6
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0x0
        :pswitch_7
    .end packed-switch

    :pswitch_data_8
    .packed-switch 0x0
        :pswitch_8
    .end packed-switch

    :pswitch_data_9
    .packed-switch 0x0
        :pswitch_9
    .end packed-switch

    :pswitch_data_a
    .packed-switch 0x0
        :pswitch_a
    .end packed-switch

    :pswitch_data_b
    .packed-switch 0x0
        :pswitch_b
    .end packed-switch

    :pswitch_data_c
    .packed-switch 0x0
        :pswitch_c
    .end packed-switch
.end method

.method public final W(ZZZZ)V
    .locals 13

    move-object v0, p0

    iget-object v1, v0, Lvd/b;->R:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v2, v0, Lvd/b;->Q:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v3, v0, Lvd/b;->H:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v4, v0, Lvd/b;->I:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v5, v0, Lvd/b;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget v6, v0, Lvd/b;->u:I

    const v7, 0x7f0704e0

    const v8, 0x7f0900d2

    iget-object v9, v0, Lvd/b;->w:Ltd/a;

    iget-object v10, v0, Lvd/d;->i:Lcom/honeyspace/common/ui/window/WindowBounds;

    const/4 v11, 0x0

    packed-switch v6, :pswitch_data_0

    goto/16 :goto_6

    :pswitch_0
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v12, v0, Lvd/b;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v12, v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    if-eqz p3, :cond_0

    invoke-virtual {v10}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v6

    invoke-virtual {p0, v8, v6}, Lw0/h;->e(II)I

    move-result v6

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    if-nez p3, :cond_1

    invoke-virtual {v9}, Ltd/a;->a()I

    move-result v6

    goto :goto_0

    :cond_1
    move v6, v11

    :goto_0
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    if-nez p3, :cond_2

    invoke-virtual {p0, v7}, Lw0/h;->d(I)I

    move-result v5

    goto :goto_1

    :cond_2
    move v5, v11

    :goto_1
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-nez p3, :cond_3

    if-nez p1, :cond_3

    invoke-virtual {v9}, Ltd/a;->b()I

    move-result v4

    goto :goto_2

    :cond_3
    move v4, v11

    :goto_2
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    if-nez p3, :cond_4

    const v3, 0x7f090089

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v4

    invoke-virtual {p0, v3, v4}, Lw0/h;->e(II)I

    move-result v3

    goto :goto_3

    :cond_4
    move v3, v11

    :goto_3
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, v0, Lvd/b;->y:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v4, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-eqz p1, :cond_5

    if-eqz p4, :cond_5

    invoke-virtual {v10}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Insets;->bottom:I

    goto :goto_4

    :cond_5
    move v3, v11

    :goto_4
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v0, v0, Lvd/b;->z:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-nez p1, :cond_6

    if-nez p3, :cond_6

    invoke-virtual {v9}, Ltd/a;->b()I

    move-result v0

    goto :goto_5

    :cond_6
    move v0, v11

    :goto_5
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-nez p1, :cond_7

    if-nez p3, :cond_7

    invoke-virtual {v9}, Ltd/a;->a()I

    move-result v11

    :cond_7
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void

    :goto_6
    if-eqz p1, :cond_8

    if-eqz p3, :cond_8

    invoke-virtual {v10}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v6

    invoke-virtual {p0, v8, v6}, Lw0/h;->e(II)I

    move-result v6

    goto :goto_7

    :cond_8
    if-eqz p1, :cond_9

    if-nez p3, :cond_9

    invoke-virtual {v9}, Ltd/a;->a()I

    move-result v6

    goto :goto_7

    :cond_9
    move v6, v11

    :goto_7
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-eqz p1, :cond_a

    if-eqz p2, :cond_a

    if-nez p3, :cond_a

    invoke-virtual {p0, v7}, Lw0/h;->d(I)I

    move-result v0

    goto :goto_8

    :cond_a
    move v0, v11

    :goto_8
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v4, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-nez p3, :cond_b

    if-nez p1, :cond_b

    invoke-virtual {v9}, Ltd/a;->b()I

    move-result v0

    goto :goto_9

    :cond_b
    move v0, v11

    :goto_9
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-nez p1, :cond_c

    if-nez p3, :cond_c

    invoke-virtual {v9}, Ltd/a;->b()I

    move-result v0

    goto :goto_a

    :cond_c
    move v0, v11

    :goto_a
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    if-nez p1, :cond_d

    if-nez p3, :cond_d

    invoke-virtual {v9}, Ltd/a;->a()I

    move-result v11

    :cond_d
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final X(I)V
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0, p1}, Lvd/b;->i0(I)V

    return-void

    :goto_0
    invoke-virtual {p0, p1}, Lvd/b;->i0(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final Y()V
    .locals 16

    move-object/from16 v0, p0

    iget-object v12, v0, Lvd/b;->T:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v13, v0, Lvd/b;->S:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v14, v0, Lvd/b;->K:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v15, v0, Lvd/b;->J:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v1, v0, Lvd/b;->C:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v2, v0, Lvd/b;->x:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v3, v0, Lvd/b;->B:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v4, v0, Lvd/b;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget v5, v0, Lvd/b;->u:I

    const v8, 0x7f0902aa

    const v9, 0x7f0902e8

    const/4 v10, 0x0

    const v11, 0x7f070ada

    packed-switch v5, :pswitch_data_0

    goto/16 :goto_36

    :pswitch_0
    const v6, 0x7f09008a

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v7

    invoke-virtual {v0, v6, v7}, Lw0/h;->e(II)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const v2, 0x7f090088

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v6

    invoke-virtual {v0, v2, v6}, Lw0/h;->e(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const v2, 0x7f090087

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v6

    invoke-virtual {v0, v2, v6}, Lw0/h;->e(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v0, v11}, Lw0/h;->d(I)I

    move-result v2

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    add-int/2addr v4, v2

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    add-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    packed-switch v5, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    iput v10, v0, Lvd/b;->D:I

    goto :goto_1

    :goto_0
    iput v10, v0, Lvd/b;->D:I

    :goto_1
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {v0, v9, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_2

    goto :goto_2

    :pswitch_2
    iput v1, v0, Lvd/b;->E:I

    goto :goto_3

    :goto_2
    iput v1, v0, Lvd/b;->E:I

    :goto_3
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {v0, v8, v1}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v15, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f0902a8

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v14, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f0902ae

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_3

    goto :goto_4

    :pswitch_3
    iput v1, v0, Lvd/b;->L:I

    goto :goto_5

    :goto_4
    iput v1, v0, Lvd/b;->L:I

    :goto_5
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f0902b0

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_4

    goto :goto_6

    :pswitch_4
    iput v1, v0, Lvd/b;->M:I

    goto :goto_7

    :goto_6
    iput v1, v0, Lvd/b;->M:I

    :goto_7
    const v1, 0x7f0902ab

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_5

    goto :goto_8

    :pswitch_5
    iput v1, v0, Lvd/b;->N:I

    goto :goto_9

    :goto_8
    iput v1, v0, Lvd/b;->N:I

    :goto_9
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f09017e

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_6

    goto :goto_a

    :pswitch_6
    iput v1, v0, Lvd/b;->O:I

    goto :goto_b

    :goto_a
    iput v1, v0, Lvd/b;->O:I

    :goto_b
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f09017b

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_7

    goto :goto_c

    :pswitch_7
    iput v1, v0, Lvd/b;->P:I

    goto :goto_d

    :goto_c
    iput v1, v0, Lvd/b;->P:I

    :goto_d
    const v1, 0x7f09008b

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const v1, 0x7f09008c

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v12, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f09007f

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_8

    goto :goto_e

    :pswitch_8
    iput v1, v0, Lvd/b;->U:I

    goto :goto_f

    :goto_e
    iput v1, v0, Lvd/b;->U:I

    :goto_f
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f090080

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_9

    goto :goto_10

    :pswitch_9
    iput v1, v0, Lvd/b;->V:I

    goto :goto_11

    :goto_10
    iput v1, v0, Lvd/b;->V:I

    :goto_11
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f090102

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_a

    goto :goto_12

    :pswitch_a
    iput v1, v0, Lvd/b;->W:I

    goto :goto_13

    :goto_12
    iput v1, v0, Lvd/b;->W:I

    :goto_13
    const v1, 0x7f0702b4

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    packed-switch v5, :pswitch_data_b

    goto :goto_14

    :pswitch_b
    iput v1, v0, Lvd/b;->a0:I

    goto :goto_15

    :goto_14
    iput v1, v0, Lvd/b;->a0:I

    :goto_15
    const v1, 0x7f0702b5

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    packed-switch v5, :pswitch_data_c

    goto :goto_16

    :pswitch_c
    iput v1, v0, Lvd/b;->b0:I

    goto :goto_17

    :goto_16
    iput v1, v0, Lvd/b;->b0:I

    :goto_17
    const v1, 0x7f0702b6

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    packed-switch v5, :pswitch_data_d

    goto :goto_18

    :pswitch_d
    iput v1, v0, Lvd/b;->c0:I

    goto :goto_19

    :goto_18
    iput v1, v0, Lvd/b;->c0:I

    :goto_19
    const v1, 0x7f0702b7

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    iput v1, v0, Lvd/b;->d0:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f090103

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_e

    goto :goto_1a

    :pswitch_e
    iput v1, v0, Lvd/b;->X:I

    goto :goto_1b

    :goto_1a
    iput v1, v0, Lvd/b;->X:I

    :goto_1b
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f090130

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_f

    goto :goto_1c

    :pswitch_f
    iput v1, v0, Lvd/b;->Y:I

    goto :goto_1d

    :goto_1c
    iput v1, v0, Lvd/b;->Y:I

    :goto_1d
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f090131

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_10

    goto :goto_1e

    :pswitch_10
    iput v1, v0, Lvd/b;->Z:I

    goto :goto_1f

    :goto_1e
    iput v1, v0, Lvd/b;->Z:I

    :goto_1f
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f09010e

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f09008d

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->u0:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f09008e

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->v0:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v1

    const v2, 0x7f0900fb

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    sget-object v1, Lcom/honeyspace/ui/common/util/ResourceUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/ResourceUtil;

    invoke-virtual {v1, v10}, Lcom/honeyspace/ui/common/util/ResourceUtil;->getNavbarSize(Z)I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f090101

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v2, 0x7f090173

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_11

    goto :goto_20

    :pswitch_11
    iput v1, v0, Lvd/b;->i0:I

    goto :goto_21

    :goto_20
    iput v1, v0, Lvd/b;->i0:I

    :goto_21
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v2, 0x7f090176

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_12

    goto :goto_22

    :pswitch_12
    iput v1, v0, Lvd/b;->j0:I

    goto :goto_23

    :goto_22
    iput v1, v0, Lvd/b;->j0:I

    :goto_23
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v2, 0x7f090174

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_13

    goto :goto_24

    :pswitch_13
    iput v1, v0, Lvd/b;->k0:I

    goto :goto_25

    :goto_24
    iput v1, v0, Lvd/b;->k0:I

    :goto_25
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v2, 0x7f090175

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    iget-object v1, v0, Lvd/d;->i:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    const v3, 0x7f0900c7

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_14

    goto :goto_26

    :pswitch_14
    iput v2, v0, Lvd/b;->l0:I

    goto :goto_27

    :goto_26
    iput v2, v0, Lvd/b;->l0:I

    :goto_27
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    const v3, 0x7f0900c1

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_15

    goto :goto_28

    :pswitch_15
    iput v2, v0, Lvd/b;->m0:I

    goto :goto_29

    :goto_28
    iput v2, v0, Lvd/b;->m0:I

    :goto_29
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    const v3, 0x7f0900c3

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_16

    goto :goto_2a

    :pswitch_16
    iput v2, v0, Lvd/b;->n0:I

    goto :goto_2b

    :goto_2a
    iput v2, v0, Lvd/b;->n0:I

    :goto_2b
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    const v3, 0x7f0900c6

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_17

    goto :goto_2c

    :pswitch_17
    iput v2, v0, Lvd/b;->o0:I

    goto :goto_2d

    :goto_2c
    iput v2, v0, Lvd/b;->o0:I

    :goto_2d
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    const v3, 0x7f0900bb

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_18

    goto :goto_2e

    :pswitch_18
    iput v2, v0, Lvd/b;->p0:I

    goto :goto_2f

    :goto_2e
    iput v2, v0, Lvd/b;->p0:I

    :goto_2f
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    const v3, 0x7f0900bc

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_19

    goto :goto_30

    :pswitch_19
    iput v2, v0, Lvd/b;->q0:I

    goto :goto_31

    :goto_30
    iput v2, v0, Lvd/b;->q0:I

    :goto_31
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v2

    const v3, 0x7f0900d1

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_1a

    goto :goto_32

    :pswitch_1a
    iput v2, v0, Lvd/b;->r0:I

    goto :goto_33

    :goto_32
    iput v2, v0, Lvd/b;->r0:I

    :goto_33
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    const v2, 0x7f0900d5

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_1b

    goto :goto_34

    :pswitch_1b
    iput v1, v0, Lvd/b;->s0:I

    goto :goto_35

    :goto_34
    iput v1, v0, Lvd/b;->s0:I

    :goto_35
    return-void

    :goto_36
    const v6, 0x7f09014a

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v7

    invoke-virtual {v0, v6, v7}, Lw0/h;->e(II)I

    move-result v6

    const v7, 0x7f0704dd

    invoke-virtual {v0, v7}, Lw0/h;->d(I)I

    move-result v8

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const v2, 0x7f090017

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v6

    invoke-virtual {v0, v2, v6}, Lw0/h;->e(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const v2, 0x7f0902e9

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v6

    invoke-virtual {v0, v2, v6}, Lw0/h;->e(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v0, v11}, Lw0/h;->d(I)I

    move-result v2

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    add-int/2addr v4, v2

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    add-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    packed-switch v5, :pswitch_data_1c

    goto :goto_37

    :pswitch_1c
    iput v10, v0, Lvd/b;->D:I

    goto :goto_38

    :goto_37
    iput v10, v0, Lvd/b;->D:I

    :goto_38
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual {v0, v9, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_1d

    goto :goto_39

    :pswitch_1d
    iput v1, v0, Lvd/b;->E:I

    goto :goto_3a

    :goto_39
    iput v1, v0, Lvd/b;->E:I

    :goto_3a
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f0902aa

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v15, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f0902a8

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v14, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f0902ae

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_1e

    goto :goto_3b

    :pswitch_1e
    iput v1, v0, Lvd/b;->L:I

    goto :goto_3c

    :goto_3b
    iput v1, v0, Lvd/b;->L:I

    :goto_3c
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f0902b0

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_1f

    goto :goto_3d

    :pswitch_1f
    iput v1, v0, Lvd/b;->M:I

    goto :goto_3e

    :goto_3d
    iput v1, v0, Lvd/b;->M:I

    :goto_3e
    const v1, 0x7f0902ac

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_20

    goto :goto_3f

    :pswitch_20
    iput v1, v0, Lvd/b;->N:I

    goto :goto_40

    :goto_3f
    iput v1, v0, Lvd/b;->N:I

    :goto_40
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f09017e

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_21

    goto :goto_41

    :pswitch_21
    iput v1, v0, Lvd/b;->O:I

    goto :goto_42

    :goto_41
    iput v1, v0, Lvd/b;->O:I

    :goto_42
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f09017b

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_22

    goto :goto_43

    :pswitch_22
    iput v1, v0, Lvd/b;->P:I

    goto :goto_44

    :goto_43
    iput v1, v0, Lvd/b;->P:I

    :goto_44
    const v1, 0x7f09024d

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v13, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const v1, 0x7f09024e

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lw0/h;->e(II)I

    move-result v1

    invoke-virtual {v0, v7}, Lw0/h;->d(I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v12, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f09007f

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_23

    goto :goto_45

    :pswitch_23
    iput v1, v0, Lvd/b;->U:I

    goto :goto_46

    :goto_45
    iput v1, v0, Lvd/b;->U:I

    :goto_46
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f090080

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_24

    goto :goto_47

    :pswitch_24
    iput v1, v0, Lvd/b;->V:I

    goto :goto_48

    :goto_47
    iput v1, v0, Lvd/b;->V:I

    :goto_48
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f090102

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_25

    goto :goto_49

    :pswitch_25
    iput v1, v0, Lvd/b;->W:I

    goto :goto_4a

    :goto_49
    iput v1, v0, Lvd/b;->W:I

    :goto_4a
    const v1, 0x7f0702b4

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    packed-switch v5, :pswitch_data_26

    goto :goto_4b

    :pswitch_26
    iput v1, v0, Lvd/b;->a0:I

    goto :goto_4c

    :goto_4b
    iput v1, v0, Lvd/b;->a0:I

    :goto_4c
    const v1, 0x7f0702b5

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    packed-switch v5, :pswitch_data_27

    goto :goto_4d

    :pswitch_27
    iput v1, v0, Lvd/b;->b0:I

    goto :goto_4e

    :goto_4d
    iput v1, v0, Lvd/b;->b0:I

    :goto_4e
    const v1, 0x7f0702b6

    invoke-virtual {v0, v1}, Lw0/h;->d(I)I

    move-result v1

    packed-switch v5, :pswitch_data_28

    goto :goto_4f

    :pswitch_28
    iput v1, v0, Lvd/b;->c0:I

    goto :goto_50

    :goto_4f
    iput v1, v0, Lvd/b;->c0:I

    :goto_50
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f090103

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_29

    goto :goto_51

    :pswitch_29
    iput v1, v0, Lvd/b;->X:I

    goto :goto_52

    :goto_51
    iput v1, v0, Lvd/b;->X:I

    :goto_52
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f090130

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_2a

    goto :goto_53

    :pswitch_2a
    iput v1, v0, Lvd/b;->Y:I

    goto :goto_54

    :goto_53
    iput v1, v0, Lvd/b;->Y:I

    :goto_54
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f090131

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_2b

    goto :goto_55

    :pswitch_2b
    iput v1, v0, Lvd/b;->Z:I

    goto :goto_56

    :goto_55
    iput v1, v0, Lvd/b;->Z:I

    :goto_56
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f09010e

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f09008d

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->u0:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f09008e

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    iput v1, v0, Lvd/b;->v0:I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v1

    const v2, 0x7f0900fb

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    sget-object v1, Lcom/honeyspace/ui/common/util/ResourceUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/ResourceUtil;

    invoke-virtual {v1, v10}, Lcom/honeyspace/ui/common/util/ResourceUtil;->getNavbarSize(Z)I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    const v2, 0x7f090101

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v2, 0x7f090173

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_2c

    goto :goto_57

    :pswitch_2c
    iput v1, v0, Lvd/b;->i0:I

    goto :goto_58

    :goto_57
    iput v1, v0, Lvd/b;->i0:I

    :goto_58
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v2, 0x7f090176

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_2d

    goto :goto_59

    :pswitch_2d
    iput v1, v0, Lvd/b;->j0:I

    goto :goto_5a

    :goto_59
    iput v1, v0, Lvd/b;->j0:I

    :goto_5a
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v2, 0x7f090174

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_2e

    goto :goto_5b

    :pswitch_2e
    iput v1, v0, Lvd/b;->k0:I

    goto :goto_5c

    :goto_5b
    iput v1, v0, Lvd/b;->k0:I

    :goto_5c
    invoke-virtual/range {p0 .. p0}, Lvd/d;->U()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lvd/d;->y()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const v2, 0x7f090175

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    iget-object v1, v0, Lvd/d;->i:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    const v3, 0x7f0900c7

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_2f

    goto :goto_5d

    :pswitch_2f
    iput v2, v0, Lvd/b;->l0:I

    goto :goto_5e

    :goto_5d
    iput v2, v0, Lvd/b;->l0:I

    :goto_5e
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    const v3, 0x7f0900c1

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_30

    goto :goto_5f

    :pswitch_30
    iput v2, v0, Lvd/b;->m0:I

    goto :goto_60

    :goto_5f
    iput v2, v0, Lvd/b;->m0:I

    :goto_60
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    const v3, 0x7f0900c3

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_31

    goto :goto_61

    :pswitch_31
    iput v2, v0, Lvd/b;->n0:I

    goto :goto_62

    :goto_61
    iput v2, v0, Lvd/b;->n0:I

    :goto_62
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    const v3, 0x7f0900c6

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_32

    goto :goto_63

    :pswitch_32
    iput v2, v0, Lvd/b;->o0:I

    goto :goto_64

    :goto_63
    iput v2, v0, Lvd/b;->o0:I

    :goto_64
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    const v3, 0x7f0900bb

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_33

    goto :goto_65

    :pswitch_33
    iput v2, v0, Lvd/b;->p0:I

    goto :goto_66

    :goto_65
    iput v2, v0, Lvd/b;->p0:I

    :goto_66
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v2

    const v3, 0x7f0900bc

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_34

    goto :goto_67

    :pswitch_34
    iput v2, v0, Lvd/b;->q0:I

    goto :goto_68

    :goto_67
    iput v2, v0, Lvd/b;->q0:I

    :goto_68
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v2

    const v3, 0x7f0900d1

    invoke-virtual {v0, v3, v2}, Lw0/h;->e(II)I

    move-result v2

    packed-switch v5, :pswitch_data_35

    goto :goto_69

    :pswitch_35
    iput v2, v0, Lvd/b;->r0:I

    goto :goto_6a

    :goto_69
    iput v2, v0, Lvd/b;->r0:I

    :goto_6a
    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    const v2, 0x7f0900d5

    invoke-virtual {v0, v2, v1}, Lw0/h;->e(II)I

    move-result v1

    packed-switch v5, :pswitch_data_36

    goto :goto_6b

    :pswitch_36
    iput v1, v0, Lvd/b;->s0:I

    goto :goto_6c

    :goto_6b
    iput v1, v0, Lvd/b;->s0:I

    :goto_6c
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_2
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_3
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x0
        :pswitch_4
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x0
        :pswitch_5
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x0
        :pswitch_6
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0x0
        :pswitch_7
    .end packed-switch

    :pswitch_data_8
    .packed-switch 0x0
        :pswitch_8
    .end packed-switch

    :pswitch_data_9
    .packed-switch 0x0
        :pswitch_9
    .end packed-switch

    :pswitch_data_a
    .packed-switch 0x0
        :pswitch_a
    .end packed-switch

    :pswitch_data_b
    .packed-switch 0x0
        :pswitch_b
    .end packed-switch

    :pswitch_data_c
    .packed-switch 0x0
        :pswitch_c
    .end packed-switch

    :pswitch_data_d
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch

    :pswitch_data_e
    .packed-switch 0x0
        :pswitch_e
    .end packed-switch

    :pswitch_data_f
    .packed-switch 0x0
        :pswitch_f
    .end packed-switch

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_10
    .end packed-switch

    :pswitch_data_11
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_12
    .end packed-switch

    :pswitch_data_13
    .packed-switch 0x0
        :pswitch_13
    .end packed-switch

    :pswitch_data_14
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch

    :pswitch_data_15
    .packed-switch 0x0
        :pswitch_15
    .end packed-switch

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_16
    .end packed-switch

    :pswitch_data_17
    .packed-switch 0x0
        :pswitch_17
    .end packed-switch

    :pswitch_data_18
    .packed-switch 0x0
        :pswitch_18
    .end packed-switch

    :pswitch_data_19
    .packed-switch 0x0
        :pswitch_19
    .end packed-switch

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_1a
    .end packed-switch

    :pswitch_data_1b
    .packed-switch 0x0
        :pswitch_1b
    .end packed-switch

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_1c
    .end packed-switch

    :pswitch_data_1d
    .packed-switch 0x0
        :pswitch_1d
    .end packed-switch

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_1e
    .end packed-switch

    :pswitch_data_1f
    .packed-switch 0x0
        :pswitch_1f
    .end packed-switch

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_20
    .end packed-switch

    :pswitch_data_21
    .packed-switch 0x0
        :pswitch_21
    .end packed-switch

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_22
    .end packed-switch

    :pswitch_data_23
    .packed-switch 0x0
        :pswitch_23
    .end packed-switch

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_24
    .end packed-switch

    :pswitch_data_25
    .packed-switch 0x0
        :pswitch_25
    .end packed-switch

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_26
    .end packed-switch

    :pswitch_data_27
    .packed-switch 0x0
        :pswitch_27
    .end packed-switch

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_28
    .end packed-switch

    :pswitch_data_29
    .packed-switch 0x0
        :pswitch_29
    .end packed-switch

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_2a
    .end packed-switch

    :pswitch_data_2b
    .packed-switch 0x0
        :pswitch_2b
    .end packed-switch

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_2c
    .end packed-switch

    :pswitch_data_2d
    .packed-switch 0x0
        :pswitch_2d
    .end packed-switch

    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_2e
    .end packed-switch

    :pswitch_data_2f
    .packed-switch 0x0
        :pswitch_2f
    .end packed-switch

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_30
    .end packed-switch

    :pswitch_data_31
    .packed-switch 0x0
        :pswitch_31
    .end packed-switch

    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_32
    .end packed-switch

    :pswitch_data_33
    .packed-switch 0x0
        :pswitch_33
    .end packed-switch

    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_34
    .end packed-switch

    :pswitch_data_35
    .packed-switch 0x0
        :pswitch_35
    .end packed-switch

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_36
    .end packed-switch
.end method

.method public final Z(I)I
    .locals 5

    iget v0, p0, Lvd/b;->u:I

    const/4 v1, 0x0

    const/16 v2, 0xa

    const/4 v3, 0x6

    const v4, 0x7f090239

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v0

    invoke-virtual {p0, v4, v0}, Lw0/h;->e(II)I

    move-result p0

    if-gt p1, v3, :cond_0

    move v1, p0

    goto :goto_0

    :cond_0
    if-lt p1, v2, :cond_1

    goto :goto_0

    :cond_1
    sub-int/2addr p1, v3

    rsub-int/lit8 p1, p1, 0x4

    mul-int/2addr p1, p0

    div-int/lit8 v1, p1, 0x4

    :goto_0
    return v1

    :goto_1
    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v0

    invoke-virtual {p0, v4, v0}, Lw0/h;->e(II)I

    move-result p0

    if-gt p1, v3, :cond_2

    move v1, p0

    goto :goto_2

    :cond_2
    if-lt p1, v2, :cond_3

    goto :goto_2

    :cond_3
    sub-int/2addr p1, v3

    rsub-int/lit8 p1, p1, 0x4

    mul-int/2addr p1, p0

    div-int/lit8 v1, p1, 0x4

    :goto_2
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final a0()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->s0:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->s0:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b0()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->m0:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->m0:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c0()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->n0:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->n0:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final d0()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->a0:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->a0:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final e0()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->b0:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->b0:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final f0()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->d0:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->d0:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final g0()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->Y:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->Y:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final h0()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->Z:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->Z:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final i0(I)V
    .locals 2

    iget v0, p0, Lvd/b;->u:I

    const v1, 0x7f090101

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lw0/h;->e(II)I

    invoke-virtual {p0, p1}, Lvd/b;->Z(I)I

    return-void

    :goto_0
    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lw0/h;->e(II)I

    invoke-virtual {p0, p1}, Lvd/b;->Z(I)I

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final j0(I)V
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iput p1, p0, Lvd/b;->e0:I

    return-void

    :goto_0
    iput p1, p0, Lvd/b;->e0:I

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final k0(IZ)V
    .locals 5

    iget-object v0, p0, Lvd/b;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v1, p0, Lvd/b;->C:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget v2, p0, Lvd/b;->u:I

    const/16 v3, 0x8

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_8

    :pswitch_0
    invoke-virtual {p0}, Lvd/b;->z()I

    move-result v4

    if-eqz p2, :cond_1

    if-ge p1, v3, :cond_0

    packed-switch v2, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    iget p2, p0, Lvd/b;->q0:I

    goto :goto_2

    :goto_0
    iget p2, p0, Lvd/b;->q0:I

    goto :goto_2

    :cond_0
    packed-switch v2, :pswitch_data_2

    goto :goto_1

    :pswitch_2
    iget p2, p0, Lvd/b;->p0:I

    goto :goto_2

    :goto_1
    iget p2, p0, Lvd/b;->p0:I

    :goto_2
    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0}, Lvd/b;->x()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {p0}, Lvd/b;->w()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v3

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lvd/b;->z()I

    move-result v1

    add-int/2addr v1, p2

    mul-int/2addr v1, p1

    add-int/2addr v1, v0

    invoke-virtual {p0}, Lvd/b;->a0()I

    move-result v3

    if-le v1, v3, :cond_2

    invoke-virtual {p0}, Lvd/b;->a0()I

    move-result p2

    sub-int/2addr p2, v0

    invoke-virtual {p0}, Lvd/b;->z()I

    move-result v0

    mul-int/2addr v0, p1

    sub-int/2addr p2, v0

    div-int/2addr p2, p1

    goto :goto_5

    :cond_1
    packed-switch v2, :pswitch_data_3

    goto :goto_3

    :pswitch_3
    iget p1, p0, Lvd/b;->f0:I

    goto :goto_4

    :goto_3
    iget p1, p0, Lvd/b;->f0:I

    :goto_4
    mul-int/lit8 p2, p1, 0x2

    :cond_2
    :goto_5
    add-int/2addr v4, p2

    packed-switch v2, :pswitch_data_4

    goto :goto_6

    :pswitch_4
    iput v4, p0, Lvd/b;->h0:I

    goto :goto_7

    :goto_6
    iput v4, p0, Lvd/b;->h0:I

    :goto_7
    return-void

    :goto_8
    invoke-virtual {p0}, Lvd/b;->z()I

    move-result v4

    if-eqz p2, :cond_4

    if-ge p1, v3, :cond_3

    packed-switch v2, :pswitch_data_5

    goto :goto_9

    :pswitch_5
    iget p2, p0, Lvd/b;->q0:I

    goto :goto_b

    :goto_9
    iget p2, p0, Lvd/b;->q0:I

    goto :goto_b

    :cond_3
    packed-switch v2, :pswitch_data_6

    goto :goto_a

    :pswitch_6
    iget p2, p0, Lvd/b;->p0:I

    goto :goto_b

    :goto_a
    iget p2, p0, Lvd/b;->p0:I

    :goto_b
    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0}, Lvd/b;->x()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {p0}, Lvd/b;->w()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v3

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lvd/b;->z()I

    move-result v1

    add-int/2addr v1, p2

    mul-int/2addr v1, p1

    add-int/2addr v1, v0

    invoke-virtual {p0}, Lvd/b;->a0()I

    move-result v3

    if-le v1, v3, :cond_5

    invoke-virtual {p0}, Lvd/b;->a0()I

    move-result p2

    sub-int/2addr p2, v0

    invoke-virtual {p0}, Lvd/b;->z()I

    move-result v0

    mul-int/2addr v0, p1

    sub-int/2addr p2, v0

    div-int/2addr p2, p1

    goto :goto_e

    :cond_4
    packed-switch v2, :pswitch_data_7

    goto :goto_c

    :pswitch_7
    iget p1, p0, Lvd/b;->f0:I

    goto :goto_d

    :goto_c
    iget p1, p0, Lvd/b;->f0:I

    :goto_d
    mul-int/lit8 p2, p1, 0x2

    :cond_5
    :goto_e
    add-int/2addr v4, p2

    packed-switch v2, :pswitch_data_8

    goto :goto_f

    :pswitch_8
    iput v4, p0, Lvd/b;->h0:I

    goto :goto_10

    :goto_f
    iput v4, p0, Lvd/b;->h0:I

    :goto_10
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_2
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_3
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x0
        :pswitch_4
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x0
        :pswitch_5
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x0
        :pswitch_6
    .end packed-switch

    :pswitch_data_7
    .packed-switch 0x0
        :pswitch_7
    .end packed-switch

    :pswitch_data_8
    .packed-switch 0x0
        :pswitch_8
    .end packed-switch
.end method

.method public final l0(Z)V
    .locals 9

    iget-object v0, p0, Lvd/b;->C:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v1, p0, Lvd/b;->B:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v2, p0, Lvd/b;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget v3, p0, Lvd/b;->u:I

    const v4, 0x7f0900cb

    const v5, 0x7f0900c9

    const v6, 0x7f0900cd

    iget-object v7, p0, Lvd/d;->i:Lcom/honeyspace/common/ui/window/WindowBounds;

    const v8, 0x7f070ada

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    if-eqz p1, :cond_0

    invoke-virtual {v7}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p1

    invoke-virtual {p0, v6, p1}, Lw0/h;->e(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v7}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p1

    invoke-virtual {p0, v5, p1}, Lw0/h;->e(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lvd/b;->z()I

    move-result p1

    invoke-virtual {p0, v4, p1}, Lw0/h;->e(II)I

    move-result p0

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    add-int/2addr p1, p0

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    add-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const p1, 0x7f090088

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v3

    invoke-virtual {p0, p1, v3}, Lw0/h;->e(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const p1, 0x7f090091

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v3

    invoke-virtual {p0, p1, v3}, Lw0/h;->e(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0, v8}, Lw0/h;->d(I)I

    move-result p0

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    add-int/2addr p1, p0

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    add-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_0
    return-void

    :goto_1
    if-eqz p1, :cond_1

    invoke-virtual {v7}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p1

    invoke-virtual {p0, v6, p1}, Lw0/h;->e(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v7}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p1

    invoke-virtual {p0, v5, p1}, Lw0/h;->e(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lvd/b;->z()I

    move-result p1

    invoke-virtual {p0, v4, p1}, Lw0/h;->e(II)I

    move-result p0

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    add-int/2addr p1, p0

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    add-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    const p1, 0x7f090017

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v3

    invoke-virtual {p0, p1, v3}, Lw0/h;->e(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const p1, 0x7f0902e9

    invoke-virtual {p0}, Lvd/d;->U()I

    move-result v3

    invoke-virtual {p0, p1, v3}, Lw0/h;->e(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0, v8}, Lw0/h;->d(I)I

    move-result p0

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    add-int/2addr p1, p0

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    add-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final m0(Z)V
    .locals 4

    iget-object v0, p0, Lvd/b;->t0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget v1, p0, Lvd/b;->u:I

    const v2, 0x7f0900cf

    const/4 v3, -0x1

    packed-switch v1, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lvd/b;->z()I

    move-result p1

    invoke-virtual {p0, v2, p1}, Lw0/h;->e(II)I

    move-result p1

    packed-switch v1, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    iget p0, p0, Lvd/b;->r0:I

    goto :goto_1

    :goto_0
    iget p0, p0, Lvd/b;->r0:I

    :goto_1
    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result v3

    :cond_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void

    :goto_2
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lvd/b;->z()I

    move-result p1

    invoke-virtual {p0, v2, p1}, Lw0/h;->e(II)I

    move-result p1

    packed-switch v1, :pswitch_data_2

    goto :goto_3

    :pswitch_2
    iget p0, p0, Lvd/b;->r0:I

    goto :goto_4

    :goto_3
    iget p0, p0, Lvd/b;->r0:I

    :goto_4
    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result v3

    :cond_1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_2
    .end packed-switch
.end method

.method public final n()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->z:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final n0(Z)V
    .locals 4

    iget v0, p0, Lvd/b;->u:I

    iget-object v1, p0, Lvd/d;->j:Lkotlinx/coroutines/flow/MutableStateFlow;

    const v2, 0x7f0900cf

    const/4 v3, -0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lvd/b;->z()I

    move-result p1

    invoke-virtual {p0, v2, p1}, Lw0/h;->e(II)I

    move-result v3

    :cond_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v1, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lvd/b;->z()I

    move-result p1

    invoke-virtual {p0, v2, p1}, Lw0/h;->e(II)I

    move-result v3

    :cond_1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v1, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final p()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->B:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final s()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final t()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->y:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final u()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->C:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final v()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lvd/b;->t0:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final w()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->U:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->U:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final x()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->V:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->V:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final z()I
    .locals 1

    iget v0, p0, Lvd/b;->u:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p0, p0, Lvd/b;->e0:I

    return p0

    :goto_0
    iget p0, p0, Lvd/b;->e0:I

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
