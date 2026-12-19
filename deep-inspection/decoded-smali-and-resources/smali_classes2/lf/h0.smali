.class public final Llf/h0;
.super Llf/i0;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/WidgetItem;


# instance fields
.field public final m:I

.field public final n:I

.field public final o:Ljava/lang/String;

.field public p:I

.field public q:I

.field public r:I

.field public s:I

.field public t:I

.field public final u:Landroid/os/UserHandle;

.field public final v:I

.field public final w:Llf/h0;

.field public x:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/String;IIIIILandroid/os/UserHandle;)V
    .locals 12

    .line 1
    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v11

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    .line 2
    invoke-direct/range {v1 .. v11}, Llf/h0;-><init>(IILjava/lang/String;IIIIILandroid/os/UserHandle;I)V

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;IIIIILandroid/os/UserHandle;I)V
    .locals 1

    const-string v0, "component"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "user"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-direct {p0}, Llf/i0;-><init>()V

    .line 4
    iput p1, p0, Llf/h0;->m:I

    .line 5
    iput p2, p0, Llf/h0;->n:I

    .line 6
    iput-object p3, p0, Llf/h0;->o:Ljava/lang/String;

    .line 7
    iput p4, p0, Llf/h0;->p:I

    .line 8
    iput p5, p0, Llf/h0;->q:I

    .line 9
    iput p6, p0, Llf/h0;->r:I

    .line 10
    iput p7, p0, Llf/h0;->s:I

    .line 11
    iput p8, p0, Llf/h0;->t:I

    .line 12
    iput-object p9, p0, Llf/h0;->u:Landroid/os/UserHandle;

    .line 13
    iput p10, p0, Llf/h0;->v:I

    .line 14
    iput-object p0, p0, Llf/h0;->w:Llf/h0;

    const-string p1, ""

    .line 15
    iput-object p1, p0, Llf/h0;->x:Ljava/lang/String;

    return-void
.end method

.method public static i(Llf/h0;III)Llf/h0;
    .locals 15

    move-object v0, p0

    move/from16 v1, p3

    and-int/lit8 v2, v1, 0x1

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget v2, v0, Llf/h0;->m:I

    move v5, v2

    goto :goto_0

    :cond_0
    move v5, v3

    :goto_0
    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_1

    iget v2, v0, Llf/h0;->n:I

    move v6, v2

    goto :goto_1

    :cond_1
    move v6, v3

    :goto_1
    and-int/lit8 v2, v1, 0x4

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    iget-object v2, v0, Llf/h0;->o:Ljava/lang/String;

    move-object v7, v2

    goto :goto_2

    :cond_2
    move-object v7, v4

    :goto_2
    and-int/lit8 v2, v1, 0x8

    if-eqz v2, :cond_3

    iget v2, v0, Llf/h0;->p:I

    move v8, v2

    goto :goto_3

    :cond_3
    move/from16 v8, p1

    :goto_3
    and-int/lit8 v2, v1, 0x10

    if-eqz v2, :cond_4

    iget v2, v0, Llf/h0;->q:I

    move v9, v2

    goto :goto_4

    :cond_4
    move/from16 v9, p2

    :goto_4
    and-int/lit8 v2, v1, 0x20

    if-eqz v2, :cond_5

    iget v2, v0, Llf/h0;->r:I

    move v10, v2

    goto :goto_5

    :cond_5
    move v10, v3

    :goto_5
    and-int/lit8 v2, v1, 0x40

    if-eqz v2, :cond_6

    iget v2, v0, Llf/h0;->s:I

    move v11, v2

    goto :goto_6

    :cond_6
    move v11, v3

    :goto_6
    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_7

    iget v2, v0, Llf/h0;->t:I

    move v12, v2

    goto :goto_7

    :cond_7
    move v12, v3

    :goto_7
    and-int/lit16 v2, v1, 0x100

    if-eqz v2, :cond_8

    iget-object v2, v0, Llf/h0;->u:Landroid/os/UserHandle;

    move-object v13, v2

    goto :goto_8

    :cond_8
    move-object v13, v4

    :goto_8
    and-int/lit16 v1, v1, 0x200

    if-eqz v1, :cond_9

    iget v3, v0, Llf/h0;->v:I

    :cond_9
    move v14, v3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "component"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "user"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Llf/h0;

    move-object v4, v0

    invoke-direct/range {v4 .. v14}, Llf/h0;-><init>(IILjava/lang/String;IIIIILandroid/os/UserHandle;I)V

    return-object v0
.end method


# virtual methods
.method public final c()I
    .locals 0

    iget p0, p0, Llf/h0;->r:I

    return p0
.end method

.method public final d()I
    .locals 0

    iget p0, p0, Llf/h0;->s:I

    return p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Llf/h0;->t:I

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Llf/h0;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Llf/h0;

    .line 1
    iget v1, p1, Llf/h0;->m:I

    .line 2
    iget v3, p0, Llf/h0;->m:I

    if-eq v3, v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Llf/h0;->n:I

    iget v3, p1, Llf/h0;->n:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Llf/h0;->o:Ljava/lang/String;

    iget-object v3, p1, Llf/h0;->o:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    .line 3
    :cond_4
    iget v1, p0, Llf/h0;->p:I

    iget v3, p1, Llf/h0;->p:I

    if-eq v1, v3, :cond_5

    return v2

    .line 4
    :cond_5
    iget v1, p0, Llf/h0;->q:I

    iget v3, p1, Llf/h0;->q:I

    if-eq v1, v3, :cond_6

    return v2

    .line 5
    :cond_6
    iget v1, p0, Llf/h0;->r:I

    iget v3, p1, Llf/h0;->r:I

    if-eq v1, v3, :cond_7

    return v2

    .line 6
    :cond_7
    iget v1, p0, Llf/h0;->s:I

    iget v3, p1, Llf/h0;->s:I

    if-eq v1, v3, :cond_8

    return v2

    .line 7
    :cond_8
    iget v1, p0, Llf/h0;->t:I

    iget v3, p1, Llf/h0;->t:I

    if-eq v1, v3, :cond_9

    return v2

    .line 8
    :cond_9
    iget-object v1, p0, Llf/h0;->u:Landroid/os/UserHandle;

    iget-object v3, p1, Llf/h0;->u:Landroid/os/UserHandle;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v2

    :cond_a
    iget p0, p0, Llf/h0;->v:I

    iget p1, p1, Llf/h0;->v:I

    if-eq p0, p1, :cond_b

    return v2

    :cond_b
    return v0
.end method

.method public final equals(Ljava/lang/String;Landroid/os/UserHandle;)Z
    .locals 1

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "user"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    invoke-static {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/WidgetItem$DefaultImpls;->equals(Lcom/honeyspace/sdk/source/entity/WidgetItem;Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0

    return p0
.end method

.method public final f(I)V
    .locals 0

    iput p1, p0, Llf/h0;->r:I

    return-void
.end method

.method public final g(I)V
    .locals 0

    iput p1, p0, Llf/h0;->s:I

    return-void
.end method

.method public final getAppWidgetId()I
    .locals 0

    iget p0, p0, Llf/h0;->n:I

    return p0
.end method

.method public final getComponent()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Llf/h0;->o:Ljava/lang/String;

    return-object p0
.end method

.method public final getId()I
    .locals 0

    iget p0, p0, Llf/h0;->m:I

    return p0
.end method

.method public final getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Llf/h0;->w:Llf/h0;

    return-object p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Llf/h0;->x:Ljava/lang/String;

    return-object p0
.end method

.method public final getRestored()I
    .locals 0

    iget p0, p0, Llf/h0;->v:I

    return p0
.end method

.method public final getSpanX()I
    .locals 0

    iget p0, p0, Llf/h0;->p:I

    return p0
.end method

.method public final getSpanY()I
    .locals 0

    iget p0, p0, Llf/h0;->q:I

    return p0
.end method

.method public final getUser()Landroid/os/UserHandle;
    .locals 0

    iget-object p0, p0, Llf/h0;->u:Landroid/os/UserHandle;

    return-object p0
.end method

.method public final getWidgetId()I
    .locals 0

    iget p0, p0, Llf/h0;->n:I

    return p0
.end method

.method public final getWidgetSpanX()I
    .locals 0

    iget p0, p0, Llf/h0;->p:I

    return p0
.end method

.method public final getWidgetSpanY()I
    .locals 0

    iget p0, p0, Llf/h0;->q:I

    return p0
.end method

.method public final h(I)V
    .locals 0

    iput p1, p0, Llf/h0;->t:I

    return-void
.end method

.method public final hashCode()I
    .locals 3

    iget v0, p0, Llf/h0;->m:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Llf/h0;->n:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Llf/h0;->o:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget v1, p0, Llf/h0;->p:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Llf/h0;->q:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Llf/h0;->r:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Llf/h0;->s:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Llf/h0;->t:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Llf/h0;->u:Landroid/os/UserHandle;

    invoke-virtual {v1}, Landroid/os/UserHandle;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget p0, p0, Llf/h0;->v:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public final isWidgetItem()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final setLabel(Ljava/lang/String;)V
    .locals 1

    const-string v0, "label"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Llf/h0;->x:Ljava/lang/String;

    return-void
.end method

.method public final setSpanX(I)V
    .locals 0

    iput p1, p0, Llf/h0;->p:I

    return-void
.end method

.method public final setSpanY(I)V
    .locals 0

    iput p1, p0, Llf/h0;->q:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 9

    iget v0, p0, Llf/h0;->p:I

    iget v1, p0, Llf/h0;->q:I

    iget v2, p0, Llf/h0;->r:I

    iget v3, p0, Llf/h0;->s:I

    iget v4, p0, Llf/h0;->t:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Widget(id="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v6, p0, Llf/h0;->m:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", appWidgetId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Llf/h0;->n:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", component="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Llf/h0;->o:Ljava/lang/String;

    const-string v7, ", spanX="

    const-string v8, ", spanY="

    invoke-static {v5, v6, v7, v0, v8}, Lcom/honeyspace/ui/common/parser/a;->x(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    const-string v0, ", pageId="

    const-string v6, ", x="

    invoke-static {v5, v1, v0, v2, v6}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v0, ", y="

    const-string v1, ", user="

    invoke-static {v5, v3, v0, v4, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Llf/h0;->u:Landroid/os/UserHandle;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", restored="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Llf/h0;->v:I

    const-string v0, ")"

    invoke-static {v5, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
