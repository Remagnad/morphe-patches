.class public final Llf/g0;
.super Llf/i0;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/StackedWidgetItem;


# instance fields
.field public final m:I

.field public n:I

.field public o:I

.field public p:I

.field public q:I

.field public r:I

.field public s:Ljava/lang/String;

.field public t:I

.field public u:I

.field public final v:I

.field public final w:Llf/g0;

.field public x:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(IIIIIIII)V
    .locals 13

    move/from16 v0, p8

    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move-object v9, v1

    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_1

    const/4 v1, -0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    move v10, v1

    const/4 v11, 0x0

    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_2

    .line 1
    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v0

    move v12, v0

    goto :goto_2

    :cond_2
    move/from16 v12, p7

    :goto_2
    move-object v2, p0

    move v3, p1

    move v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    .line 2
    invoke-direct/range {v2 .. v12}, Llf/g0;-><init>(IIIIIILjava/lang/String;III)V

    return-void
.end method

.method public constructor <init>(IIIIIILjava/lang/String;III)V
    .locals 1

    const-string v0, "component"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-direct {p0}, Llf/i0;-><init>()V

    .line 4
    iput p1, p0, Llf/g0;->m:I

    .line 5
    iput p2, p0, Llf/g0;->n:I

    .line 6
    iput p3, p0, Llf/g0;->o:I

    .line 7
    iput p4, p0, Llf/g0;->p:I

    .line 8
    iput p5, p0, Llf/g0;->q:I

    .line 9
    iput p6, p0, Llf/g0;->r:I

    .line 10
    iput-object p7, p0, Llf/g0;->s:Ljava/lang/String;

    .line 11
    iput p8, p0, Llf/g0;->t:I

    .line 12
    iput p9, p0, Llf/g0;->u:I

    .line 13
    iput p10, p0, Llf/g0;->v:I

    .line 14
    iput-object p0, p0, Llf/g0;->w:Llf/g0;

    const-string p1, ""

    .line 15
    iput-object p1, p0, Llf/g0;->x:Ljava/lang/String;

    return-void
.end method

.method public static i(Llf/g0;III)Llf/g0;
    .locals 15

    move-object v0, p0

    move/from16 v1, p3

    and-int/lit8 v2, v1, 0x1

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget v2, v0, Llf/g0;->m:I

    move v5, v2

    goto :goto_0

    :cond_0
    move v5, v3

    :goto_0
    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_1

    iget v2, v0, Llf/g0;->n:I

    move v6, v2

    goto :goto_1

    :cond_1
    move/from16 v6, p1

    :goto_1
    and-int/lit8 v2, v1, 0x4

    if-eqz v2, :cond_2

    iget v2, v0, Llf/g0;->o:I

    move v7, v2

    goto :goto_2

    :cond_2
    move/from16 v7, p2

    :goto_2
    and-int/lit8 v2, v1, 0x8

    if-eqz v2, :cond_3

    iget v2, v0, Llf/g0;->p:I

    move v8, v2

    goto :goto_3

    :cond_3
    move v8, v3

    :goto_3
    and-int/lit8 v2, v1, 0x10

    if-eqz v2, :cond_4

    iget v2, v0, Llf/g0;->q:I

    move v9, v2

    goto :goto_4

    :cond_4
    move v9, v3

    :goto_4
    and-int/lit8 v2, v1, 0x20

    if-eqz v2, :cond_5

    iget v2, v0, Llf/g0;->r:I

    move v10, v2

    goto :goto_5

    :cond_5
    move v10, v3

    :goto_5
    and-int/lit8 v2, v1, 0x40

    if-eqz v2, :cond_6

    iget-object v2, v0, Llf/g0;->s:Ljava/lang/String;

    goto :goto_6

    :cond_6
    const/4 v2, 0x0

    :goto_6
    move-object v11, v2

    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_7

    iget v2, v0, Llf/g0;->t:I

    move v12, v2

    goto :goto_7

    :cond_7
    move v12, v3

    :goto_7
    and-int/lit16 v2, v1, 0x100

    if-eqz v2, :cond_8

    iget v2, v0, Llf/g0;->u:I

    move v13, v2

    goto :goto_8

    :cond_8
    move v13, v3

    :goto_8
    and-int/lit16 v1, v1, 0x200

    if-eqz v1, :cond_9

    iget v3, v0, Llf/g0;->v:I

    :cond_9
    move v14, v3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "component"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Llf/g0;

    move-object v4, v0

    invoke-direct/range {v4 .. v14}, Llf/g0;-><init>(IIIIIILjava/lang/String;III)V

    return-object v0
.end method


# virtual methods
.method public final c()I
    .locals 0

    iget p0, p0, Llf/g0;->p:I

    return p0
.end method

.method public final d()I
    .locals 0

    iget p0, p0, Llf/g0;->q:I

    return p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Llf/g0;->r:I

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Llf/g0;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Llf/g0;

    iget v1, p1, Llf/g0;->m:I

    iget v3, p0, Llf/g0;->m:I

    if-eq v3, v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Llf/g0;->n:I

    iget v3, p1, Llf/g0;->n:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Llf/g0;->o:I

    iget v3, p1, Llf/g0;->o:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Llf/g0;->p:I

    iget v3, p1, Llf/g0;->p:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Llf/g0;->q:I

    iget v3, p1, Llf/g0;->q:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget v1, p0, Llf/g0;->r:I

    iget v3, p1, Llf/g0;->r:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Llf/g0;->s:Ljava/lang/String;

    iget-object v3, p1, Llf/g0;->s:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget v1, p0, Llf/g0;->t:I

    iget v3, p1, Llf/g0;->t:I

    if-eq v1, v3, :cond_9

    return v2

    :cond_9
    iget v1, p0, Llf/g0;->u:I

    iget v3, p1, Llf/g0;->u:I

    if-eq v1, v3, :cond_a

    return v2

    :cond_a
    iget p0, p0, Llf/g0;->v:I

    iget p1, p1, Llf/g0;->v:I

    if-eq p0, p1, :cond_b

    return v2

    :cond_b
    return v0
.end method

.method public final f(I)V
    .locals 0

    iput p1, p0, Llf/g0;->p:I

    return-void
.end method

.method public final g(I)V
    .locals 0

    iput p1, p0, Llf/g0;->q:I

    return-void
.end method

.method public final getComponent()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Llf/g0;->s:Ljava/lang/String;

    return-object p0
.end method

.method public final getCurrentPage()I
    .locals 0

    iget p0, p0, Llf/g0;->u:I

    return p0
.end method

.method public final getCurrentPageWidgetId()I
    .locals 0

    iget p0, p0, Llf/g0;->t:I

    return p0
.end method

.method public final getId()I
    .locals 0

    iget p0, p0, Llf/g0;->m:I

    return p0
.end method

.method public final getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Llf/g0;->w:Llf/g0;

    return-object p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Llf/g0;->x:Ljava/lang/String;

    return-object p0
.end method

.method public final getRestored()I
    .locals 0

    iget p0, p0, Llf/g0;->v:I

    return p0
.end method

.method public final getSpanX()I
    .locals 0

    iget p0, p0, Llf/g0;->n:I

    return p0
.end method

.method public final getSpanY()I
    .locals 0

    iget p0, p0, Llf/g0;->o:I

    return p0
.end method

.method public final getWidgetId()I
    .locals 0

    iget p0, p0, Llf/g0;->t:I

    return p0
.end method

.method public final getWidgetSpanX()I
    .locals 0

    iget p0, p0, Llf/g0;->n:I

    return p0
.end method

.method public final getWidgetSpanY()I
    .locals 0

    iget p0, p0, Llf/g0;->o:I

    return p0
.end method

.method public final h(I)V
    .locals 0

    iput p1, p0, Llf/g0;->r:I

    return-void
.end method

.method public final hashCode()I
    .locals 3

    iget v0, p0, Llf/g0;->m:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Llf/g0;->n:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Llf/g0;->o:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Llf/g0;->p:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Llf/g0;->q:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Llf/g0;->r:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Llf/g0;->s:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget v1, p0, Llf/g0;->t:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Llf/g0;->u:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget p0, p0, Llf/g0;->v:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final isStackedWidgetItem()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final setComponent(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Llf/g0;->s:Ljava/lang/String;

    return-void
.end method

.method public final setCurrentPage(I)V
    .locals 0

    iput p1, p0, Llf/g0;->u:I

    return-void
.end method

.method public final setCurrentPageWidgetId(I)V
    .locals 0

    iput p1, p0, Llf/g0;->t:I

    return-void
.end method

.method public final setLabel(Ljava/lang/String;)V
    .locals 1

    const-string v0, "label"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Llf/g0;->x:Ljava/lang/String;

    return-void
.end method

.method public final setSpanX(I)V
    .locals 0

    iput p1, p0, Llf/g0;->n:I

    return-void
.end method

.method public final setSpanY(I)V
    .locals 0

    iput p1, p0, Llf/g0;->o:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 12

    iget v0, p0, Llf/g0;->n:I

    iget v1, p0, Llf/g0;->o:I

    iget v2, p0, Llf/g0;->p:I

    iget v3, p0, Llf/g0;->q:I

    iget v4, p0, Llf/g0;->r:I

    iget-object v5, p0, Llf/g0;->s:Ljava/lang/String;

    iget v6, p0, Llf/g0;->t:I

    iget v7, p0, Llf/g0;->u:I

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "StackedWidget(id="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v9, p0, Llf/g0;->m:I

    const-string v10, ", spanX="

    const-string v11, ", spanY="

    invoke-static {v8, v9, v10, v0, v11}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v0, ", pageId="

    const-string v9, ", x="

    invoke-static {v8, v1, v0, v2, v9}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v0, ", y="

    const-string v1, ", component="

    invoke-static {v8, v3, v0, v4, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v0, ", currentPageWidgetId="

    const-string v1, ", currentPage="

    invoke-static {v8, v5, v0, v6, v1}, Lcom/honeyspace/ui/common/parser/a;->x(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", restored="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Llf/g0;->v:I

    const-string v0, ")"

    invoke-static {v8, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
