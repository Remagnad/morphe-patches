.class public Lg0/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public A:I

.field public B:F

.field public final C:[I

.field public D:F

.field public E:Z

.field public F:I

.field public G:I

.field public final H:Lg0/d;

.field public final I:Lg0/d;

.field public final J:Lg0/d;

.field public final K:Lg0/d;

.field public final L:Lg0/d;

.field public final M:Lg0/d;

.field public final N:Lg0/d;

.field public final O:Lg0/d;

.field public final P:[Lg0/d;

.field public final Q:Ljava/util/ArrayList;

.field public final R:[Z

.field public S:Lg0/e;

.field public T:I

.field public U:I

.field public V:F

.field public W:I

.field public X:I

.field public Y:I

.field public Z:I

.field public a:Z

.field public a0:I

.field public b:Lh0/c;

.field public b0:I

.field public c:Lh0/c;

.field public c0:F

.field public d:Lh0/j;

.field public d0:F

.field public e:Lh0/l;

.field public e0:Ljava/lang/Object;

.field public final f:[Z

.field public f0:I

.field public g:Z

.field public g0:Ljava/lang/String;

.field public h:I

.field public h0:I

.field public i:I

.field public i0:I

.field public j:Ljava/lang/String;

.field public final j0:[F

.field public k:Z

.field public final k0:[Lg0/e;

.field public l:Z

.field public final l0:[Lg0/e;

.field public m:Z

.field public m0:I

.field public n:Z

.field public n0:I

.field public o:I

.field public final o0:[I

.field public p:I

.field public q:I

.field public r:I

.field public s:I

.field public final t:[I

.field public u:I

.field public v:I

.field public w:F

.field public x:I

.field public y:I

.field public z:F


# direct methods
.method public constructor <init>()V
    .locals 17

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Lg0/e;->a:Z

    const/4 v2, 0x0

    iput-object v2, v0, Lg0/e;->d:Lh0/j;

    iput-object v2, v0, Lg0/e;->e:Lh0/l;

    const/4 v3, 0x2

    new-array v4, v3, [Z

    fill-array-data v4, :array_0

    iput-object v4, v0, Lg0/e;->f:[Z

    const/4 v4, 0x1

    iput-boolean v4, v0, Lg0/e;->g:Z

    const/4 v5, -0x1

    iput v5, v0, Lg0/e;->h:I

    iput v5, v0, Lg0/e;->i:I

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    iput-boolean v1, v0, Lg0/e;->k:Z

    iput-boolean v1, v0, Lg0/e;->l:Z

    iput-boolean v1, v0, Lg0/e;->m:Z

    iput-boolean v1, v0, Lg0/e;->n:Z

    iput v5, v0, Lg0/e;->o:I

    iput v5, v0, Lg0/e;->p:I

    iput v1, v0, Lg0/e;->q:I

    iput v1, v0, Lg0/e;->r:I

    iput v1, v0, Lg0/e;->s:I

    new-array v6, v3, [I

    iput-object v6, v0, Lg0/e;->t:[I

    iput v1, v0, Lg0/e;->u:I

    iput v1, v0, Lg0/e;->v:I

    const/high16 v6, 0x3f800000    # 1.0f

    iput v6, v0, Lg0/e;->w:F

    iput v1, v0, Lg0/e;->x:I

    iput v1, v0, Lg0/e;->y:I

    iput v6, v0, Lg0/e;->z:F

    iput v5, v0, Lg0/e;->A:I

    iput v6, v0, Lg0/e;->B:F

    new-array v6, v3, [I

    fill-array-data v6, :array_1

    iput-object v6, v0, Lg0/e;->C:[I

    const/4 v6, 0x0

    iput v6, v0, Lg0/e;->D:F

    iput-boolean v1, v0, Lg0/e;->E:Z

    iput v1, v0, Lg0/e;->F:I

    iput v1, v0, Lg0/e;->G:I

    new-instance v7, Lg0/d;

    sget-object v8, Lg0/c;->e:Lg0/c;

    invoke-direct {v7, v0, v8}, Lg0/d;-><init>(Lg0/e;Lg0/c;)V

    iput-object v7, v0, Lg0/e;->H:Lg0/d;

    new-instance v8, Lg0/d;

    sget-object v9, Lg0/c;->h:Lg0/c;

    invoke-direct {v8, v0, v9}, Lg0/d;-><init>(Lg0/e;Lg0/c;)V

    iput-object v8, v0, Lg0/e;->I:Lg0/d;

    new-instance v9, Lg0/d;

    sget-object v10, Lg0/c;->i:Lg0/c;

    invoke-direct {v9, v0, v10}, Lg0/d;-><init>(Lg0/e;Lg0/c;)V

    iput-object v9, v0, Lg0/e;->J:Lg0/d;

    new-instance v10, Lg0/d;

    sget-object v11, Lg0/c;->j:Lg0/c;

    invoke-direct {v10, v0, v11}, Lg0/d;-><init>(Lg0/e;Lg0/c;)V

    iput-object v10, v0, Lg0/e;->K:Lg0/d;

    new-instance v11, Lg0/d;

    sget-object v12, Lg0/c;->k:Lg0/c;

    invoke-direct {v11, v0, v12}, Lg0/d;-><init>(Lg0/e;Lg0/c;)V

    iput-object v11, v0, Lg0/e;->L:Lg0/d;

    new-instance v12, Lg0/d;

    sget-object v13, Lg0/c;->m:Lg0/c;

    invoke-direct {v12, v0, v13}, Lg0/d;-><init>(Lg0/e;Lg0/c;)V

    iput-object v12, v0, Lg0/e;->M:Lg0/d;

    new-instance v13, Lg0/d;

    sget-object v14, Lg0/c;->n:Lg0/c;

    invoke-direct {v13, v0, v14}, Lg0/d;-><init>(Lg0/e;Lg0/c;)V

    iput-object v13, v0, Lg0/e;->N:Lg0/d;

    new-instance v14, Lg0/d;

    sget-object v15, Lg0/c;->l:Lg0/c;

    invoke-direct {v14, v0, v15}, Lg0/d;-><init>(Lg0/e;Lg0/c;)V

    iput-object v14, v0, Lg0/e;->O:Lg0/d;

    const/4 v15, 0x6

    new-array v15, v15, [Lg0/d;

    aput-object v7, v15, v1

    aput-object v9, v15, v4

    aput-object v8, v15, v3

    const/16 v16, 0x3

    aput-object v10, v15, v16

    const/16 v16, 0x4

    aput-object v11, v15, v16

    const/16 v16, 0x5

    aput-object v14, v15, v16

    iput-object v15, v0, Lg0/e;->P:[Lg0/d;

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    iput-object v15, v0, Lg0/e;->Q:Ljava/util/ArrayList;

    new-array v4, v3, [Z

    iput-object v4, v0, Lg0/e;->R:[Z

    new-array v4, v3, [I

    fill-array-data v4, :array_2

    iput-object v4, v0, Lg0/e;->o0:[I

    iput-object v2, v0, Lg0/e;->S:Lg0/e;

    iput v1, v0, Lg0/e;->T:I

    iput v1, v0, Lg0/e;->U:I

    iput v6, v0, Lg0/e;->V:F

    iput v5, v0, Lg0/e;->W:I

    iput v1, v0, Lg0/e;->X:I

    iput v1, v0, Lg0/e;->Y:I

    iput v1, v0, Lg0/e;->Z:I

    const/high16 v4, 0x3f000000    # 0.5f

    iput v4, v0, Lg0/e;->c0:F

    iput v4, v0, Lg0/e;->d0:F

    iput v1, v0, Lg0/e;->f0:I

    iput-object v2, v0, Lg0/e;->g0:Ljava/lang/String;

    iput v1, v0, Lg0/e;->h0:I

    iput v1, v0, Lg0/e;->i0:I

    new-array v4, v3, [F

    fill-array-data v4, :array_3

    iput-object v4, v0, Lg0/e;->j0:[F

    new-array v4, v3, [Lg0/e;

    aput-object v2, v4, v1

    const/4 v6, 0x1

    aput-object v2, v4, v6

    iput-object v4, v0, Lg0/e;->k0:[Lg0/e;

    new-array v3, v3, [Lg0/e;

    aput-object v2, v3, v1

    aput-object v2, v3, v6

    iput-object v3, v0, Lg0/e;->l0:[Lg0/e;

    iput v5, v0, Lg0/e;->m0:I

    iput v5, v0, Lg0/e;->n0:I

    invoke-virtual {v15, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v15, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v15, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v15, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v15, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v15, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v15, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v15, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :array_0
    .array-data 1
        0x1t
        0x1t
    .end array-data

    nop

    :array_1
    .array-data 4
        0x7fffffff
        0x7fffffff
    .end array-data

    :array_2
    .array-data 4
        0x1
        0x1
    .end array-data

    :array_3
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
    .end array-data
.end method

.method public static D(IILjava/lang/String;Ljava/lang/StringBuilder;)V
    .locals 1

    if-ne p0, p1, :cond_0

    return-void

    :cond_0
    const-string p1, " :   "

    const-string v0, ",\n"

    invoke-static {p3, p2, p1, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->x(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public static E(Ljava/lang/StringBuilder;Ljava/lang/String;FF)V
    .locals 0

    cmpl-float p3, p2, p3

    if-nez p3, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " :   "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ",\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static m(Ljava/lang/StringBuilder;Ljava/lang/String;IIIIIF)V
    .locals 1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " :  {\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "      size"

    const/4 v0, 0x0

    invoke-static {p2, v0, p1, p0}, Lg0/e;->D(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string p1, "      min"

    invoke-static {p3, v0, p1, p0}, Lg0/e;->D(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string p1, "      max"

    const p2, 0x7fffffff

    invoke-static {p4, p2, p1, p0}, Lg0/e;->D(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string p1, "      matchMin"

    invoke-static {p5, v0, p1, p0}, Lg0/e;->D(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string p1, "      matchDef"

    invoke-static {p6, v0, p1, p0}, Lg0/e;->D(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string p1, "      matchPercent"

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p0, p1, p7, p2}, Lg0/e;->E(Ljava/lang/StringBuilder;Ljava/lang/String;FF)V

    const-string p1, "    },\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static n(Ljava/lang/StringBuilder;Ljava/lang/String;Lg0/d;)V
    .locals 2

    iget-object v0, p2, Lg0/d;->f:Lg0/d;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "    "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " : [ \'"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p2, Lg0/d;->f:Lg0/d;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p2, Lg0/d;->h:I

    const/high16 v0, -0x80000000

    if-ne p1, v0, :cond_1

    iget p1, p2, Lg0/d;->g:I

    if-eqz p1, :cond_2

    :cond_1
    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p2, Lg0/d;->g:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget v1, p2, Lg0/d;->h:I

    if-eq v1, v0, :cond_2

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p2, Lg0/d;->h:I

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const-string p1, " ] ,\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public A()V
    .locals 5

    iget-object v0, p0, Lg0/e;->H:Lg0/d;

    invoke-virtual {v0}, Lg0/d;->g()V

    iget-object v0, p0, Lg0/e;->I:Lg0/d;

    invoke-virtual {v0}, Lg0/d;->g()V

    iget-object v0, p0, Lg0/e;->J:Lg0/d;

    invoke-virtual {v0}, Lg0/d;->g()V

    iget-object v0, p0, Lg0/e;->K:Lg0/d;

    invoke-virtual {v0}, Lg0/d;->g()V

    iget-object v0, p0, Lg0/e;->L:Lg0/d;

    invoke-virtual {v0}, Lg0/d;->g()V

    iget-object v0, p0, Lg0/e;->M:Lg0/d;

    invoke-virtual {v0}, Lg0/d;->g()V

    iget-object v0, p0, Lg0/e;->N:Lg0/d;

    invoke-virtual {v0}, Lg0/d;->g()V

    iget-object v0, p0, Lg0/e;->O:Lg0/d;

    invoke-virtual {v0}, Lg0/d;->g()V

    const/4 v0, 0x0

    iput-object v0, p0, Lg0/e;->S:Lg0/e;

    const/4 v1, 0x0

    iput v1, p0, Lg0/e;->D:F

    const/4 v2, 0x0

    iput v2, p0, Lg0/e;->T:I

    iput v2, p0, Lg0/e;->U:I

    iput v1, p0, Lg0/e;->V:F

    const/4 v1, -0x1

    iput v1, p0, Lg0/e;->W:I

    iput v2, p0, Lg0/e;->X:I

    iput v2, p0, Lg0/e;->Y:I

    iput v2, p0, Lg0/e;->Z:I

    iput v2, p0, Lg0/e;->a0:I

    iput v2, p0, Lg0/e;->b0:I

    const/high16 v3, 0x3f000000    # 0.5f

    iput v3, p0, Lg0/e;->c0:F

    iput v3, p0, Lg0/e;->d0:F

    iget-object v3, p0, Lg0/e;->o0:[I

    const/4 v4, 0x1

    aput v4, v3, v2

    aput v4, v3, v4

    iput-object v0, p0, Lg0/e;->e0:Ljava/lang/Object;

    iput v2, p0, Lg0/e;->f0:I

    iput v2, p0, Lg0/e;->h0:I

    iput v2, p0, Lg0/e;->i0:I

    iget-object v0, p0, Lg0/e;->j0:[F

    const/high16 v3, -0x40800000    # -1.0f

    aput v3, v0, v2

    aput v3, v0, v4

    iput v1, p0, Lg0/e;->o:I

    iput v1, p0, Lg0/e;->p:I

    iget-object v0, p0, Lg0/e;->C:[I

    const v3, 0x7fffffff

    aput v3, v0, v2

    aput v3, v0, v4

    iput v2, p0, Lg0/e;->r:I

    iput v2, p0, Lg0/e;->s:I

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lg0/e;->w:F

    iput v0, p0, Lg0/e;->z:F

    iput v3, p0, Lg0/e;->v:I

    iput v3, p0, Lg0/e;->y:I

    iput v2, p0, Lg0/e;->u:I

    iput v2, p0, Lg0/e;->x:I

    iput v1, p0, Lg0/e;->A:I

    iput v0, p0, Lg0/e;->B:F

    iget-object v0, p0, Lg0/e;->f:[Z

    aput-boolean v4, v0, v2

    aput-boolean v4, v0, v4

    iget-object v0, p0, Lg0/e;->R:[Z

    aput-boolean v2, v0, v2

    aput-boolean v2, v0, v4

    iput-boolean v4, p0, Lg0/e;->g:Z

    iget-object v0, p0, Lg0/e;->t:[I

    aput v2, v0, v2

    aput v2, v0, v4

    iput v1, p0, Lg0/e;->h:I

    iput v1, p0, Lg0/e;->i:I

    return-void
.end method

.method public final B()V
    .locals 4

    const/4 v0, 0x0

    iput-boolean v0, p0, Lg0/e;->k:Z

    iput-boolean v0, p0, Lg0/e;->l:Z

    iput-boolean v0, p0, Lg0/e;->m:Z

    iput-boolean v0, p0, Lg0/e;->n:Z

    iget-object p0, p0, Lg0/e;->Q:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_0

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lg0/d;

    iput-boolean v0, v3, Lg0/d;->c:Z

    iput v0, v3, Lg0/d;->b:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public C(Lw8/h0;)V
    .locals 0

    iget-object p1, p0, Lg0/e;->H:Lg0/d;

    invoke-virtual {p1}, Lg0/d;->h()V

    iget-object p1, p0, Lg0/e;->I:Lg0/d;

    invoke-virtual {p1}, Lg0/d;->h()V

    iget-object p1, p0, Lg0/e;->J:Lg0/d;

    invoke-virtual {p1}, Lg0/d;->h()V

    iget-object p1, p0, Lg0/e;->K:Lg0/d;

    invoke-virtual {p1}, Lg0/d;->h()V

    iget-object p1, p0, Lg0/e;->L:Lg0/d;

    invoke-virtual {p1}, Lg0/d;->h()V

    iget-object p1, p0, Lg0/e;->O:Lg0/d;

    invoke-virtual {p1}, Lg0/d;->h()V

    iget-object p1, p0, Lg0/e;->M:Lg0/d;

    invoke-virtual {p1}, Lg0/d;->h()V

    iget-object p0, p0, Lg0/e;->N:Lg0/d;

    invoke-virtual {p0}, Lg0/d;->h()V

    return-void
.end method

.method public final F(II)V
    .locals 1

    iget-boolean v0, p0, Lg0/e;->k:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lg0/e;->H:Lg0/d;

    invoke-virtual {v0, p1}, Lg0/d;->i(I)V

    iget-object v0, p0, Lg0/e;->J:Lg0/d;

    invoke-virtual {v0, p2}, Lg0/d;->i(I)V

    iput p1, p0, Lg0/e;->X:I

    sub-int/2addr p2, p1

    iput p2, p0, Lg0/e;->T:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lg0/e;->k:Z

    return-void
.end method

.method public final G(II)V
    .locals 1

    iget-boolean v0, p0, Lg0/e;->l:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lg0/e;->I:Lg0/d;

    invoke-virtual {v0, p1}, Lg0/d;->i(I)V

    iget-object v0, p0, Lg0/e;->K:Lg0/d;

    invoke-virtual {v0, p2}, Lg0/d;->i(I)V

    iput p1, p0, Lg0/e;->Y:I

    sub-int/2addr p2, p1

    iput p2, p0, Lg0/e;->U:I

    iget-boolean p2, p0, Lg0/e;->E:Z

    if-eqz p2, :cond_1

    iget p2, p0, Lg0/e;->Z:I

    add-int/2addr p1, p2

    iget-object p2, p0, Lg0/e;->L:Lg0/d;

    invoke-virtual {p2, p1}, Lg0/d;->i(I)V

    :cond_1
    const/4 p1, 0x1

    iput-boolean p1, p0, Lg0/e;->l:Z

    return-void
.end method

.method public final H(I)V
    .locals 1

    iput p1, p0, Lg0/e;->U:I

    iget v0, p0, Lg0/e;->b0:I

    if-ge p1, v0, :cond_0

    iput v0, p0, Lg0/e;->U:I

    :cond_0
    return-void
.end method

.method public final I(I)V
    .locals 1

    iget-object p0, p0, Lg0/e;->o0:[I

    const/4 v0, 0x0

    aput p1, p0, v0

    return-void
.end method

.method public final J(I)V
    .locals 1

    iget-object p0, p0, Lg0/e;->o0:[I

    const/4 v0, 0x1

    aput p1, p0, v0

    return-void
.end method

.method public final K(I)V
    .locals 1

    iput p1, p0, Lg0/e;->T:I

    iget v0, p0, Lg0/e;->a0:I

    if-ge p1, v0, :cond_0

    iput v0, p0, Lg0/e;->T:I

    :cond_0
    return-void
.end method

.method public L(ZZ)V
    .locals 7

    iget-object v0, p0, Lg0/e;->d:Lh0/j;

    iget-boolean v1, v0, Lh0/n;->g:Z

    and-int/2addr p1, v1

    iget-object v1, p0, Lg0/e;->e:Lh0/l;

    iget-boolean v2, v1, Lh0/n;->g:Z

    and-int/2addr p2, v2

    iget-object v2, v0, Lh0/n;->h:Lh0/f;

    iget v2, v2, Lh0/f;->g:I

    iget-object v3, v1, Lh0/n;->h:Lh0/f;

    iget v3, v3, Lh0/f;->g:I

    iget-object v0, v0, Lh0/n;->i:Lh0/f;

    iget v0, v0, Lh0/f;->g:I

    iget-object v1, v1, Lh0/n;->i:Lh0/f;

    iget v1, v1, Lh0/f;->g:I

    sub-int v4, v0, v2

    sub-int v5, v1, v3

    const/4 v6, 0x0

    if-ltz v4, :cond_0

    if-ltz v5, :cond_0

    const/high16 v4, -0x80000000

    if-eq v2, v4, :cond_0

    const v5, 0x7fffffff

    if-eq v2, v5, :cond_0

    if-eq v3, v4, :cond_0

    if-eq v3, v5, :cond_0

    if-eq v0, v4, :cond_0

    if-eq v0, v5, :cond_0

    if-eq v1, v4, :cond_0

    if-ne v1, v5, :cond_1

    :cond_0
    move v0, v6

    move v1, v0

    move v2, v1

    move v3, v2

    :cond_1
    sub-int/2addr v0, v2

    sub-int/2addr v1, v3

    if-eqz p1, :cond_2

    iput v2, p0, Lg0/e;->X:I

    :cond_2
    if-eqz p2, :cond_3

    iput v3, p0, Lg0/e;->Y:I

    :cond_3
    iget v2, p0, Lg0/e;->f0:I

    const/16 v3, 0x8

    if-ne v2, v3, :cond_4

    iput v6, p0, Lg0/e;->T:I

    iput v6, p0, Lg0/e;->U:I

    return-void

    :cond_4
    const/4 v2, 0x1

    iget-object v3, p0, Lg0/e;->o0:[I

    if-eqz p1, :cond_6

    aget p1, v3, v6

    if-ne p1, v2, :cond_5

    iget p1, p0, Lg0/e;->T:I

    if-ge v0, p1, :cond_5

    move v0, p1

    :cond_5
    iput v0, p0, Lg0/e;->T:I

    iget p1, p0, Lg0/e;->a0:I

    if-ge v0, p1, :cond_6

    iput p1, p0, Lg0/e;->T:I

    :cond_6
    if-eqz p2, :cond_8

    aget p1, v3, v2

    if-ne p1, v2, :cond_7

    iget p1, p0, Lg0/e;->U:I

    if-ge v1, p1, :cond_7

    move v1, p1

    :cond_7
    iput v1, p0, Lg0/e;->U:I

    iget p1, p0, Lg0/e;->b0:I

    if-ge v1, p1, :cond_8

    iput p1, p0, Lg0/e;->U:I

    :cond_8
    return-void
.end method

.method public M(Le0/d;Z)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lg0/e;->H:Lg0/d;

    invoke-static {p1}, Le0/d;->n(Lg0/d;)I

    move-result p1

    iget-object v0, p0, Lg0/e;->I:Lg0/d;

    invoke-static {v0}, Le0/d;->n(Lg0/d;)I

    move-result v0

    iget-object v1, p0, Lg0/e;->J:Lg0/d;

    invoke-static {v1}, Le0/d;->n(Lg0/d;)I

    move-result v1

    iget-object v2, p0, Lg0/e;->K:Lg0/d;

    invoke-static {v2}, Le0/d;->n(Lg0/d;)I

    move-result v2

    if-eqz p2, :cond_0

    iget-object v3, p0, Lg0/e;->d:Lh0/j;

    if-eqz v3, :cond_0

    iget-object v4, v3, Lh0/n;->h:Lh0/f;

    iget-boolean v5, v4, Lh0/f;->j:Z

    if-eqz v5, :cond_0

    iget-object v3, v3, Lh0/n;->i:Lh0/f;

    iget-boolean v5, v3, Lh0/f;->j:Z

    if-eqz v5, :cond_0

    iget p1, v4, Lh0/f;->g:I

    iget v1, v3, Lh0/f;->g:I

    :cond_0
    if-eqz p2, :cond_1

    iget-object p2, p0, Lg0/e;->e:Lh0/l;

    if-eqz p2, :cond_1

    iget-object v3, p2, Lh0/n;->h:Lh0/f;

    iget-boolean v4, v3, Lh0/f;->j:Z

    if-eqz v4, :cond_1

    iget-object p2, p2, Lh0/n;->i:Lh0/f;

    iget-boolean v4, p2, Lh0/f;->j:Z

    if-eqz v4, :cond_1

    iget v0, v3, Lh0/f;->g:I

    iget v2, p2, Lh0/f;->g:I

    :cond_1
    sub-int p2, v1, p1

    sub-int v3, v2, v0

    const/4 v4, 0x0

    if-ltz p2, :cond_2

    if-ltz v3, :cond_2

    const/high16 p2, -0x80000000

    if-eq p1, p2, :cond_2

    const v3, 0x7fffffff

    if-eq p1, v3, :cond_2

    if-eq v0, p2, :cond_2

    if-eq v0, v3, :cond_2

    if-eq v1, p2, :cond_2

    if-eq v1, v3, :cond_2

    if-eq v2, p2, :cond_2

    if-ne v2, v3, :cond_3

    :cond_2
    move p1, v4

    move v0, p1

    move v1, v0

    move v2, v1

    :cond_3
    sub-int/2addr v1, p1

    sub-int/2addr v2, v0

    iput p1, p0, Lg0/e;->X:I

    iput v0, p0, Lg0/e;->Y:I

    iget p1, p0, Lg0/e;->f0:I

    const/16 p2, 0x8

    if-ne p1, p2, :cond_4

    iput v4, p0, Lg0/e;->T:I

    iput v4, p0, Lg0/e;->U:I

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lg0/e;->o0:[I

    aget p2, p1, v4

    const/4 v0, 0x1

    if-ne p2, v0, :cond_5

    iget v3, p0, Lg0/e;->T:I

    if-ge v1, v3, :cond_5

    move v1, v3

    :cond_5
    aget v3, p1, v0

    if-ne v3, v0, :cond_6

    iget v3, p0, Lg0/e;->U:I

    if-ge v2, v3, :cond_6

    move v2, v3

    :cond_6
    iput v1, p0, Lg0/e;->T:I

    iput v2, p0, Lg0/e;->U:I

    iget v3, p0, Lg0/e;->b0:I

    if-ge v2, v3, :cond_7

    iput v3, p0, Lg0/e;->U:I

    :cond_7
    iget v3, p0, Lg0/e;->a0:I

    if-ge v1, v3, :cond_8

    iput v3, p0, Lg0/e;->T:I

    :cond_8
    iget v3, p0, Lg0/e;->v:I

    const/4 v4, 0x3

    if-lez v3, :cond_9

    if-ne p2, v4, :cond_9

    iget p2, p0, Lg0/e;->T:I

    invoke-static {p2, v3}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, p0, Lg0/e;->T:I

    :cond_9
    iget p2, p0, Lg0/e;->y:I

    if-lez p2, :cond_a

    aget p1, p1, v0

    if-ne p1, v4, :cond_a

    iget p1, p0, Lg0/e;->U:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lg0/e;->U:I

    :cond_a
    iget p1, p0, Lg0/e;->T:I

    if-eq v1, p1, :cond_b

    iput p1, p0, Lg0/e;->h:I

    :cond_b
    iget p1, p0, Lg0/e;->U:I

    if-eq v2, p1, :cond_c

    iput p1, p0, Lg0/e;->i:I

    :cond_c
    :goto_0
    return-void
.end method

.method public final a(Lg0/f;Le0/d;Ljava/util/HashSet;IZ)V
    .locals 7

    if-eqz p5, :cond_1

    invoke-virtual {p3, p0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_0

    return-void

    :cond_0
    invoke-static {p1, p2, p0}, Lzn/a;->h(Lg0/f;Le0/d;Lg0/e;)V

    invoke-virtual {p3, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    const/16 p5, 0x40

    invoke-virtual {p1, p5}, Lg0/f;->S(I)Z

    move-result p5

    invoke-virtual {p0, p2, p5}, Lg0/e;->b(Le0/d;Z)V

    :cond_1
    if-nez p4, :cond_3

    iget-object p5, p0, Lg0/e;->H:Lg0/d;

    iget-object p5, p5, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz p5, :cond_2

    invoke-virtual {p5}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :goto_0
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg0/d;

    iget-object v1, v0, Lg0/d;->d:Lg0/e;

    const/4 v6, 0x1

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Lg0/e;->a(Lg0/f;Le0/d;Ljava/util/HashSet;IZ)V

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lg0/e;->J:Lg0/d;

    iget-object p0, p0, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lg0/d;

    iget-object v0, p5, Lg0/d;->d:Lg0/e;

    const/4 v5, 0x1

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lg0/e;->a(Lg0/f;Le0/d;Ljava/util/HashSet;IZ)V

    goto :goto_1

    :cond_3
    iget-object p5, p0, Lg0/e;->I:Lg0/d;

    iget-object p5, p5, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz p5, :cond_4

    invoke-virtual {p5}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :goto_2
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg0/d;

    iget-object v1, v0, Lg0/d;->d:Lg0/e;

    const/4 v6, 0x1

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Lg0/e;->a(Lg0/f;Le0/d;Ljava/util/HashSet;IZ)V

    goto :goto_2

    :cond_4
    iget-object p5, p0, Lg0/e;->K:Lg0/d;

    iget-object p5, p5, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz p5, :cond_5

    invoke-virtual {p5}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :goto_3
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg0/d;

    iget-object v1, v0, Lg0/d;->d:Lg0/e;

    const/4 v6, 0x1

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Lg0/e;->a(Lg0/f;Le0/d;Ljava/util/HashSet;IZ)V

    goto :goto_3

    :cond_5
    iget-object p0, p0, Lg0/e;->L:Lg0/d;

    iget-object p0, p0, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lg0/d;

    iget-object v0, p5, Lg0/d;->d:Lg0/e;

    const/4 v5, 0x1

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lg0/e;->a(Lg0/f;Le0/d;Ljava/util/HashSet;IZ)V

    goto :goto_4

    :cond_6
    return-void
.end method

.method public b(Le0/d;Z)V
    .locals 61

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    iget-object v0, v15, Lg0/e;->H:Lg0/d;

    invoke-virtual {v14, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v13

    iget-object v1, v15, Lg0/e;->J:Lg0/d;

    invoke-virtual {v14, v1}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v12

    iget-object v2, v15, Lg0/e;->I:Lg0/d;

    invoke-virtual {v14, v2}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v11

    iget-object v10, v15, Lg0/e;->K:Lg0/d;

    invoke-virtual {v14, v10}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v9

    iget-object v8, v15, Lg0/e;->L:Lg0/d;

    invoke-virtual {v14, v8}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v7

    iget-object v3, v15, Lg0/e;->S:Lg0/e;

    const/4 v4, 0x2

    const/4 v6, 0x0

    if-eqz v3, :cond_3

    iget-object v3, v3, Lg0/e;->o0:[I

    aget v5, v3, v6

    if-ne v5, v4, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    move v5, v6

    :goto_0
    const/4 v6, 0x1

    aget v3, v3, v6

    if-ne v3, v4, :cond_1

    move/from16 v19, v6

    goto :goto_1

    :cond_1
    const/16 v19, 0x0

    :goto_1
    iget v3, v15, Lg0/e;->q:I

    if-eq v3, v6, :cond_2

    if-eq v3, v4, :cond_4

    const/4 v6, 0x3

    if-eq v3, v6, :cond_3

    move/from16 v29, v5

    move/from16 v28, v19

    goto :goto_2

    :cond_2
    move/from16 v29, v5

    const/16 v28, 0x0

    goto :goto_2

    :cond_3
    const/16 v19, 0x0

    :cond_4
    move/from16 v28, v19

    const/16 v29, 0x0

    :goto_2
    iget v3, v15, Lg0/e;->f0:I

    const/16 v6, 0x8

    iget-object v5, v15, Lg0/e;->R:[Z

    if-ne v3, v6, :cond_9

    iget-object v3, v15, Lg0/e;->Q:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v4, :cond_8

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v22, v3

    move-object/from16 v3, v21

    check-cast v3, Lg0/d;

    iget-object v3, v3, Lg0/d;->a:Ljava/util/HashSet;

    if-nez v3, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v3

    if-lez v3, :cond_6

    const/4 v3, 0x1

    goto :goto_5

    :cond_6
    :goto_4
    const/4 v3, 0x0

    :goto_5
    if-eqz v3, :cond_7

    const/4 v3, 0x1

    goto :goto_6

    :cond_7
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v3, v22

    goto :goto_3

    :cond_8
    const/4 v3, 0x0

    :goto_6
    if-nez v3, :cond_9

    const/4 v3, 0x0

    aget-boolean v4, v5, v3

    if-nez v4, :cond_9

    const/4 v3, 0x1

    aget-boolean v4, v5, v3

    if-nez v4, :cond_9

    return-void

    :cond_9
    iget-boolean v3, v15, Lg0/e;->k:Z

    if-nez v3, :cond_a

    iget-boolean v4, v15, Lg0/e;->l:Z

    if-eqz v4, :cond_16

    :cond_a
    if-eqz v3, :cond_e

    iget v3, v15, Lg0/e;->X:I

    invoke-virtual {v14, v13, v3}, Le0/d;->d(Le0/i;I)V

    iget v3, v15, Lg0/e;->X:I

    iget v4, v15, Lg0/e;->T:I

    add-int/2addr v3, v4

    invoke-virtual {v14, v12, v3}, Le0/d;->d(Le0/i;I)V

    if-eqz v29, :cond_e

    iget-object v3, v15, Lg0/e;->S:Lg0/e;

    if-eqz v3, :cond_e

    check-cast v3, Lg0/f;

    iget-object v4, v3, Lg0/f;->G0:Ljava/lang/ref/WeakReference;

    if-eqz v4, :cond_b

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_b

    invoke-virtual {v0}, Lg0/d;->c()I

    move-result v4

    iget-object v6, v3, Lg0/f;->G0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg0/d;

    invoke-virtual {v6}, Lg0/d;->c()I

    move-result v6

    if-le v4, v6, :cond_c

    :cond_b
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v4, v3, Lg0/f;->G0:Ljava/lang/ref/WeakReference;

    :cond_c
    iget-object v4, v3, Lg0/f;->I0:Ljava/lang/ref/WeakReference;

    if-eqz v4, :cond_d

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_d

    invoke-virtual {v1}, Lg0/d;->c()I

    move-result v4

    iget-object v6, v3, Lg0/f;->I0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg0/d;

    invoke-virtual {v6}, Lg0/d;->c()I

    move-result v6

    if-le v4, v6, :cond_e

    :cond_d
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v4, v3, Lg0/f;->I0:Ljava/lang/ref/WeakReference;

    :cond_e
    iget-boolean v3, v15, Lg0/e;->l:Z

    if-eqz v3, :cond_15

    iget v3, v15, Lg0/e;->Y:I

    invoke-virtual {v14, v11, v3}, Le0/d;->d(Le0/i;I)V

    iget v3, v15, Lg0/e;->Y:I

    iget v4, v15, Lg0/e;->U:I

    add-int/2addr v3, v4

    invoke-virtual {v14, v9, v3}, Le0/d;->d(Le0/i;I)V

    iget-object v3, v8, Lg0/d;->a:Ljava/util/HashSet;

    if-nez v3, :cond_f

    goto :goto_7

    :cond_f
    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v3

    if-lez v3, :cond_10

    const/4 v3, 0x1

    goto :goto_8

    :cond_10
    :goto_7
    const/4 v3, 0x0

    :goto_8
    if-eqz v3, :cond_11

    iget v3, v15, Lg0/e;->Y:I

    iget v4, v15, Lg0/e;->Z:I

    add-int/2addr v3, v4

    invoke-virtual {v14, v7, v3}, Le0/d;->d(Le0/i;I)V

    :cond_11
    if-eqz v28, :cond_15

    iget-object v3, v15, Lg0/e;->S:Lg0/e;

    if-eqz v3, :cond_15

    check-cast v3, Lg0/f;

    iget-object v4, v3, Lg0/f;->F0:Ljava/lang/ref/WeakReference;

    if-eqz v4, :cond_12

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_12

    invoke-virtual {v2}, Lg0/d;->c()I

    move-result v4

    iget-object v6, v3, Lg0/f;->F0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg0/d;

    invoke-virtual {v6}, Lg0/d;->c()I

    move-result v6

    if-le v4, v6, :cond_13

    :cond_12
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v4, v3, Lg0/f;->F0:Ljava/lang/ref/WeakReference;

    :cond_13
    iget-object v4, v3, Lg0/f;->H0:Ljava/lang/ref/WeakReference;

    if-eqz v4, :cond_14

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_14

    invoke-virtual {v10}, Lg0/d;->c()I

    move-result v4

    iget-object v6, v3, Lg0/f;->H0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg0/d;

    invoke-virtual {v6}, Lg0/d;->c()I

    move-result v6

    if-le v4, v6, :cond_15

    :cond_14
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v10}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v4, v3, Lg0/f;->H0:Ljava/lang/ref/WeakReference;

    :cond_15
    iget-boolean v3, v15, Lg0/e;->k:Z

    if-eqz v3, :cond_16

    iget-boolean v3, v15, Lg0/e;->l:Z

    if-eqz v3, :cond_16

    const/4 v3, 0x0

    iput-boolean v3, v15, Lg0/e;->k:Z

    iput-boolean v3, v15, Lg0/e;->l:Z

    return-void

    :cond_16
    iget-object v6, v15, Lg0/e;->f:[Z

    if-eqz p2, :cond_19

    iget-object v3, v15, Lg0/e;->d:Lh0/j;

    if-eqz v3, :cond_19

    iget-object v4, v15, Lg0/e;->e:Lh0/l;

    if-eqz v4, :cond_19

    move-object/from16 v21, v5

    iget-object v5, v3, Lh0/n;->h:Lh0/f;

    move-object/from16 v22, v8

    iget-boolean v8, v5, Lh0/f;->j:Z

    if-eqz v8, :cond_1a

    iget-object v3, v3, Lh0/n;->i:Lh0/f;

    iget-boolean v3, v3, Lh0/f;->j:Z

    if-eqz v3, :cond_1a

    iget-object v3, v4, Lh0/n;->h:Lh0/f;

    iget-boolean v3, v3, Lh0/f;->j:Z

    if-eqz v3, :cond_1a

    iget-object v3, v4, Lh0/n;->i:Lh0/f;

    iget-boolean v3, v3, Lh0/f;->j:Z

    if-eqz v3, :cond_1a

    iget v0, v5, Lh0/f;->g:I

    invoke-virtual {v14, v13, v0}, Le0/d;->d(Le0/i;I)V

    iget-object v0, v15, Lg0/e;->d:Lh0/j;

    iget-object v0, v0, Lh0/n;->i:Lh0/f;

    iget v0, v0, Lh0/f;->g:I

    invoke-virtual {v14, v12, v0}, Le0/d;->d(Le0/i;I)V

    iget-object v0, v15, Lg0/e;->e:Lh0/l;

    iget-object v0, v0, Lh0/n;->h:Lh0/f;

    iget v0, v0, Lh0/f;->g:I

    invoke-virtual {v14, v11, v0}, Le0/d;->d(Le0/i;I)V

    iget-object v0, v15, Lg0/e;->e:Lh0/l;

    iget-object v0, v0, Lh0/n;->i:Lh0/f;

    iget v0, v0, Lh0/f;->g:I

    invoke-virtual {v14, v9, v0}, Le0/d;->d(Le0/i;I)V

    iget-object v0, v15, Lg0/e;->e:Lh0/l;

    iget-object v0, v0, Lh0/l;->k:Lh0/f;

    iget v0, v0, Lh0/f;->g:I

    invoke-virtual {v14, v7, v0}, Le0/d;->d(Le0/i;I)V

    iget-object v0, v15, Lg0/e;->S:Lg0/e;

    if-eqz v0, :cond_18

    if-eqz v29, :cond_17

    const/4 v0, 0x0

    aget-boolean v1, v6, v0

    if-eqz v1, :cond_17

    invoke-virtual/range {p0 .. p0}, Lg0/e;->v()Z

    move-result v1

    if-nez v1, :cond_17

    iget-object v1, v15, Lg0/e;->S:Lg0/e;

    iget-object v1, v1, Lg0/e;->J:Lg0/d;

    invoke-virtual {v14, v1}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v14, v1, v12, v0, v2}, Le0/d;->f(Le0/i;Le0/i;II)V

    :cond_17
    if-eqz v28, :cond_18

    const/4 v0, 0x1

    aget-boolean v0, v6, v0

    if-eqz v0, :cond_18

    invoke-virtual/range {p0 .. p0}, Lg0/e;->w()Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, v15, Lg0/e;->S:Lg0/e;

    iget-object v0, v0, Lg0/e;->K:Lg0/d;

    invoke-virtual {v14, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    invoke-virtual {v14, v0, v9, v2, v1}, Le0/d;->f(Le0/i;Le0/i;II)V

    goto :goto_9

    :cond_18
    const/4 v2, 0x0

    :goto_9
    iput-boolean v2, v15, Lg0/e;->k:Z

    iput-boolean v2, v15, Lg0/e;->l:Z

    return-void

    :cond_19
    move-object/from16 v21, v5

    move-object/from16 v22, v8

    :cond_1a
    iget-object v3, v15, Lg0/e;->S:Lg0/e;

    if-eqz v3, :cond_1f

    const/4 v3, 0x0

    invoke-virtual {v15, v3}, Lg0/e;->u(I)Z

    move-result v4

    if-eqz v4, :cond_1b

    iget-object v4, v15, Lg0/e;->S:Lg0/e;

    check-cast v4, Lg0/f;

    invoke-virtual {v4, v3, v15}, Lg0/f;->O(ILg0/e;)V

    const/4 v3, 0x1

    goto :goto_a

    :cond_1b
    invoke-virtual/range {p0 .. p0}, Lg0/e;->v()Z

    move-result v3

    :goto_a
    const/4 v4, 0x1

    invoke-virtual {v15, v4}, Lg0/e;->u(I)Z

    move-result v5

    if-eqz v5, :cond_1c

    iget-object v5, v15, Lg0/e;->S:Lg0/e;

    check-cast v5, Lg0/f;

    invoke-virtual {v5, v4, v15}, Lg0/f;->O(ILg0/e;)V

    const/4 v4, 0x1

    goto :goto_b

    :cond_1c
    invoke-virtual/range {p0 .. p0}, Lg0/e;->w()Z

    move-result v4

    :goto_b
    if-nez v3, :cond_1d

    if-eqz v29, :cond_1d

    iget v5, v15, Lg0/e;->f0:I

    const/16 v8, 0x8

    if-eq v5, v8, :cond_1d

    iget-object v5, v0, Lg0/d;->f:Lg0/d;

    if-nez v5, :cond_1d

    iget-object v5, v1, Lg0/d;->f:Lg0/d;

    if-nez v5, :cond_1d

    iget-object v5, v15, Lg0/e;->S:Lg0/e;

    iget-object v5, v5, Lg0/e;->J:Lg0/d;

    invoke-virtual {v14, v5}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v5

    move/from16 v23, v3

    const/4 v3, 0x0

    const/4 v8, 0x1

    invoke-virtual {v14, v5, v12, v3, v8}, Le0/d;->f(Le0/i;Le0/i;II)V

    goto :goto_c

    :cond_1d
    move/from16 v23, v3

    :goto_c
    if-nez v4, :cond_1e

    if-eqz v28, :cond_1e

    iget v3, v15, Lg0/e;->f0:I

    const/16 v5, 0x8

    if-eq v3, v5, :cond_1e

    iget-object v3, v2, Lg0/d;->f:Lg0/d;

    if-nez v3, :cond_1e

    iget-object v3, v10, Lg0/d;->f:Lg0/d;

    if-nez v3, :cond_1e

    if-nez v22, :cond_1e

    iget-object v3, v15, Lg0/e;->S:Lg0/e;

    iget-object v3, v3, Lg0/e;->K:Lg0/d;

    invoke-virtual {v14, v3}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v3

    const/4 v5, 0x1

    const/4 v8, 0x0

    invoke-virtual {v14, v3, v9, v8, v5}, Le0/d;->f(Le0/i;Le0/i;II)V

    :cond_1e
    move/from16 v30, v4

    move/from16 v31, v23

    goto :goto_d

    :cond_1f
    const/16 v30, 0x0

    const/16 v31, 0x0

    :goto_d
    iget v3, v15, Lg0/e;->T:I

    iget v4, v15, Lg0/e;->a0:I

    if-ge v3, v4, :cond_20

    goto :goto_e

    :cond_20
    move v4, v3

    :goto_e
    iget v5, v15, Lg0/e;->U:I

    iget v8, v15, Lg0/e;->b0:I

    if-ge v5, v8, :cond_21

    goto :goto_f

    :cond_21
    move v8, v5

    :goto_f
    move-object/from16 v23, v11

    iget-object v11, v15, Lg0/e;->o0:[I

    move/from16 v24, v4

    const/16 v18, 0x0

    aget v4, v11, v18

    move-object/from16 v27, v7

    const/4 v7, 0x3

    move/from16 v26, v8

    const/16 v16, 0x1

    if-eq v4, v7, :cond_22

    const/16 v25, 0x1

    goto :goto_10

    :cond_22
    const/16 v25, 0x0

    :goto_10
    aget v8, v11, v16

    move-object/from16 v32, v9

    if-eq v8, v7, :cond_23

    const/4 v7, 0x1

    goto :goto_11

    :cond_23
    const/4 v7, 0x0

    :goto_11
    iget v9, v15, Lg0/e;->W:I

    iput v9, v15, Lg0/e;->A:I

    move-object/from16 v33, v6

    iget v6, v15, Lg0/e;->V:F

    iput v6, v15, Lg0/e;->B:F

    move-object/from16 v34, v12

    iget v12, v15, Lg0/e;->r:I

    move-object/from16 v35, v13

    iget v13, v15, Lg0/e;->s:I

    const/16 v36, 0x0

    cmpl-float v36, v6, v36

    if-lez v36, :cond_36

    iget v14, v15, Lg0/e;->f0:I

    move-object/from16 v38, v11

    const/16 v11, 0x8

    if-eq v14, v11, :cond_37

    const/4 v11, 0x3

    if-ne v4, v11, :cond_24

    if-nez v12, :cond_24

    move v12, v11

    :cond_24
    if-ne v8, v11, :cond_25

    if-nez v13, :cond_25

    move v13, v11

    :cond_25
    if-ne v4, v11, :cond_30

    if-ne v8, v11, :cond_30

    if-ne v12, v11, :cond_30

    if-ne v13, v11, :cond_30

    const/4 v11, -0x1

    if-ne v9, v11, :cond_27

    if-eqz v25, :cond_26

    if-nez v7, :cond_26

    const/4 v3, 0x0

    iput v3, v15, Lg0/e;->A:I

    goto :goto_12

    :cond_26
    if-nez v25, :cond_27

    if-eqz v7, :cond_27

    const/4 v3, 0x1

    iput v3, v15, Lg0/e;->A:I

    if-ne v9, v11, :cond_27

    const/high16 v3, 0x3f800000    # 1.0f

    div-float v14, v3, v6

    iput v14, v15, Lg0/e;->B:F

    :cond_27
    :goto_12
    iget v3, v15, Lg0/e;->A:I

    if-nez v3, :cond_29

    invoke-virtual {v2}, Lg0/d;->f()Z

    move-result v3

    if-eqz v3, :cond_28

    invoke-virtual {v10}, Lg0/d;->f()Z

    move-result v3

    if-nez v3, :cond_29

    :cond_28
    const/4 v3, 0x1

    iput v3, v15, Lg0/e;->A:I

    goto :goto_13

    :cond_29
    const/4 v3, 0x1

    iget v4, v15, Lg0/e;->A:I

    if-ne v4, v3, :cond_2b

    invoke-virtual {v0}, Lg0/d;->f()Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-virtual {v1}, Lg0/d;->f()Z

    move-result v3

    if-nez v3, :cond_2b

    :cond_2a
    const/4 v3, 0x0

    iput v3, v15, Lg0/e;->A:I

    :cond_2b
    :goto_13
    iget v3, v15, Lg0/e;->A:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_2e

    invoke-virtual {v2}, Lg0/d;->f()Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-virtual {v10}, Lg0/d;->f()Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-virtual {v0}, Lg0/d;->f()Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-virtual {v1}, Lg0/d;->f()Z

    move-result v3

    if-nez v3, :cond_2e

    :cond_2c
    invoke-virtual {v2}, Lg0/d;->f()Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-virtual {v10}, Lg0/d;->f()Z

    move-result v2

    if-eqz v2, :cond_2d

    const/4 v2, 0x0

    iput v2, v15, Lg0/e;->A:I

    goto :goto_14

    :cond_2d
    invoke-virtual {v0}, Lg0/d;->f()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-virtual {v1}, Lg0/d;->f()Z

    move-result v0

    if-eqz v0, :cond_2e

    iget v0, v15, Lg0/e;->B:F

    const/high16 v1, 0x3f800000    # 1.0f

    div-float v14, v1, v0

    iput v14, v15, Lg0/e;->B:F

    const/4 v0, 0x1

    iput v0, v15, Lg0/e;->A:I

    :cond_2e
    :goto_14
    iget v0, v15, Lg0/e;->A:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_35

    iget v0, v15, Lg0/e;->u:I

    if-lez v0, :cond_2f

    iget v1, v15, Lg0/e;->x:I

    if-nez v1, :cond_2f

    const/4 v1, 0x0

    iput v1, v15, Lg0/e;->A:I

    goto :goto_16

    :cond_2f
    if-nez v0, :cond_35

    iget v0, v15, Lg0/e;->x:I

    if-lez v0, :cond_35

    iget v0, v15, Lg0/e;->B:F

    const/high16 v1, 0x3f800000    # 1.0f

    div-float v14, v1, v0

    iput v14, v15, Lg0/e;->B:F

    const/4 v0, 0x1

    iput v0, v15, Lg0/e;->A:I

    goto :goto_16

    :cond_30
    const/4 v0, 0x4

    const/4 v1, 0x3

    if-ne v4, v1, :cond_32

    if-ne v12, v1, :cond_32

    const/4 v2, 0x0

    iput v2, v15, Lg0/e;->A:I

    int-to-float v2, v5

    mul-float/2addr v6, v2

    float-to-int v4, v6

    if-eq v8, v1, :cond_31

    move v12, v0

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_19

    :cond_31
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_17

    :cond_32
    if-ne v8, v1, :cond_35

    if-ne v13, v1, :cond_35

    const/4 v2, 0x1

    iput v2, v15, Lg0/e;->A:I

    const/4 v2, -0x1

    if-ne v9, v2, :cond_33

    const/high16 v2, 0x3f800000    # 1.0f

    div-float v14, v2, v6

    iput v14, v15, Lg0/e;->B:F

    goto :goto_15

    :cond_33
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_15
    iget v5, v15, Lg0/e;->B:F

    int-to-float v3, v3

    mul-float/2addr v5, v3

    float-to-int v8, v5

    if-eq v4, v1, :cond_34

    move/from16 v4, v24

    goto :goto_1a

    :cond_34
    move/from16 v4, v24

    goto :goto_18

    :cond_35
    :goto_16
    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v4, v24

    :goto_17
    move/from16 v8, v26

    :goto_18
    move/from16 v39, v8

    move/from16 v41, v12

    move/from16 v40, v13

    const/16 v37, 0x1

    goto :goto_1b

    :cond_36
    move-object/from16 v38, v11

    :cond_37
    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v4, v24

    :goto_19
    move v0, v13

    move/from16 v8, v26

    :goto_1a
    move/from16 v40, v0

    move/from16 v39, v8

    move/from16 v41, v12

    const/16 v37, 0x0

    :goto_1b
    iget-object v0, v15, Lg0/e;->t:[I

    const/4 v1, 0x0

    aput v41, v0, v1

    const/4 v1, 0x1

    aput v40, v0, v1

    if-eqz v37, :cond_39

    iget v0, v15, Lg0/e;->A:I

    const/4 v1, -0x1

    if-eqz v0, :cond_38

    if-ne v0, v1, :cond_3a

    :cond_38
    const/16 v36, 0x1

    goto :goto_1c

    :cond_39
    const/4 v1, -0x1

    :cond_3a
    const/16 v36, 0x0

    :goto_1c
    if-eqz v37, :cond_3c

    iget v0, v15, Lg0/e;->A:I

    const/4 v3, 0x1

    if-eq v0, v3, :cond_3b

    if-ne v0, v1, :cond_3c

    :cond_3b
    const/4 v0, 0x0

    const/16 v42, 0x1

    goto :goto_1d

    :cond_3c
    const/4 v0, 0x0

    const/16 v42, 0x0

    :goto_1d
    aget v1, v38, v0

    const/4 v0, 0x2

    if-ne v1, v0, :cond_3d

    instance-of v0, v15, Lg0/f;

    if-eqz v0, :cond_3d

    const/4 v9, 0x1

    goto :goto_1e

    :cond_3d
    const/4 v9, 0x0

    :goto_1e
    if-eqz v9, :cond_3e

    const/4 v13, 0x0

    goto :goto_1f

    :cond_3e
    move v13, v4

    :goto_1f
    iget-object v14, v15, Lg0/e;->O:Lg0/d;

    invoke-virtual {v14}, Lg0/d;->f()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/lit8 v43, v0, 0x1

    const/4 v0, 0x0

    aget-boolean v44, v21, v0

    aget-boolean v45, v21, v1

    iget v0, v15, Lg0/e;->o:I

    iget-object v12, v15, Lg0/e;->C:[I

    const/16 v46, 0x0

    const/4 v4, 0x2

    if-eq v0, v4, :cond_46

    iget-boolean v0, v15, Lg0/e;->k:Z

    if-nez v0, :cond_46

    if-eqz p2, :cond_42

    iget-object v0, v15, Lg0/e;->d:Lh0/j;

    if-eqz v0, :cond_42

    iget-object v1, v0, Lh0/n;->h:Lh0/f;

    iget-boolean v3, v1, Lh0/f;->j:Z

    if-eqz v3, :cond_42

    iget-object v0, v0, Lh0/n;->i:Lh0/f;

    iget-boolean v0, v0, Lh0/f;->j:Z

    if-nez v0, :cond_3f

    goto :goto_21

    :cond_3f
    if-eqz p2, :cond_41

    iget v0, v1, Lh0/f;->g:I

    move-object/from16 v11, p1

    move v7, v2

    move-object/from16 v8, v35

    invoke-virtual {v11, v8, v0}, Le0/d;->d(Le0/i;I)V

    iget-object v0, v15, Lg0/e;->d:Lh0/j;

    iget-object v0, v0, Lh0/n;->i:Lh0/f;

    iget v0, v0, Lh0/f;->g:I

    move-object/from16 v6, v34

    invoke-virtual {v11, v6, v0}, Le0/d;->d(Le0/i;I)V

    iget-object v0, v15, Lg0/e;->S:Lg0/e;

    if-eqz v0, :cond_40

    if-eqz v29, :cond_40

    const/4 v0, 0x0

    aget-boolean v1, v33, v0

    if-eqz v1, :cond_40

    invoke-virtual/range {p0 .. p0}, Lg0/e;->v()Z

    move-result v1

    if-nez v1, :cond_40

    iget-object v1, v15, Lg0/e;->S:Lg0/e;

    iget-object v1, v1, Lg0/e;->J:Lg0/d;

    invoke-virtual {v11, v1}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v1

    const/16 v5, 0x8

    invoke-virtual {v11, v1, v6, v0, v5}, Le0/d;->f(Le0/i;Le0/i;II)V

    goto :goto_20

    :cond_40
    const/16 v5, 0x8

    :goto_20
    move-object/from16 v57, v6

    move-object/from16 v58, v8

    move-object/from16 v55, v10

    move-object/from16 v34, v12

    move-object/from16 v53, v22

    move-object/from16 v56, v23

    move-object/from16 v52, v27

    move-object/from16 v54, v32

    move-object/from16 v32, v38

    goto/16 :goto_26

    :cond_41
    move-object/from16 v11, p1

    goto/16 :goto_25

    :cond_42
    :goto_21
    move-object/from16 v11, p1

    move v7, v2

    move-object/from16 v6, v34

    move-object/from16 v8, v35

    const/16 v5, 0x8

    iget-object v0, v15, Lg0/e;->S:Lg0/e;

    if-eqz v0, :cond_43

    iget-object v0, v0, Lg0/e;->J:Lg0/d;

    invoke-virtual {v11, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v0

    move-object/from16 v19, v0

    goto :goto_22

    :cond_43
    move-object/from16 v19, v46

    :goto_22
    iget-object v0, v15, Lg0/e;->S:Lg0/e;

    if-eqz v0, :cond_44

    iget-object v0, v0, Lg0/e;->H:Lg0/d;

    invoke-virtual {v11, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v0

    move-object/from16 v18, v0

    goto :goto_23

    :cond_44
    move-object/from16 v18, v46

    :goto_23
    const/16 v20, 0x0

    aget-boolean v21, v33, v20

    aget v34, v38, v20

    iget-object v3, v15, Lg0/e;->H:Lg0/d;

    iget-object v1, v15, Lg0/e;->J:Lg0/d;

    iget v0, v15, Lg0/e;->X:I

    iget v2, v15, Lg0/e;->a0:I

    aget v35, v12, v20

    move/from16 v47, v2

    iget v2, v15, Lg0/e;->c0:F

    const/16 v17, 0x1

    aget v4, v38, v17

    const/4 v7, 0x3

    if-ne v4, v7, :cond_45

    move/from16 v48, v17

    goto :goto_24

    :cond_45
    move/from16 v48, v20

    :goto_24
    iget v4, v15, Lg0/e;->u:I

    move/from16 v24, v4

    iget v4, v15, Lg0/e;->v:I

    move/from16 v25, v4

    iget v4, v15, Lg0/e;->w:F

    move/from16 v26, v4

    const/4 v4, 0x1

    move/from16 v16, v47

    move/from16 v47, v2

    move v2, v4

    move/from16 v49, v0

    move-object/from16 v0, p0

    move-object/from16 v50, v1

    move-object/from16 v1, p1

    move-object/from16 v51, v3

    move/from16 v3, v29

    move/from16 v4, v28

    move/from16 v17, v5

    move/from16 v5, v21

    move-object/from16 v17, v6

    move/from16 v7, v20

    move-object/from16 v6, v18

    move-object/from16 v52, v27

    move-object/from16 v7, v19

    move-object/from16 v18, v8

    move-object/from16 v53, v22

    move/from16 v8, v34

    move-object/from16 v54, v32

    move-object/from16 v55, v10

    move-object/from16 v10, v51

    move-object/from16 v56, v23

    move-object/from16 v32, v38

    move-object/from16 v11, v50

    move-object/from16 v34, v12

    move-object/from16 v57, v17

    move/from16 v12, v49

    move-object/from16 v58, v18

    move-object/from16 v38, v14

    move/from16 v14, v16

    move/from16 v15, v35

    move/from16 v16, v47

    move/from16 v17, v36

    move/from16 v18, v48

    move/from16 v19, v31

    move/from16 v20, v30

    move/from16 v21, v44

    move/from16 v22, v41

    move/from16 v23, v40

    move/from16 v27, v43

    invoke-virtual/range {v0 .. v27}, Lg0/e;->d(Le0/d;ZZZZLe0/i;Le0/i;IZLg0/d;Lg0/d;IIIIFZZZZZIIIIFZ)V

    goto :goto_27

    :cond_46
    :goto_25
    move-object/from16 v55, v10

    move-object/from16 v53, v22

    move-object/from16 v56, v23

    move-object/from16 v52, v27

    move-object/from16 v54, v32

    move-object/from16 v57, v34

    move-object/from16 v58, v35

    move-object/from16 v32, v38

    move-object/from16 v34, v12

    :goto_26
    move-object/from16 v38, v14

    :goto_27
    if-eqz p2, :cond_4a

    move-object/from16 v15, p0

    iget-object v0, v15, Lg0/e;->e:Lh0/l;

    if-eqz v0, :cond_49

    iget-object v1, v0, Lh0/n;->h:Lh0/f;

    iget-boolean v2, v1, Lh0/f;->j:Z

    if-eqz v2, :cond_49

    iget-object v0, v0, Lh0/n;->i:Lh0/f;

    iget-boolean v0, v0, Lh0/f;->j:Z

    if-eqz v0, :cond_49

    iget v0, v1, Lh0/f;->g:I

    move-object/from16 v14, p1

    move-object/from16 v13, v56

    invoke-virtual {v14, v13, v0}, Le0/d;->d(Le0/i;I)V

    iget-object v0, v15, Lg0/e;->e:Lh0/l;

    iget-object v0, v0, Lh0/n;->i:Lh0/f;

    iget v0, v0, Lh0/f;->g:I

    move-object/from16 v12, v54

    invoke-virtual {v14, v12, v0}, Le0/d;->d(Le0/i;I)V

    iget-object v0, v15, Lg0/e;->e:Lh0/l;

    iget-object v0, v0, Lh0/l;->k:Lh0/f;

    iget v0, v0, Lh0/f;->g:I

    move-object/from16 v1, v52

    invoke-virtual {v14, v1, v0}, Le0/d;->d(Le0/i;I)V

    iget-object v0, v15, Lg0/e;->S:Lg0/e;

    if-eqz v0, :cond_48

    if-nez v30, :cond_48

    if-eqz v28, :cond_48

    const/4 v11, 0x1

    aget-boolean v2, v33, v11

    if-eqz v2, :cond_47

    iget-object v0, v0, Lg0/e;->K:Lg0/d;

    invoke-virtual {v14, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v0

    const/16 v2, 0x8

    const/4 v10, 0x0

    invoke-virtual {v14, v0, v12, v10, v2}, Le0/d;->f(Le0/i;Le0/i;II)V

    goto :goto_28

    :cond_47
    const/16 v2, 0x8

    const/4 v10, 0x0

    goto :goto_28

    :cond_48
    const/16 v2, 0x8

    const/4 v10, 0x0

    const/4 v11, 0x1

    :goto_28
    move v5, v10

    goto :goto_2a

    :cond_49
    move-object/from16 v14, p1

    move-object/from16 v1, v52

    move-object/from16 v12, v54

    move-object/from16 v13, v56

    const/16 v2, 0x8

    const/4 v10, 0x0

    const/4 v11, 0x1

    goto :goto_29

    :cond_4a
    const/16 v2, 0x8

    const/4 v10, 0x0

    const/4 v11, 0x1

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move-object/from16 v1, v52

    move-object/from16 v12, v54

    move-object/from16 v13, v56

    :goto_29
    move v5, v11

    :goto_2a
    iget v0, v15, Lg0/e;->p:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_4b

    move v6, v10

    goto :goto_2b

    :cond_4b
    move v6, v5

    :goto_2b
    if-eqz v6, :cond_56

    iget-boolean v0, v15, Lg0/e;->l:Z

    if-nez v0, :cond_56

    aget v0, v32, v11

    if-ne v0, v3, :cond_4c

    instance-of v0, v15, Lg0/f;

    if-eqz v0, :cond_4c

    move v9, v11

    goto :goto_2c

    :cond_4c
    move v9, v10

    :goto_2c
    if-eqz v9, :cond_4d

    move/from16 v39, v10

    :cond_4d
    iget-object v0, v15, Lg0/e;->S:Lg0/e;

    if-eqz v0, :cond_4e

    iget-object v0, v0, Lg0/e;->K:Lg0/d;

    invoke-virtual {v14, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v0

    move-object v7, v0

    goto :goto_2d

    :cond_4e
    move-object/from16 v7, v46

    :goto_2d
    iget-object v0, v15, Lg0/e;->S:Lg0/e;

    if-eqz v0, :cond_4f

    iget-object v0, v0, Lg0/e;->I:Lg0/d;

    invoke-virtual {v14, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v0

    move-object v6, v0

    goto :goto_2e

    :cond_4f
    move-object/from16 v6, v46

    :goto_2e
    iget v0, v15, Lg0/e;->Z:I

    if-gtz v0, :cond_50

    iget v3, v15, Lg0/e;->f0:I

    if-ne v3, v2, :cond_54

    :cond_50
    move-object/from16 v3, v53

    iget-object v4, v3, Lg0/d;->f:Lg0/d;

    if-eqz v4, :cond_52

    invoke-virtual {v14, v1, v13, v0, v2}, Le0/d;->e(Le0/i;Le0/i;II)V

    iget-object v0, v3, Lg0/d;->f:Lg0/d;

    invoke-virtual {v14, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v0

    invoke-virtual {v3}, Lg0/d;->d()I

    move-result v3

    invoke-virtual {v14, v1, v0, v3, v2}, Le0/d;->e(Le0/i;Le0/i;II)V

    if-eqz v28, :cond_51

    move-object/from16 v0, v55

    invoke-virtual {v14, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v14, v7, v0, v10, v1}, Le0/d;->f(Le0/i;Le0/i;II)V

    :cond_51
    move/from16 v27, v10

    goto :goto_30

    :cond_52
    iget v4, v15, Lg0/e;->f0:I

    if-ne v4, v2, :cond_53

    invoke-virtual {v3}, Lg0/d;->d()I

    move-result v0

    invoke-virtual {v14, v1, v13, v0, v2}, Le0/d;->e(Le0/i;Le0/i;II)V

    goto :goto_2f

    :cond_53
    invoke-virtual {v14, v1, v13, v0, v2}, Le0/d;->e(Le0/i;Le0/i;II)V

    :cond_54
    :goto_2f
    move/from16 v27, v43

    :goto_30
    aget-boolean v5, v33, v11

    aget v8, v32, v11

    iget-object v4, v15, Lg0/e;->I:Lg0/d;

    iget-object v3, v15, Lg0/e;->K:Lg0/d;

    iget v1, v15, Lg0/e;->Y:I

    iget v0, v15, Lg0/e;->b0:I

    aget v16, v34, v11

    iget v2, v15, Lg0/e;->d0:F

    aget v11, v32, v10

    const/4 v10, 0x3

    if-ne v11, v10, :cond_55

    const/16 v19, 0x1

    goto :goto_31

    :cond_55
    const/16 v19, 0x0

    :goto_31
    iget v10, v15, Lg0/e;->x:I

    move/from16 v24, v10

    iget v10, v15, Lg0/e;->y:I

    move/from16 v25, v10

    iget v10, v15, Lg0/e;->z:F

    move/from16 v26, v10

    const/4 v10, 0x0

    move/from16 v17, v2

    move v2, v10

    move/from16 v20, v0

    move-object/from16 v0, p0

    move/from16 v21, v1

    move-object/from16 v1, p1

    move-object v11, v3

    move/from16 v3, v28

    move-object v10, v4

    move/from16 v4, v29

    move-object/from16 v59, v12

    move/from16 v12, v21

    move-object/from16 v60, v13

    move/from16 v13, v39

    move/from16 v14, v20

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v42

    move/from16 v18, v19

    move/from16 v19, v30

    move/from16 v20, v31

    move/from16 v21, v45

    move/from16 v22, v40

    move/from16 v23, v41

    invoke-virtual/range {v0 .. v27}, Lg0/e;->d(Le0/d;ZZZZLe0/i;Le0/i;IZLg0/d;Lg0/d;IIIIFZZZZZIIIIFZ)V

    goto :goto_32

    :cond_56
    move-object/from16 v59, v12

    move-object/from16 v60, v13

    :goto_32
    if-eqz v37, :cond_58

    move-object/from16 v0, p0

    iget v1, v0, Lg0/e;->A:I

    const/high16 v2, -0x40800000    # -1.0f

    const/4 v3, 0x1

    if-ne v1, v3, :cond_57

    iget v1, v0, Lg0/e;->B:F

    invoke-virtual/range {p1 .. p1}, Le0/d;->l()Le0/c;

    move-result-object v3

    iget-object v4, v3, Le0/c;->d:Le0/b;

    move-object/from16 v5, v59

    invoke-interface {v4, v5, v2}, Le0/b;->c(Le0/i;F)V

    iget-object v2, v3, Le0/c;->d:Le0/b;

    move-object/from16 v4, v60

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-interface {v2, v4, v6}, Le0/b;->c(Le0/i;F)V

    iget-object v2, v3, Le0/c;->d:Le0/b;

    move-object/from16 v7, v57

    invoke-interface {v2, v7, v1}, Le0/b;->c(Le0/i;F)V

    iget-object v2, v3, Le0/c;->d:Le0/b;

    neg-float v1, v1

    move-object/from16 v8, v58

    invoke-interface {v2, v8, v1}, Le0/b;->c(Le0/i;F)V

    move-object/from16 v1, p1

    invoke-virtual {v1, v3}, Le0/d;->c(Le0/c;)V

    goto :goto_33

    :cond_57
    move-object/from16 v1, p1

    move-object/from16 v7, v57

    move-object/from16 v8, v58

    move-object/from16 v5, v59

    move-object/from16 v4, v60

    const/high16 v6, 0x3f800000    # 1.0f

    iget v3, v0, Lg0/e;->B:F

    invoke-virtual/range {p1 .. p1}, Le0/d;->l()Le0/c;

    move-result-object v9

    iget-object v10, v9, Le0/c;->d:Le0/b;

    invoke-interface {v10, v7, v2}, Le0/b;->c(Le0/i;F)V

    iget-object v2, v9, Le0/c;->d:Le0/b;

    invoke-interface {v2, v8, v6}, Le0/b;->c(Le0/i;F)V

    iget-object v2, v9, Le0/c;->d:Le0/b;

    invoke-interface {v2, v5, v3}, Le0/b;->c(Le0/i;F)V

    iget-object v2, v9, Le0/c;->d:Le0/b;

    neg-float v3, v3

    invoke-interface {v2, v4, v3}, Le0/b;->c(Le0/i;F)V

    invoke-virtual {v1, v9}, Le0/d;->c(Le0/c;)V

    goto :goto_33

    :cond_58
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    :goto_33
    invoke-virtual/range {v38 .. v38}, Lg0/d;->f()Z

    move-result v2

    if-eqz v2, :cond_59

    move-object/from16 v2, v38

    iget-object v3, v2, Lg0/d;->f:Lg0/d;

    iget-object v3, v3, Lg0/d;->d:Lg0/e;

    iget v4, v0, Lg0/e;->D:F

    const/high16 v5, 0x42b40000    # 90.0f

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-virtual {v2}, Lg0/d;->d()I

    move-result v2

    sget-object v5, Lg0/c;->e:Lg0/c;

    invoke-virtual {v0, v5}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v6

    invoke-virtual {v1, v6}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v6

    sget-object v7, Lg0/c;->h:Lg0/c;

    invoke-virtual {v0, v7}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v8

    invoke-virtual {v1, v8}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v8

    sget-object v9, Lg0/c;->i:Lg0/c;

    invoke-virtual {v0, v9}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v10

    invoke-virtual {v1, v10}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v10

    sget-object v11, Lg0/c;->j:Lg0/c;

    invoke-virtual {v0, v11}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v12

    invoke-virtual {v1, v12}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v12

    invoke-virtual {v3, v5}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v5

    invoke-virtual {v1, v5}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v5

    invoke-virtual {v3, v7}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v7

    invoke-virtual {v1, v7}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v7

    invoke-virtual {v3, v9}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v9

    invoke-virtual {v1, v9}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v9

    invoke-virtual {v3, v11}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v3

    invoke-virtual {v1, v3}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Le0/d;->l()Le0/c;

    move-result-object v11

    float-to-double v13, v4

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v15

    move-object v4, v9

    move-object/from16 p2, v10

    int-to-double v9, v2

    move-object/from16 v17, v4

    move-object v2, v5

    mul-double v4, v15, v9

    double-to-float v4, v4

    iget-object v5, v11, Le0/c;->d:Le0/b;

    const/high16 v15, 0x3f000000    # 0.5f

    invoke-interface {v5, v7, v15}, Le0/b;->c(Le0/i;F)V

    iget-object v5, v11, Le0/c;->d:Le0/b;

    invoke-interface {v5, v3, v15}, Le0/b;->c(Le0/i;F)V

    iget-object v3, v11, Le0/c;->d:Le0/b;

    const/high16 v5, -0x41000000    # -0.5f

    invoke-interface {v3, v8, v5}, Le0/b;->c(Le0/i;F)V

    iget-object v3, v11, Le0/c;->d:Le0/b;

    invoke-interface {v3, v12, v5}, Le0/b;->c(Le0/i;F)V

    neg-float v3, v4

    iput v3, v11, Le0/c;->b:F

    invoke-virtual {v1, v11}, Le0/d;->c(Le0/c;)V

    invoke-virtual/range {p1 .. p1}, Le0/d;->l()Le0/c;

    move-result-object v3

    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    mul-double/2addr v7, v9

    double-to-float v4, v7

    iget-object v7, v3, Le0/c;->d:Le0/b;

    invoke-interface {v7, v2, v15}, Le0/b;->c(Le0/i;F)V

    iget-object v2, v3, Le0/c;->d:Le0/b;

    move-object/from16 v7, v17

    invoke-interface {v2, v7, v15}, Le0/b;->c(Le0/i;F)V

    iget-object v2, v3, Le0/c;->d:Le0/b;

    invoke-interface {v2, v6, v5}, Le0/b;->c(Le0/i;F)V

    iget-object v2, v3, Le0/c;->d:Le0/b;

    move-object/from16 v6, p2

    invoke-interface {v2, v6, v5}, Le0/b;->c(Le0/i;F)V

    neg-float v2, v4

    iput v2, v3, Le0/c;->b:F

    invoke-virtual {v1, v3}, Le0/d;->c(Le0/c;)V

    :cond_59
    const/4 v1, 0x0

    iput-boolean v1, v0, Lg0/e;->k:Z

    iput-boolean v1, v0, Lg0/e;->l:Z

    return-void
.end method

.method public c()Z
    .locals 1

    iget p0, p0, Lg0/e;->f0:I

    const/16 v0, 0x8

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final d(Le0/d;ZZZZLe0/i;Le0/i;IZLg0/d;Lg0/d;IIIIFZZZZZIIIIFZ)V
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p6

    move-object/from16 v12, p7

    move-object/from16 v13, p10

    move-object/from16 v14, p11

    move/from16 v15, p14

    move/from16 v1, p15

    move/from16 v2, p23

    move/from16 v3, p24

    move/from16 v4, p25

    move/from16 v5, p26

    invoke-virtual {v10, v13}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v9

    invoke-virtual {v10, v14}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v8

    iget-object v6, v13, Lg0/d;->f:Lg0/d;

    invoke-virtual {v10, v6}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v7

    iget-object v6, v14, Lg0/d;->f:Lg0/d;

    invoke-virtual {v10, v6}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v6

    invoke-virtual/range {p10 .. p10}, Lg0/d;->f()Z

    move-result v16

    invoke-virtual/range {p11 .. p11}, Lg0/d;->f()Z

    move-result v17

    iget-object v12, v0, Lg0/e;->O:Lg0/d;

    invoke-virtual {v12}, Lg0/d;->f()Z

    move-result v12

    if-eqz v17, :cond_0

    add-int/lit8 v18, v16, 0x1

    goto :goto_0

    :cond_0
    move/from16 v18, v16

    :goto_0
    if-eqz v12, :cond_1

    add-int/lit8 v18, v18, 0x1

    :cond_1
    move/from16 v2, v18

    if-eqz p17, :cond_2

    const/4 v14, 0x3

    goto :goto_1

    :cond_2
    move/from16 v14, p22

    :goto_1
    if-eqz p8, :cond_64

    const/4 v11, -0x1

    move-object/from16 v19, v6

    add-int/lit8 v6, p8, -0x1

    const/4 v11, 0x1

    if-eqz v6, :cond_4

    if-eq v6, v11, :cond_4

    const/4 v11, 0x2

    if-eq v6, v11, :cond_3

    goto :goto_2

    :cond_3
    const/4 v11, 0x4

    if-eq v14, v11, :cond_4

    const/4 v6, 0x1

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v6, 0x0

    :goto_3
    iget v11, v0, Lg0/e;->h:I

    move/from16 v21, v6

    const/4 v6, -0x1

    if-eq v11, v6, :cond_5

    if-eqz p2, :cond_5

    iput v6, v0, Lg0/e;->h:I

    move/from16 p13, v11

    const/16 v21, 0x0

    :cond_5
    iget v11, v0, Lg0/e;->i:I

    if-eq v11, v6, :cond_6

    if-nez p2, :cond_6

    iput v6, v0, Lg0/e;->i:I

    const/16 v21, 0x0

    goto :goto_4

    :cond_6
    move/from16 v11, p13

    :goto_4
    iget v6, v0, Lg0/e;->f0:I

    move/from16 p13, v11

    const/16 v11, 0x8

    if-ne v6, v11, :cond_7

    const/4 v6, 0x0

    const/16 v21, 0x0

    goto :goto_5

    :cond_7
    move/from16 v6, p13

    :goto_5
    if-eqz p27, :cond_a

    if-nez v16, :cond_8

    if-nez v17, :cond_8

    if-nez v12, :cond_8

    move/from16 v11, p12

    invoke-virtual {v10, v9, v11}, Le0/d;->d(Le0/i;I)V

    goto :goto_6

    :cond_8
    if-eqz v16, :cond_9

    if-nez v17, :cond_9

    invoke-virtual/range {p10 .. p10}, Lg0/d;->d()I

    move-result v11

    move/from16 v22, v12

    const/16 v12, 0x8

    invoke-virtual {v10, v9, v7, v11, v12}, Le0/d;->e(Le0/i;Le0/i;II)V

    goto :goto_7

    :cond_9
    :goto_6
    move/from16 v22, v12

    const/16 v12, 0x8

    goto :goto_7

    :cond_a
    move/from16 v22, v12

    move v12, v11

    :goto_7
    if-nez v21, :cond_e

    if-eqz p9, :cond_c

    const/4 v5, 0x3

    const/4 v11, 0x0

    invoke-virtual {v10, v8, v9, v11, v5}, Le0/d;->e(Le0/i;Le0/i;II)V

    if-lez v15, :cond_b

    invoke-virtual {v10, v8, v9, v15, v12}, Le0/d;->f(Le0/i;Le0/i;II)V

    :cond_b
    const v6, 0x7fffffff

    if-ge v1, v6, :cond_d

    invoke-virtual {v10, v8, v9, v1, v12}, Le0/d;->g(Le0/i;Le0/i;II)V

    goto :goto_8

    :cond_c
    const/4 v5, 0x3

    invoke-virtual {v10, v8, v9, v6, v12}, Le0/d;->e(Le0/i;Le0/i;II)V

    :cond_d
    :goto_8
    move/from16 v11, p5

    move/from16 v23, v2

    :goto_9
    move v12, v3

    goto/16 :goto_f

    :cond_e
    const/4 v1, 0x3

    const/4 v11, 0x2

    if-eq v2, v11, :cond_11

    if-nez p17, :cond_11

    const/4 v11, 0x1

    if-eq v14, v11, :cond_f

    if-nez v14, :cond_11

    :cond_f
    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-lez v4, :cond_10

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    :cond_10
    const/16 v6, 0x8

    invoke-virtual {v10, v8, v9, v5, v6}, Le0/d;->e(Le0/i;Le0/i;II)V

    move/from16 v11, p5

    move/from16 v23, v2

    move v12, v3

    const/16 v21, 0x0

    goto/16 :goto_f

    :cond_11
    const/4 v11, -0x2

    if-ne v3, v11, :cond_12

    move v3, v6

    :cond_12
    if-ne v4, v11, :cond_13

    move v4, v6

    :cond_13
    if-lez v6, :cond_14

    const/4 v11, 0x1

    if-eq v14, v11, :cond_14

    const/4 v6, 0x0

    :cond_14
    if-lez v3, :cond_15

    const/16 v11, 0x8

    invoke-virtual {v10, v8, v9, v3, v11}, Le0/d;->f(Le0/i;Le0/i;II)V

    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v6

    :cond_15
    if-lez v4, :cond_18

    if-eqz p3, :cond_16

    const/4 v11, 0x1

    if-ne v14, v11, :cond_16

    const/4 v11, 0x0

    goto :goto_a

    :cond_16
    const/4 v11, 0x1

    :goto_a
    if-eqz v11, :cond_17

    const/16 v11, 0x8

    invoke-virtual {v10, v8, v9, v4, v11}, Le0/d;->g(Le0/i;Le0/i;II)V

    goto :goto_b

    :cond_17
    const/16 v11, 0x8

    :goto_b
    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v6

    goto :goto_c

    :cond_18
    const/16 v11, 0x8

    :goto_c
    const/4 v12, 0x1

    if-ne v14, v12, :cond_1b

    if-eqz p3, :cond_19

    invoke-virtual {v10, v8, v9, v6, v11}, Le0/d;->e(Le0/i;Le0/i;II)V

    goto :goto_8

    :cond_19
    if-eqz p19, :cond_1a

    const/4 v5, 0x5

    invoke-virtual {v10, v8, v9, v6, v5}, Le0/d;->e(Le0/i;Le0/i;II)V

    invoke-virtual {v10, v8, v9, v6, v11}, Le0/d;->g(Le0/i;Le0/i;II)V

    goto :goto_8

    :cond_1a
    const/4 v5, 0x5

    invoke-virtual {v10, v8, v9, v6, v5}, Le0/d;->e(Le0/i;Le0/i;II)V

    invoke-virtual {v10, v8, v9, v6, v11}, Le0/d;->g(Le0/i;Le0/i;II)V

    goto :goto_8

    :cond_1b
    const/4 v6, 0x2

    if-ne v14, v6, :cond_1f

    sget-object v6, Lg0/c;->h:Lg0/c;

    sget-object v11, Lg0/c;->j:Lg0/c;

    iget-object v12, v13, Lg0/d;->e:Lg0/c;

    if-eq v12, v6, :cond_1d

    if-ne v12, v11, :cond_1c

    goto :goto_d

    :cond_1c
    iget-object v6, v0, Lg0/e;->S:Lg0/e;

    sget-object v11, Lg0/c;->e:Lg0/c;

    invoke-virtual {v6, v11}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v6

    invoke-virtual {v10, v6}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v6

    iget-object v11, v0, Lg0/e;->S:Lg0/e;

    sget-object v12, Lg0/c;->i:Lg0/c;

    invoke-virtual {v11, v12}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v11

    invoke-virtual {v10, v11}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v11

    goto :goto_e

    :cond_1d
    :goto_d
    iget-object v12, v0, Lg0/e;->S:Lg0/e;

    invoke-virtual {v12, v6}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v6

    invoke-virtual {v10, v6}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v6

    iget-object v12, v0, Lg0/e;->S:Lg0/e;

    invoke-virtual {v12, v11}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v11

    invoke-virtual {v10, v11}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v11

    :goto_e
    invoke-virtual/range {p1 .. p1}, Le0/d;->l()Le0/c;

    move-result-object v12

    iget-object v1, v12, Le0/c;->d:Le0/b;

    move/from16 v23, v2

    const/high16 v2, -0x40800000    # -1.0f

    invoke-interface {v1, v8, v2}, Le0/b;->c(Le0/i;F)V

    iget-object v1, v12, Le0/c;->d:Le0/b;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {v1, v9, v2}, Le0/b;->c(Le0/i;F)V

    iget-object v1, v12, Le0/c;->d:Le0/b;

    invoke-interface {v1, v11, v5}, Le0/b;->c(Le0/i;F)V

    iget-object v1, v12, Le0/c;->d:Le0/b;

    neg-float v2, v5

    invoke-interface {v1, v6, v2}, Le0/b;->c(Le0/i;F)V

    invoke-virtual {v10, v12}, Le0/d;->c(Le0/c;)V

    if-eqz p3, :cond_1e

    const/16 v21, 0x0

    :cond_1e
    move/from16 v11, p5

    goto/16 :goto_9

    :cond_1f
    move/from16 v23, v2

    move v12, v3

    const/4 v11, 0x1

    :goto_f
    if-eqz p27, :cond_5e

    if-eqz p19, :cond_20

    goto/16 :goto_33

    :cond_20
    if-nez v16, :cond_21

    if-nez v17, :cond_21

    if-nez v22, :cond_21

    move-object/from16 v14, p11

    move-object v3, v8

    move/from16 p5, v11

    move-object/from16 v0, v19

    :goto_10
    const/4 v2, 0x5

    goto/16 :goto_2f

    :cond_21
    if-eqz v16, :cond_23

    if-nez v17, :cond_23

    iget-object v0, v13, Lg0/d;->f:Lg0/d;

    iget-object v0, v0, Lg0/d;->d:Lg0/e;

    if-eqz p3, :cond_22

    instance-of v0, v0, Lg0/a;

    if-eqz v0, :cond_22

    const/16 v0, 0x8

    goto :goto_11

    :cond_22
    const/4 v0, 0x5

    :goto_11
    move/from16 v1, p3

    move-object/from16 v14, p11

    move-object v3, v8

    move/from16 p5, v11

    move v11, v0

    move-object/from16 v0, v19

    goto/16 :goto_31

    :cond_23
    if-nez v16, :cond_24

    if-eqz v17, :cond_24

    invoke-virtual/range {p11 .. p11}, Lg0/d;->d()I

    move-result v0

    neg-int v0, v0

    move-object/from16 v6, v19

    const/16 v1, 0x8

    invoke-virtual {v10, v8, v6, v0, v1}, Le0/d;->e(Le0/i;Le0/i;II)V

    if-eqz p3, :cond_5b

    move-object/from16 v5, p6

    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-virtual {v10, v9, v5, v1, v0}, Le0/d;->f(Le0/i;Le0/i;II)V

    move-object/from16 v14, p11

    move v2, v0

    move-object v0, v6

    move-object v3, v8

    move/from16 p5, v11

    goto/16 :goto_2f

    :cond_24
    move-object/from16 v5, p6

    move-object/from16 v6, v19

    const/4 v1, -0x1

    if-eqz v16, :cond_5b

    if-eqz v17, :cond_5b

    iget-object v2, v13, Lg0/d;->f:Lg0/d;

    iget-object v3, v2, Lg0/d;->d:Lg0/e;

    move-object/from16 v2, p11

    iget-object v1, v2, Lg0/d;->f:Lg0/d;

    iget-object v1, v1, Lg0/d;->d:Lg0/e;

    iget-object v13, v0, Lg0/e;->S:Lg0/e;

    const/16 v16, 0x6

    if-eqz v21, :cond_3a

    if-nez v14, :cond_29

    if-nez v4, :cond_26

    if-nez v12, :cond_26

    iget-boolean v4, v7, Le0/i;->l:Z

    if-eqz v4, :cond_25

    iget-boolean v4, v6, Le0/i;->l:Z

    if-eqz v4, :cond_25

    invoke-virtual/range {p10 .. p10}, Lg0/d;->d()I

    move-result v0

    const/16 v1, 0x8

    invoke-virtual {v10, v9, v7, v0, v1}, Le0/d;->e(Le0/i;Le0/i;II)V

    invoke-virtual/range {p11 .. p11}, Lg0/d;->d()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {v10, v8, v6, v0, v1}, Le0/d;->e(Le0/i;Le0/i;II)V

    return-void

    :cond_25
    const/16 p2, 0x8

    const/16 v17, 0x8

    const/16 v19, 0x1

    const/16 v22, 0x0

    const/16 v23, 0x0

    goto :goto_12

    :cond_26
    const/16 p2, 0x5

    const/16 v17, 0x5

    const/16 v19, 0x0

    const/16 v22, 0x1

    const/16 v23, 0x1

    :goto_12
    instance-of v4, v3, Lg0/a;

    if-nez v4, :cond_28

    instance-of v4, v1, Lg0/a;

    if-eqz v4, :cond_27

    goto :goto_13

    :cond_27
    move/from16 v15, p2

    move/from16 v4, v16

    move/from16 v24, v19

    move/from16 v19, v17

    move/from16 v17, v14

    goto :goto_17

    :cond_28
    :goto_13
    move/from16 v15, p2

    move/from16 v17, v14

    move/from16 v4, v16

    move/from16 v24, v19

    const/16 v19, 0x4

    goto :goto_17

    :cond_29
    const/4 v15, 0x2

    if-ne v14, v15, :cond_2c

    instance-of v4, v3, Lg0/a;

    if-nez v4, :cond_2b

    instance-of v4, v1, Lg0/a;

    if-eqz v4, :cond_2a

    goto :goto_14

    :cond_2a
    move/from16 v17, v14

    move/from16 v4, v16

    const/4 v15, 0x5

    const/16 v19, 0x5

    goto :goto_16

    :cond_2b
    :goto_14
    move/from16 v17, v14

    move/from16 v4, v16

    const/4 v15, 0x5

    goto :goto_15

    :cond_2c
    const/4 v15, 0x1

    if-ne v14, v15, :cond_2d

    move/from16 v17, v14

    move/from16 v4, v16

    const/16 v15, 0x8

    :goto_15
    const/16 v19, 0x4

    :goto_16
    const/16 v22, 0x1

    const/16 v23, 0x1

    const/16 v24, 0x0

    :goto_17
    move-object/from16 v14, p7

    goto/16 :goto_22

    :cond_2d
    const/4 v15, 0x3

    if-ne v14, v15, :cond_39

    iget v15, v0, Lg0/e;->A:I

    move/from16 v17, v14

    const/4 v14, -0x1

    if-ne v15, v14, :cond_30

    move-object/from16 v14, p7

    if-eqz p20, :cond_2f

    if-eqz p3, :cond_2e

    const/4 v4, 0x5

    goto :goto_18

    :cond_2e
    const/4 v4, 0x4

    goto :goto_18

    :cond_2f
    const/16 v4, 0x8

    :goto_18
    const/16 v15, 0x8

    :goto_19
    const/16 v19, 0x5

    :goto_1a
    const/16 v22, 0x1

    const/16 v23, 0x1

    const/16 v24, 0x1

    goto/16 :goto_22

    :cond_30
    if-eqz p17, :cond_34

    move/from16 v14, p23

    const/4 v15, 0x2

    if-eq v14, v15, :cond_32

    const/4 v4, 0x1

    if-ne v14, v4, :cond_31

    goto :goto_1b

    :cond_31
    const/4 v4, 0x0

    goto :goto_1c

    :cond_32
    :goto_1b
    const/4 v4, 0x1

    :goto_1c
    if-nez v4, :cond_33

    const/16 v4, 0x8

    const/4 v14, 0x5

    goto :goto_1d

    :cond_33
    const/4 v4, 0x5

    const/4 v14, 0x4

    :goto_1d
    move v15, v4

    move/from16 v19, v14

    move/from16 v4, v16

    const/16 v22, 0x1

    const/16 v23, 0x1

    const/16 v24, 0x1

    goto :goto_17

    :cond_34
    if-lez v4, :cond_35

    move-object/from16 v14, p7

    move/from16 v4, v16

    const/4 v15, 0x5

    goto :goto_19

    :cond_35
    if-nez v4, :cond_38

    if-nez v12, :cond_38

    if-nez p20, :cond_36

    move-object/from16 v14, p7

    move/from16 v4, v16

    const/4 v15, 0x5

    const/16 v19, 0x8

    goto :goto_1a

    :cond_36
    if-eq v3, v13, :cond_37

    if-eq v1, v13, :cond_37

    const/4 v4, 0x4

    goto :goto_1e

    :cond_37
    const/4 v4, 0x5

    :goto_1e
    move-object/from16 v14, p7

    move v15, v4

    move/from16 v4, v16

    goto :goto_1f

    :cond_38
    move-object/from16 v14, p7

    move/from16 v4, v16

    const/4 v15, 0x5

    :goto_1f
    const/16 v19, 0x4

    goto :goto_1a

    :cond_39
    move/from16 v17, v14

    move-object/from16 v14, p7

    move/from16 v4, v16

    const/4 v15, 0x5

    const/16 v19, 0x4

    const/16 v22, 0x0

    const/16 v23, 0x0

    goto :goto_21

    :cond_3a
    move/from16 v17, v14

    iget-boolean v4, v7, Le0/i;->l:Z

    if-eqz v4, :cond_3d

    iget-boolean v4, v6, Le0/i;->l:Z

    if-eqz v4, :cond_3d

    invoke-virtual/range {p10 .. p10}, Lg0/d;->d()I

    move-result v0

    invoke-virtual/range {p11 .. p11}, Lg0/d;->d()I

    move-result v1

    const/16 v3, 0x8

    move-object/from16 p17, p1

    move-object/from16 p18, v9

    move-object/from16 p19, v7

    move/from16 p20, v0

    move/from16 p21, p16

    move-object/from16 p22, v6

    move-object/from16 p23, v8

    move/from16 p24, v1

    move/from16 p25, v3

    invoke-virtual/range {p17 .. p25}, Le0/d;->b(Le0/i;Le0/i;IFLe0/i;Le0/i;II)V

    if-eqz p3, :cond_3c

    if-eqz v11, :cond_3c

    iget-object v0, v2, Lg0/d;->f:Lg0/d;

    if-eqz v0, :cond_3b

    invoke-virtual/range {p11 .. p11}, Lg0/d;->d()I

    move-result v11

    move-object/from16 v14, p7

    goto :goto_20

    :cond_3b
    move-object/from16 v14, p7

    const/4 v11, 0x0

    :goto_20
    if-eq v6, v14, :cond_3c

    const/4 v0, 0x5

    invoke-virtual {v10, v14, v8, v11, v0}, Le0/d;->f(Le0/i;Le0/i;II)V

    :cond_3c
    return-void

    :cond_3d
    move-object/from16 v14, p7

    move/from16 v4, v16

    const/4 v15, 0x5

    const/16 v19, 0x4

    const/16 v22, 0x1

    const/16 v23, 0x1

    :goto_21
    const/16 v24, 0x0

    :goto_22
    if-eqz v22, :cond_3e

    if-ne v7, v6, :cond_3e

    if-eq v3, v13, :cond_3e

    const/16 v22, 0x0

    const/16 v25, 0x0

    goto :goto_23

    :cond_3e
    move/from16 v25, v22

    const/16 v22, 0x1

    :goto_23
    if-eqz v23, :cond_40

    if-nez v21, :cond_3f

    if-nez p18, :cond_3f

    if-nez p20, :cond_3f

    if-ne v7, v5, :cond_3f

    if-ne v6, v14, :cond_3f

    const/4 v15, 0x0

    const/16 v22, 0x8

    const/16 v23, 0x8

    const/16 v26, 0x0

    goto :goto_24

    :cond_3f
    move/from16 v23, v4

    move/from16 v26, v22

    move/from16 v22, v15

    move/from16 v15, p3

    :goto_24
    invoke-virtual/range {p10 .. p10}, Lg0/d;->d()I

    move-result v4

    invoke-virtual/range {p11 .. p11}, Lg0/d;->d()I

    move-result v27

    move/from16 p2, v15

    const/4 v14, 0x3

    move-object v15, v1

    move-object/from16 v1, p1

    move-object v14, v2

    move-object v2, v9

    move/from16 p5, v11

    move-object v11, v3

    move-object v3, v7

    move/from16 p8, v12

    move-object v12, v5

    move/from16 v5, p16

    move-object/from16 p9, v6

    move-object v12, v7

    move-object v7, v8

    move-object/from16 p15, v13

    move-object v13, v8

    move/from16 v8, v27

    move-object/from16 v27, v13

    move-object v13, v9

    move/from16 v9, v23

    invoke-virtual/range {v1 .. v9}, Le0/d;->b(Le0/i;Le0/i;IFLe0/i;Le0/i;II)V

    move/from16 v1, p2

    move/from16 v4, v22

    move/from16 v22, v26

    goto :goto_25

    :cond_40
    move-object v14, v2

    move-object/from16 p9, v6

    move-object/from16 v27, v8

    move/from16 p5, v11

    move/from16 p8, v12

    move-object/from16 p15, v13

    move v4, v15

    move-object v15, v1

    move-object v11, v3

    move-object v12, v7

    move-object v13, v9

    move/from16 v1, p3

    :goto_25
    iget v0, v0, Lg0/e;->f0:I

    const/16 v2, 0x8

    if-ne v0, v2, :cond_43

    iget-object v0, v14, Lg0/d;->a:Ljava/util/HashSet;

    if-nez v0, :cond_41

    goto :goto_26

    :cond_41
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v0

    if-lez v0, :cond_42

    const/4 v0, 0x1

    goto :goto_27

    :cond_42
    :goto_26
    const/4 v0, 0x0

    :goto_27
    if-nez v0, :cond_43

    return-void

    :cond_43
    if-eqz v25, :cond_47

    if-eqz v1, :cond_45

    move-object/from16 v0, p9

    if-eq v12, v0, :cond_46

    if-nez v21, :cond_46

    instance-of v2, v11, Lg0/a;

    if-nez v2, :cond_44

    instance-of v2, v15, Lg0/a;

    if-eqz v2, :cond_46

    :cond_44
    move/from16 v4, v16

    goto :goto_28

    :cond_45
    move-object/from16 v0, p9

    :cond_46
    :goto_28
    invoke-virtual/range {p10 .. p10}, Lg0/d;->d()I

    move-result v2

    invoke-virtual {v10, v13, v12, v2, v4}, Le0/d;->f(Le0/i;Le0/i;II)V

    invoke-virtual/range {p11 .. p11}, Lg0/d;->d()I

    move-result v2

    neg-int v2, v2

    move-object/from16 v3, v27

    invoke-virtual {v10, v3, v0, v2, v4}, Le0/d;->g(Le0/i;Le0/i;II)V

    goto :goto_29

    :cond_47
    move-object/from16 v0, p9

    move-object/from16 v3, v27

    :goto_29
    if-eqz v1, :cond_48

    if-eqz p21, :cond_48

    instance-of v2, v11, Lg0/a;

    if-nez v2, :cond_48

    instance-of v2, v15, Lg0/a;

    if-nez v2, :cond_48

    move-object/from16 v2, p15

    if-eq v15, v2, :cond_49

    move/from16 v4, v16

    move v5, v4

    const/16 v20, 0x1

    goto :goto_2a

    :cond_48
    move-object/from16 v2, p15

    :cond_49
    move/from16 v5, v19

    move/from16 v20, v22

    :goto_2a
    if-eqz v20, :cond_56

    if-eqz v24, :cond_52

    if-eqz p20, :cond_4a

    if-eqz p4, :cond_52

    :cond_4a
    if-eq v11, v2, :cond_4c

    if-ne v15, v2, :cond_4b

    goto :goto_2b

    :cond_4b
    move/from16 v16, v5

    :cond_4c
    :goto_2b
    instance-of v6, v11, Lg0/g;

    if-nez v6, :cond_4d

    instance-of v6, v15, Lg0/g;

    if-eqz v6, :cond_4e

    :cond_4d
    const/16 v16, 0x5

    :cond_4e
    instance-of v6, v11, Lg0/a;

    if-nez v6, :cond_4f

    instance-of v6, v15, Lg0/a;

    if-eqz v6, :cond_50

    :cond_4f
    const/16 v16, 0x5

    :cond_50
    if-eqz p20, :cond_51

    const/4 v6, 0x5

    goto :goto_2c

    :cond_51
    move/from16 v6, v16

    :goto_2c
    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    :cond_52
    if-eqz v1, :cond_55

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-eqz p17, :cond_54

    if-nez p20, :cond_54

    if-eq v11, v2, :cond_53

    if-ne v15, v2, :cond_54

    :cond_53
    const/4 v11, 0x4

    goto :goto_2d

    :cond_54
    move v11, v4

    goto :goto_2d

    :cond_55
    move v11, v5

    :goto_2d
    invoke-virtual/range {p10 .. p10}, Lg0/d;->d()I

    move-result v2

    invoke-virtual {v10, v13, v12, v2, v11}, Le0/d;->e(Le0/i;Le0/i;II)V

    invoke-virtual/range {p11 .. p11}, Lg0/d;->d()I

    move-result v2

    neg-int v2, v2

    invoke-virtual {v10, v3, v0, v2, v11}, Le0/d;->e(Le0/i;Le0/i;II)V

    :cond_56
    if-eqz v1, :cond_58

    move-object/from16 v2, p6

    move-object v4, v12

    if-ne v2, v4, :cond_57

    invoke-virtual/range {p10 .. p10}, Lg0/d;->d()I

    move-result v5

    goto :goto_2e

    :cond_57
    const/4 v5, 0x0

    :goto_2e
    if-eq v4, v2, :cond_58

    const/4 v4, 0x5

    invoke-virtual {v10, v13, v2, v5, v4}, Le0/d;->f(Le0/i;Le0/i;II)V

    :cond_58
    if-eqz v1, :cond_5a

    if-eqz v21, :cond_5a

    if-nez p14, :cond_5a

    if-nez p8, :cond_5a

    if-eqz v21, :cond_59

    move/from16 v2, v17

    const/4 v4, 0x3

    if-ne v2, v4, :cond_59

    const/16 v2, 0x8

    const/4 v4, 0x0

    invoke-virtual {v10, v3, v13, v4, v2}, Le0/d;->f(Le0/i;Le0/i;II)V

    const/4 v11, 0x5

    goto :goto_31

    :cond_59
    const/4 v4, 0x0

    const/4 v2, 0x5

    invoke-virtual {v10, v3, v13, v4, v2}, Le0/d;->f(Le0/i;Le0/i;II)V

    goto :goto_30

    :cond_5a
    const/4 v2, 0x5

    goto :goto_30

    :cond_5b
    move-object/from16 v14, p11

    move-object v0, v6

    move-object v3, v8

    move/from16 p5, v11

    goto/16 :goto_10

    :goto_2f
    move/from16 v1, p3

    :goto_30
    move v11, v2

    :goto_31
    if-eqz v1, :cond_5d

    if-eqz p5, :cond_5d

    iget-object v1, v14, Lg0/d;->f:Lg0/d;

    if-eqz v1, :cond_5c

    invoke-virtual/range {p11 .. p11}, Lg0/d;->d()I

    move-result v1

    move-object/from16 v4, p7

    goto :goto_32

    :cond_5c
    move-object/from16 v4, p7

    const/4 v1, 0x0

    :goto_32
    if-eq v0, v4, :cond_5d

    invoke-virtual {v10, v4, v3, v1, v11}, Le0/d;->f(Le0/i;Le0/i;II)V

    :cond_5d
    return-void

    :cond_5e
    :goto_33
    move-object/from16 v2, p6

    move-object/from16 v4, p7

    move-object v3, v8

    move-object v13, v9

    move/from16 p5, v11

    move/from16 v1, v23

    const/4 v5, 0x3

    const/4 v6, 0x2

    if-ge v1, v6, :cond_63

    if-eqz p3, :cond_63

    if-eqz p5, :cond_63

    const/16 v1, 0x8

    const/4 v6, 0x0

    invoke-virtual {v10, v13, v2, v6, v1}, Le0/d;->f(Le0/i;Le0/i;II)V

    iget-object v0, v0, Lg0/e;->L:Lg0/d;

    if-nez p2, :cond_60

    iget-object v1, v0, Lg0/d;->f:Lg0/d;

    if-nez v1, :cond_5f

    goto :goto_34

    :cond_5f
    const/4 v11, 0x0

    goto :goto_35

    :cond_60
    :goto_34
    const/4 v11, 0x1

    :goto_35
    if-nez p2, :cond_62

    iget-object v0, v0, Lg0/d;->f:Lg0/d;

    if-eqz v0, :cond_62

    iget-object v0, v0, Lg0/d;->d:Lg0/e;

    iget v1, v0, Lg0/e;->V:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_61

    iget-object v0, v0, Lg0/e;->o0:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    if-ne v2, v5, :cond_61

    const/4 v1, 0x1

    aget v0, v0, v1

    if-ne v0, v5, :cond_61

    move v11, v1

    goto :goto_36

    :cond_61
    const/4 v11, 0x0

    :cond_62
    :goto_36
    if-eqz v11, :cond_63

    const/16 v0, 0x8

    const/4 v1, 0x0

    invoke-virtual {v10, v4, v3, v1, v0}, Le0/d;->f(Le0/i;Le0/i;II)V

    :cond_63
    return-void

    :cond_64
    const/4 v0, 0x0

    throw v0
.end method

.method public final e(Le0/d;)V
    .locals 1

    iget-object v0, p0, Lg0/e;->H:Lg0/d;

    invoke-virtual {p1, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    iget-object v0, p0, Lg0/e;->I:Lg0/d;

    invoke-virtual {p1, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    iget-object v0, p0, Lg0/e;->J:Lg0/d;

    invoke-virtual {p1, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    iget-object v0, p0, Lg0/e;->K:Lg0/d;

    invoke-virtual {p1, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    iget v0, p0, Lg0/e;->Z:I

    if-lez v0, :cond_0

    iget-object p0, p0, Lg0/e;->L:Lg0/d;

    invoke-virtual {p1, p0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    :cond_0
    return-void
.end method

.method public final f()V
    .locals 1

    iget-object v0, p0, Lg0/e;->d:Lh0/j;

    if-nez v0, :cond_0

    new-instance v0, Lh0/j;

    invoke-direct {v0, p0}, Lh0/j;-><init>(Lg0/e;)V

    iput-object v0, p0, Lg0/e;->d:Lh0/j;

    :cond_0
    iget-object v0, p0, Lg0/e;->e:Lh0/l;

    if-nez v0, :cond_1

    new-instance v0, Lh0/l;

    invoke-direct {v0, p0}, Lh0/l;-><init>(Lg0/e;)V

    iput-object v0, p0, Lg0/e;->e:Lh0/l;

    :cond_1
    return-void
.end method

.method public g(Lg0/c;)Lg0/d;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    new-instance p0, Ljava/lang/AssertionError;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0

    :pswitch_0
    iget-object p0, p0, Lg0/e;->N:Lg0/d;

    return-object p0

    :pswitch_1
    iget-object p0, p0, Lg0/e;->M:Lg0/d;

    return-object p0

    :pswitch_2
    iget-object p0, p0, Lg0/e;->O:Lg0/d;

    return-object p0

    :pswitch_3
    iget-object p0, p0, Lg0/e;->L:Lg0/d;

    return-object p0

    :pswitch_4
    iget-object p0, p0, Lg0/e;->K:Lg0/d;

    return-object p0

    :pswitch_5
    iget-object p0, p0, Lg0/e;->J:Lg0/d;

    return-object p0

    :pswitch_6
    iget-object p0, p0, Lg0/e;->I:Lg0/d;

    return-object p0

    :pswitch_7
    iget-object p0, p0, Lg0/e;->H:Lg0/d;

    return-object p0

    :pswitch_8
    const/4 p0, 0x0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final h(I)I
    .locals 2

    const/4 v0, 0x0

    iget-object p0, p0, Lg0/e;->o0:[I

    if-nez p1, :cond_0

    aget p0, p0, v0

    return p0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    aget p0, p0, v1

    return p0

    :cond_1
    return v0
.end method

.method public final i()I
    .locals 2

    iget v0, p0, Lg0/e;->f0:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget p0, p0, Lg0/e;->U:I

    return p0
.end method

.method public final j(I)Lg0/e;
    .locals 1

    if-nez p1, :cond_0

    iget-object p0, p0, Lg0/e;->J:Lg0/d;

    iget-object p1, p0, Lg0/d;->f:Lg0/d;

    if-eqz p1, :cond_1

    iget-object v0, p1, Lg0/d;->f:Lg0/d;

    if-ne v0, p0, :cond_1

    iget-object p0, p1, Lg0/d;->d:Lg0/e;

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    iget-object p0, p0, Lg0/e;->K:Lg0/d;

    iget-object p1, p0, Lg0/d;->f:Lg0/d;

    if-eqz p1, :cond_1

    iget-object v0, p1, Lg0/d;->f:Lg0/d;

    if-ne v0, p0, :cond_1

    iget-object p0, p1, Lg0/d;->d:Lg0/e;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public final k(I)Lg0/e;
    .locals 1

    if-nez p1, :cond_0

    iget-object p0, p0, Lg0/e;->H:Lg0/d;

    iget-object p1, p0, Lg0/d;->f:Lg0/d;

    if-eqz p1, :cond_1

    iget-object v0, p1, Lg0/d;->f:Lg0/d;

    if-ne v0, p0, :cond_1

    iget-object p0, p1, Lg0/d;->d:Lg0/e;

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    iget-object p0, p0, Lg0/e;->I:Lg0/d;

    iget-object p1, p0, Lg0/d;->f:Lg0/d;

    if-eqz p1, :cond_1

    iget-object v0, p1, Lg0/d;->f:Lg0/d;

    if-ne v0, p0, :cond_1

    iget-object p0, p1, Lg0/d;->d:Lg0/e;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public l(Ljava/lang/StringBuilder;)V
    .locals 12

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lg0/e;->j:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":{\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "    actualWidth:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lg0/e;->T:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "    actualHeight:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lg0/e;->U:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "    actualLeft:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lg0/e;->X:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "    actualTop:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lg0/e;->Y:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "left"

    iget-object v2, p0, Lg0/e;->H:Lg0/d;

    invoke-static {p1, v1, v2}, Lg0/e;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Lg0/d;)V

    const-string v1, "top"

    iget-object v2, p0, Lg0/e;->I:Lg0/d;

    invoke-static {p1, v1, v2}, Lg0/e;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Lg0/d;)V

    const-string v1, "right"

    iget-object v2, p0, Lg0/e;->J:Lg0/d;

    invoke-static {p1, v1, v2}, Lg0/e;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Lg0/d;)V

    const-string v1, "bottom"

    iget-object v2, p0, Lg0/e;->K:Lg0/d;

    invoke-static {p1, v1, v2}, Lg0/e;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Lg0/d;)V

    const-string v1, "baseline"

    iget-object v2, p0, Lg0/e;->L:Lg0/d;

    invoke-static {p1, v1, v2}, Lg0/e;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Lg0/d;)V

    const-string v1, "centerX"

    iget-object v2, p0, Lg0/e;->M:Lg0/d;

    invoke-static {p1, v1, v2}, Lg0/e;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Lg0/d;)V

    const-string v1, "centerY"

    iget-object v2, p0, Lg0/e;->N:Lg0/d;

    invoke-static {p1, v1, v2}, Lg0/e;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Lg0/d;)V

    const-string v2, "    width"

    iget v3, p0, Lg0/e;->T:I

    iget v4, p0, Lg0/e;->a0:I

    iget-object v9, p0, Lg0/e;->C:[I

    const/4 v10, 0x0

    aget v5, v9, v10

    iget v6, p0, Lg0/e;->u:I

    iget v7, p0, Lg0/e;->r:I

    iget v8, p0, Lg0/e;->w:F

    iget-object v11, p0, Lg0/e;->j0:[F

    aget v1, v11, v10

    move-object v1, p1

    invoke-static/range {v1 .. v8}, Lg0/e;->m(Ljava/lang/StringBuilder;Ljava/lang/String;IIIIIF)V

    const-string v2, "    height"

    iget v3, p0, Lg0/e;->U:I

    iget v4, p0, Lg0/e;->b0:I

    const/4 v1, 0x1

    aget v5, v9, v1

    iget v6, p0, Lg0/e;->x:I

    iget v7, p0, Lg0/e;->s:I

    iget v8, p0, Lg0/e;->z:F

    aget v1, v11, v1

    move-object v1, p1

    invoke-static/range {v1 .. v8}, Lg0/e;->m(Ljava/lang/StringBuilder;Ljava/lang/String;IIIIIF)V

    iget v1, p0, Lg0/e;->V:F

    iget v2, p0, Lg0/e;->W:I

    const/4 v3, 0x0

    cmpl-float v3, v1, v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    const-string v3, "    dimensionRatio"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " :  ["

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "],\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    iget v1, p0, Lg0/e;->c0:F

    const-string v2, "    horizontalBias"

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {p1, v2, v1, v3}, Lg0/e;->E(Ljava/lang/StringBuilder;Ljava/lang/String;FF)V

    const-string v1, "    verticalBias"

    iget v2, p0, Lg0/e;->d0:F

    invoke-static {p1, v1, v2, v3}, Lg0/e;->E(Ljava/lang/StringBuilder;Ljava/lang/String;FF)V

    const-string v1, "    horizontalChainStyle"

    iget v2, p0, Lg0/e;->h0:I

    invoke-static {v2, v10, v1, p1}, Lg0/e;->D(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string v1, "    verticalChainStyle"

    iget v0, p0, Lg0/e;->i0:I

    invoke-static {v0, v10, v1, p1}, Lg0/e;->D(IILjava/lang/String;Ljava/lang/StringBuilder;)V

    const-string v0, "  }"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public final o()I
    .locals 2

    iget v0, p0, Lg0/e;->f0:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget p0, p0, Lg0/e;->T:I

    return p0
.end method

.method public final p()I
    .locals 2

    iget-object v0, p0, Lg0/e;->S:Lg0/e;

    if-eqz v0, :cond_0

    instance-of v1, v0, Lg0/f;

    if-eqz v1, :cond_0

    check-cast v0, Lg0/f;

    iget v0, v0, Lg0/f;->w0:I

    iget p0, p0, Lg0/e;->X:I

    add-int/2addr v0, p0

    return v0

    :cond_0
    iget p0, p0, Lg0/e;->X:I

    return p0
.end method

.method public final q()I
    .locals 2

    iget-object v0, p0, Lg0/e;->S:Lg0/e;

    if-eqz v0, :cond_0

    instance-of v1, v0, Lg0/f;

    if-eqz v1, :cond_0

    check-cast v0, Lg0/f;

    iget v0, v0, Lg0/f;->x0:I

    iget p0, p0, Lg0/e;->Y:I

    add-int/2addr v0, p0

    return v0

    :cond_0
    iget p0, p0, Lg0/e;->Y:I

    return p0
.end method

.method public final r(I)Z
    .locals 4

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_3

    iget-object p1, p0, Lg0/e;->H:Lg0/d;

    iget-object p1, p1, Lg0/d;->f:Lg0/d;

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v2

    :goto_0
    iget-object p0, p0, Lg0/e;->J:Lg0/d;

    iget-object p0, p0, Lg0/d;->f:Lg0/d;

    if-eqz p0, :cond_1

    move p0, v1

    goto :goto_1

    :cond_1
    move p0, v2

    :goto_1
    add-int/2addr p1, p0

    if-ge p1, v0, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    return v1

    :cond_3
    iget-object p1, p0, Lg0/e;->I:Lg0/d;

    iget-object p1, p1, Lg0/d;->f:Lg0/d;

    if-eqz p1, :cond_4

    move p1, v1

    goto :goto_3

    :cond_4
    move p1, v2

    :goto_3
    iget-object v3, p0, Lg0/e;->K:Lg0/d;

    iget-object v3, v3, Lg0/d;->f:Lg0/d;

    if-eqz v3, :cond_5

    move v3, v1

    goto :goto_4

    :cond_5
    move v3, v2

    :goto_4
    add-int/2addr p1, v3

    iget-object p0, p0, Lg0/e;->L:Lg0/d;

    iget-object p0, p0, Lg0/d;->f:Lg0/d;

    if-eqz p0, :cond_6

    move p0, v1

    goto :goto_5

    :cond_6
    move p0, v2

    :goto_5
    add-int/2addr p1, p0

    if-ge p1, v0, :cond_7

    goto :goto_6

    :cond_7
    move v1, v2

    :goto_6
    return v1
.end method

.method public final s(II)Z
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_1

    iget-object p1, p0, Lg0/e;->H:Lg0/d;

    iget-object v2, p1, Lg0/d;->f:Lg0/d;

    if-eqz v2, :cond_3

    iget-boolean v2, v2, Lg0/d;->c:Z

    if-eqz v2, :cond_3

    iget-object p0, p0, Lg0/e;->J:Lg0/d;

    iget-object v2, p0, Lg0/d;->f:Lg0/d;

    if-eqz v2, :cond_3

    iget-boolean v3, v2, Lg0/d;->c:Z

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Lg0/d;->c()I

    move-result v2

    invoke-virtual {p0}, Lg0/d;->d()I

    move-result p0

    sub-int/2addr v2, p0

    iget-object p0, p1, Lg0/d;->f:Lg0/d;

    invoke-virtual {p0}, Lg0/d;->c()I

    move-result p0

    invoke-virtual {p1}, Lg0/d;->d()I

    move-result p1

    add-int/2addr p1, p0

    sub-int/2addr v2, p1

    if-lt v2, p2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    return v0

    :cond_1
    iget-object p1, p0, Lg0/e;->I:Lg0/d;

    iget-object v2, p1, Lg0/d;->f:Lg0/d;

    if-eqz v2, :cond_3

    iget-boolean v2, v2, Lg0/d;->c:Z

    if-eqz v2, :cond_3

    iget-object p0, p0, Lg0/e;->K:Lg0/d;

    iget-object v2, p0, Lg0/d;->f:Lg0/d;

    if-eqz v2, :cond_3

    iget-boolean v3, v2, Lg0/d;->c:Z

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Lg0/d;->c()I

    move-result v2

    invoke-virtual {p0}, Lg0/d;->d()I

    move-result p0

    sub-int/2addr v2, p0

    iget-object p0, p1, Lg0/d;->f:Lg0/d;

    invoke-virtual {p0}, Lg0/d;->c()I

    move-result p0

    invoke-virtual {p1}, Lg0/d;->d()I

    move-result p1

    add-int/2addr p1, p0

    sub-int/2addr v2, p1

    if-lt v2, p2, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    return v0

    :cond_3
    return v1
.end method

.method public final t(Lg0/c;Lg0/e;Lg0/c;II)V
    .locals 0

    invoke-virtual {p0, p1}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object p0

    invoke-virtual {p2, p3}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object p1

    invoke-virtual {p0, p1, p4, p5}, Lg0/d;->a(Lg0/d;II)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    const-string v0, ""

    invoke-static {v0}, Lcom/honeyspace/ui/common/parser/a;->o(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lg0/e;->g0:Ljava/lang/String;

    if-eqz v2, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "id: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lg0/e;->g0:Ljava/lang/String;

    const-string v3, " "

    invoke-static {v0, v2, v3}, Lcom/honeyspace/ui/common/parser/a;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lg0/e;->X:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lg0/e;->Y:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") - ("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lg0/e;->T:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " x "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lg0/e;->U:I

    const-string v0, ")"

    invoke-static {v1, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final u(I)Z
    .locals 2

    mul-int/lit8 p1, p1, 0x2

    iget-object p0, p0, Lg0/e;->P:[Lg0/d;

    aget-object v0, p0, p1

    iget-object v1, v0, Lg0/d;->f:Lg0/d;

    if-eqz v1, :cond_0

    iget-object v1, v1, Lg0/d;->f:Lg0/d;

    if-eq v1, v0, :cond_0

    const/4 v0, 0x1

    add-int/2addr p1, v0

    aget-object p0, p0, p1

    iget-object p1, p0, Lg0/d;->f:Lg0/d;

    if-eqz p1, :cond_0

    iget-object p1, p1, Lg0/d;->f:Lg0/d;

    if-ne p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final v()Z
    .locals 2

    iget-object v0, p0, Lg0/e;->H:Lg0/d;

    iget-object v1, v0, Lg0/d;->f:Lg0/d;

    if-eqz v1, :cond_0

    iget-object v1, v1, Lg0/d;->f:Lg0/d;

    if-eq v1, v0, :cond_1

    :cond_0
    iget-object p0, p0, Lg0/e;->J:Lg0/d;

    iget-object v0, p0, Lg0/d;->f:Lg0/d;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lg0/d;->f:Lg0/d;

    if-ne v0, p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public final w()Z
    .locals 2

    iget-object v0, p0, Lg0/e;->I:Lg0/d;

    iget-object v1, v0, Lg0/d;->f:Lg0/d;

    if-eqz v1, :cond_0

    iget-object v1, v1, Lg0/d;->f:Lg0/d;

    if-eq v1, v0, :cond_1

    :cond_0
    iget-object p0, p0, Lg0/e;->K:Lg0/d;

    iget-object v0, p0, Lg0/d;->f:Lg0/d;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lg0/d;->f:Lg0/d;

    if-ne v0, p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public final x()Z
    .locals 1

    iget-boolean v0, p0, Lg0/e;->g:Z

    if-eqz v0, :cond_0

    iget p0, p0, Lg0/e;->f0:I

    const/16 v0, 0x8

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public y()Z
    .locals 1

    iget-boolean v0, p0, Lg0/e;->k:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lg0/e;->H:Lg0/d;

    iget-boolean v0, v0, Lg0/d;->c:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lg0/e;->J:Lg0/d;

    iget-boolean p0, p0, Lg0/d;->c:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public z()Z
    .locals 1

    iget-boolean v0, p0, Lg0/e;->l:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lg0/e;->I:Lg0/d;

    iget-boolean v0, v0, Lg0/d;->c:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lg0/e;->K:Lg0/d;

    iget-boolean p0, p0, Lg0/d;->c:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
