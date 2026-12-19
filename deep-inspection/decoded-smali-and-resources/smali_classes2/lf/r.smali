.class public abstract Llf/r;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final A:Lmm/j;

.field public final B:Lmm/j;

.field public final C:Lmm/j;

.field public final D:Lmm/j;

.field public final E:Lmm/j;

.field public final F:Lmm/j;

.field public final G:Lmm/j;

.field public final H:Lmm/j;

.field public final I:Lmm/j;

.field public final J:Lmm/j;

.field public final K:Lmm/j;

.field public final L:Lmm/j;

.field public final M:Lmm/j;

.field public final N:Lmm/j;

.field public final O:Lmm/j;

.field public final P:Lmm/j;

.field public final Q:Lmm/j;

.field public final R:Lmm/j;

.field public final S:Lmm/j;

.field public final T:Lmm/j;

.field public final U:Lmm/j;

.field public final V:Lmm/j;

.field public final W:Lmm/j;

.field public final X:Lmm/j;

.field public final Y:Lmm/j;

.field public final Z:Lmm/j;

.field public final a:Landroid/content/Context;

.field public final a0:Lmm/j;

.field public final b:I

.field public final b0:Lmm/j;

.field public final c:I

.field public final c0:Lmm/j;

.field public final d:Lmm/j;

.field public final d0:Lmm/j;

.field public final e:Lmm/j;

.field public final e0:Lmm/j;

.field public final f:Lmm/j;

.field public final f0:Lmm/j;

.field public final g:Lmm/j;

.field public final g0:Lmm/j;

.field public final h:Lmm/j;

.field public final h0:Lmm/j;

.field public final i:Lmm/j;

.field public final i0:Lmm/j;

.field public final j:Lmm/j;

.field public final j0:Lmm/j;

.field public final k:Lmm/j;

.field public final k0:Lmm/j;

.field public final l:F

.field public final l0:Lmm/j;

.field public final m:F

.field public final m0:Lmm/j;

.field public final n:Lmm/j;

.field public final n0:Lmm/j;

.field public final o:Lmm/j;

.field public final o0:Lmm/j;

.field public final p:Lmm/j;

.field public final p0:Lmm/j;

.field public final q:Lmm/j;

.field public final q0:Lmm/j;

.field public final r:Lmm/j;

.field public final s:Lmm/j;

.field public final t:Lmm/j;

.field public final u:Lmm/j;

.field public final v:Lmm/j;

.field public final w:Lmm/j;

.field public final x:Lmm/j;

.field public final y:Lmm/j;

.field public final z:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 13

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llf/r;->a:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->x:I

    iput p1, p0, Llf/r;->b:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, p0, Llf/r;->c:I

    new-instance p1, Li1/a;

    const/16 v0, 0x1a

    invoke-direct {p1, v0, p0, p2}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/r;->d:Lmm/j;

    const/16 p1, 0x17

    invoke-static {p0, p1}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object v1

    iput-object v1, p0, Llf/r;->e:Lmm/j;

    const/16 v1, 0xc

    invoke-static {p0, v1}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v2

    iput-object v2, p0, Llf/r;->f:Lmm/j;

    new-instance v2, Lha/c0;

    const/16 v3, 0x9

    invoke-direct {v2, p2, v3}, Lha/c0;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;I)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v2

    iput-object v2, p0, Llf/r;->g:Lmm/j;

    new-instance v2, Lha/c0;

    const/16 v4, 0xb

    invoke-direct {v2, p2, v4}, Lha/c0;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;I)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v2

    iput-object v2, p0, Llf/r;->h:Lmm/j;

    invoke-static {p0, v3}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v2

    iput-object v2, p0, Llf/r;->i:Lmm/j;

    const/16 v2, 0x8

    invoke-static {p0, v2}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v2

    iput-object v2, p0, Llf/r;->j:Lmm/j;

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    new-instance v2, Llf/m;

    const/4 v5, 0x7

    invoke-direct {v2, p0, v5}, Llf/m;-><init>(Llf/r;I)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v2

    iput-object v2, p0, Llf/r;->k:Lmm/j;

    const v2, 0x7f070517

    invoke-virtual {p0, v2}, Llf/r;->N(I)Landroid/util/TypedValue;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/TypedValue;->getFloat()F

    move-result v2

    iput v2, p0, Llf/r;->l:F

    const v2, 0x7f0706ab

    invoke-virtual {p0, v2}, Llf/r;->N(I)Landroid/util/TypedValue;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/TypedValue;->getFloat()F

    move-result v2

    iput v2, p0, Llf/r;->m:F

    const/16 v2, 0x18

    invoke-static {p0, v2}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object v5

    iput-object v5, p0, Llf/r;->n:Lmm/j;

    const/16 v5, 0x1b

    invoke-static {p0, v5}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v5

    iput-object v5, p0, Llf/r;->o:Lmm/j;

    const/16 v5, 0x1c

    invoke-static {p0, v5}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v5

    iput-object v5, p0, Llf/r;->p:Lmm/j;

    const/16 v5, 0xf

    invoke-static {p0, v5}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object v6

    iput-object v6, p0, Llf/r;->q:Lmm/j;

    const/16 v6, 0x10

    invoke-static {p0, v6}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object v7

    iput-object v7, p0, Llf/r;->r:Lmm/j;

    const/16 v7, 0x14

    invoke-static {p0, v7}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object v8

    iput-object v8, p0, Llf/r;->s:Lmm/j;

    const/16 v8, 0x15

    invoke-static {p0, v8}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object v9

    iput-object v9, p0, Llf/r;->t:Lmm/j;

    invoke-static {p0, p1}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/r;->u:Lmm/j;

    invoke-static {p0, v2}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/r;->v:Lmm/j;

    invoke-static {p0, v4}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/r;->w:Lmm/j;

    invoke-static {p0, v1}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/r;->x:Lmm/j;

    const/16 p1, 0x1d

    invoke-static {p0, p1}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/r;->y:Lmm/j;

    const/16 p1, 0x11

    invoke-static {p0, p1}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object v1

    iput-object v1, p0, Llf/r;->z:Lmm/j;

    const/4 v1, 0x2

    invoke-static {p0, v1}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v1

    iput-object v1, p0, Llf/r;->A:Lmm/j;

    const/4 v1, 0x0

    invoke-static {p0, v1}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v2

    iput-object v2, p0, Llf/r;->B:Lmm/j;

    const/4 v2, 0x3

    invoke-static {p0, v2}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v2

    iput-object v2, p0, Llf/r;->C:Lmm/j;

    const/4 v2, 0x1

    invoke-static {p0, v2}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v4

    iput-object v4, p0, Llf/r;->D:Lmm/j;

    const/4 v4, 0x4

    invoke-static {p0, v4}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v4

    iput-object v4, p0, Llf/r;->E:Lmm/j;

    const/4 v4, 0x5

    invoke-static {p0, v4}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v4

    iput-object v4, p0, Llf/r;->F:Lmm/j;

    const/4 v4, 0x6

    invoke-static {p0, v4}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v4

    iput-object v4, p0, Llf/r;->G:Lmm/j;

    const/16 v4, 0xa

    invoke-static {p0, v4}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object v9

    iput-object v9, p0, Llf/r;->H:Lmm/j;

    invoke-static {p0, v0}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Llf/r;->I:Lmm/j;

    const/16 v0, 0x19

    invoke-static {p0, v0}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Llf/r;->J:Lmm/j;

    const/16 v0, 0xe

    invoke-static {p0, v0}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object v9

    iput-object v9, p0, Llf/r;->K:Lmm/j;

    const/16 v9, 0xd

    invoke-static {p0, v9}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object v10

    iput-object v10, p0, Llf/r;->L:Lmm/j;

    const/16 v10, 0x12

    invoke-static {p0, v10}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v11

    iput-object v11, p0, Llf/r;->M:Lmm/j;

    const/16 v11, 0x13

    invoke-static {p0, v11}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v12

    iput-object v12, p0, Llf/r;->N:Lmm/j;

    invoke-static {p0, p1}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/r;->O:Lmm/j;

    invoke-static {p0, v5}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/r;->P:Lmm/j;

    invoke-static {p0, v6}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/r;->Q:Lmm/j;

    const/16 p1, 0x16

    invoke-static {p0, p1}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v5

    iput-object v5, p0, Llf/r;->R:Lmm/j;

    invoke-static {p0, v7}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v5

    iput-object v5, p0, Llf/r;->S:Lmm/j;

    invoke-static {p0, v8}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v5

    iput-object v5, p0, Llf/r;->T:Lmm/j;

    invoke-static {p0, v9}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v5

    iput-object v5, p0, Llf/r;->U:Lmm/j;

    invoke-static {p0, v0}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Llf/r;->V:Lmm/j;

    new-instance v0, Lha/c0;

    invoke-direct {v0, p2, v4}, Lha/c0;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->W:Lmm/j;

    new-instance p2, Llf/p;

    invoke-direct {p2, p0}, Llf/p;-><init>(Llf/r;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->X:Lmm/j;

    new-instance p2, Llf/n;

    invoke-direct {p2, p0}, Llf/n;-><init>(Llf/r;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->Y:Lmm/j;

    sget-object p2, Llf/o;->e:Llf/o;

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->Z:Lmm/j;

    invoke-static {p0, v2}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->a0:Lmm/j;

    invoke-static {p0, v1}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->b0:Lmm/j;

    sget-object p2, Lf9/y1;->F:Lf9/y1;

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->c0:Lmm/j;

    invoke-static {p0, v11}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->d0:Lmm/j;

    invoke-static {p0, v10}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->e0:Lmm/j;

    sget-object p2, Lf9/y1;->G:Lf9/y1;

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->f0:Lmm/j;

    invoke-static {p0, v3}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->g0:Lmm/j;

    const/16 p2, 0x8

    invoke-static {p0, p2}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->h0:Lmm/j;

    const/4 p2, 0x7

    invoke-static {p0, p2}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->i0:Lmm/j;

    const/4 p2, 0x6

    invoke-static {p0, p2}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->j0:Lmm/j;

    const/4 p2, 0x2

    invoke-static {p0, p2}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->k0:Lmm/j;

    const/4 p2, 0x4

    invoke-static {p0, p2}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->l0:Lmm/j;

    const/4 p2, 0x5

    invoke-static {p0, p2}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->m0:Lmm/j;

    const/4 p2, 0x3

    invoke-static {p0, p2}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/r;->n0:Lmm/j;

    invoke-static {p0, p1}, Li4/e;->x(Llf/r;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/r;->o0:Lmm/j;

    invoke-static {p0, v4}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/r;->p0:Lmm/j;

    const/16 p1, 0xb

    invoke-static {p0, p1}, Li4/e;->p(Llf/r;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/r;->q0:Lmm/j;

    return-void
.end method


# virtual methods
.method public A()I
    .locals 0

    iget-object p0, p0, Llf/r;->l0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public B()I
    .locals 0

    iget-object p0, p0, Llf/r;->m0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public abstract C()I
.end method

.method public D()I
    .locals 0

    iget-object p0, p0, Llf/r;->j0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public E()I
    .locals 0

    iget-object p0, p0, Llf/r;->i0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public F()I
    .locals 0

    iget-object p0, p0, Llf/r;->H:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public G()I
    .locals 0

    iget-object p0, p0, Llf/r;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public H()I
    .locals 0

    iget-object p0, p0, Llf/r;->w:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public I()I
    .locals 0

    iget-object p0, p0, Llf/r;->x:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public J()I
    .locals 0

    iget-object p0, p0, Llf/r;->r:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public K()I
    .locals 0

    iget-object p0, p0, Llf/r;->f0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public L()I
    .locals 0

    iget-object p0, p0, Llf/r;->z:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public M()I
    .locals 0

    iget-object p0, p0, Llf/r;->t:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final N(I)Landroid/util/TypedValue;
    .locals 2

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iget-object p0, p0, Llf/r;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    return-object v0
.end method

.method public final O(I)I
    .locals 0

    iget-object p0, p0, Llf/r;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public final P(II)I
    .locals 1

    iget-object p0, p0, Llf/r;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public Q()I
    .locals 0

    iget p0, p0, Llf/r;->b:I

    return p0
.end method

.method public R()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Llf/r;->o0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Point;

    return-object p0
.end method

.method public S()I
    .locals 0

    iget-object p0, p0, Llf/r;->d:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public T()I
    .locals 0

    iget-object p0, p0, Llf/r;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public a()I
    .locals 0

    iget-object p0, p0, Llf/r;->B:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public b()I
    .locals 0

    iget-object p0, p0, Llf/r;->A:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public c()I
    .locals 0

    iget-object p0, p0, Llf/r;->C:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public d()I
    .locals 0

    iget-object p0, p0, Llf/r;->E:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public e()I
    .locals 0

    iget-object p0, p0, Llf/r;->F:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public f()I
    .locals 0

    iget-object p0, p0, Llf/r;->j:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public abstract g()I
.end method

.method public final h()I
    .locals 0

    iget-object p0, p0, Llf/r;->i:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public abstract i()I
.end method

.method public j()I
    .locals 0

    iget p0, p0, Llf/r;->c:I

    return p0
.end method

.method public k()F
    .locals 0

    iget p0, p0, Llf/r;->m:F

    return p0
.end method

.method public l()I
    .locals 0

    iget-object p0, p0, Llf/r;->p0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public m()I
    .locals 0

    iget-object p0, p0, Llf/r;->q0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public n()I
    .locals 0

    iget-object p0, p0, Llf/r;->g:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public o()I
    .locals 0

    iget-object p0, p0, Llf/r;->W:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public p()I
    .locals 0

    iget-object p0, p0, Llf/r;->M:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public q()I
    .locals 0

    iget-object p0, p0, Llf/r;->u:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public r()I
    .locals 0

    iget-object p0, p0, Llf/r;->v:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final s()I
    .locals 0

    iget-object p0, p0, Llf/r;->J:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public t()F
    .locals 0

    iget p0, p0, Llf/r;->l:F

    return p0
.end method

.method public final u()I
    .locals 0

    iget-object p0, p0, Llf/r;->I:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final v(I)I
    .locals 0

    int-to-float p1, p1

    invoke-virtual {p0}, Llf/r;->t()F

    move-result p0

    div-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public w()I
    .locals 0

    iget-object p0, p0, Llf/r;->p:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public x()I
    .locals 0

    iget-object p0, p0, Llf/r;->c0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public y()I
    .locals 0

    iget-object p0, p0, Llf/r;->y:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public z()I
    .locals 0

    iget-object p0, p0, Llf/r;->n0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method
