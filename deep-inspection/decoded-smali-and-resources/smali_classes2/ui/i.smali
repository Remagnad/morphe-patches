.class public final Lui/i;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public b:I

.field public final c:I

.field public d:I

.field public e:Ljava/lang/String;

.field public f:I

.field public g:Ljava/lang/String;

.field public h:I

.field public i:I

.field public j:Ljava/lang/String;


# direct methods
.method public constructor <init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V
    .locals 1

    const-string v0, "componentName"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lui/i;->a:I

    .line 3
    iput p2, p0, Lui/i;->b:I

    .line 4
    iput p3, p0, Lui/i;->c:I

    .line 5
    iput p4, p0, Lui/i;->d:I

    .line 6
    iput-object p5, p0, Lui/i;->e:Ljava/lang/String;

    .line 7
    iput p6, p0, Lui/i;->f:I

    .line 8
    iput-object p7, p0, Lui/i;->g:Ljava/lang/String;

    .line 9
    iput p8, p0, Lui/i;->h:I

    .line 10
    iput p9, p0, Lui/i;->i:I

    .line 11
    iput-object p10, p0, Lui/i;->j:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(IIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;I)V
    .locals 14

    move/from16 v0, p10

    and-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, p1

    :goto_0
    and-int/lit8 v1, v0, 0x2

    const/4 v3, -0x1

    if-eqz v1, :cond_1

    move v5, v3

    goto :goto_1

    :cond_1
    move v5, v2

    :goto_1
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_2

    move v7, v3

    goto :goto_2

    :cond_2
    move/from16 v7, p3

    :goto_2
    and-int/lit8 v1, v0, 0x10

    const-string v6, ""

    if-eqz v1, :cond_3

    move-object v8, v6

    goto :goto_3

    :cond_3
    move-object/from16 v8, p4

    :goto_3
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_4

    move v9, v3

    goto :goto_4

    :cond_4
    move/from16 v9, p5

    :goto_4
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_5

    move-object v10, v6

    goto :goto_5

    :cond_5
    move-object/from16 v10, p6

    :goto_5
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_6

    move v11, v2

    goto :goto_6

    :cond_6
    move/from16 v11, p7

    :goto_6
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_7

    move v12, v2

    goto :goto_7

    :cond_7
    move/from16 v12, p8

    :goto_7
    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    move-object v13, v0

    goto :goto_8

    :cond_8
    move-object/from16 v13, p9

    :goto_8
    move-object v3, p0

    move/from16 v6, p2

    .line 12
    invoke-direct/range {v3 .. v13}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V

    return-void
.end method

.method public static a(Lui/i;)Lui/i;
    .locals 11

    iget v1, p0, Lui/i;->a:I

    iget v2, p0, Lui/i;->b:I

    iget v3, p0, Lui/i;->c:I

    iget v4, p0, Lui/i;->d:I

    iget-object v5, p0, Lui/i;->e:Ljava/lang/String;

    iget v6, p0, Lui/i;->f:I

    iget-object v7, p0, Lui/i;->g:Ljava/lang/String;

    iget v8, p0, Lui/i;->h:I

    iget v9, p0, Lui/i;->i:I

    iget-object v10, p0, Lui/i;->j:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p0, "componentName"

    invoke-static {v5, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "label"

    invoke-static {v7, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lui/i;

    move-object v0, p0

    invoke-direct/range {v0 .. v10}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lui/i;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lui/i;->f:I

    return p0
.end method

.method public final d(I)V
    .locals 0

    iput p1, p0, Lui/i;->d:I

    return-void
.end method

.method public final e(I)V
    .locals 0

    iput p1, p0, Lui/i;->f:I

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lui/i;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lui/i;

    iget v1, p0, Lui/i;->a:I

    iget v3, p1, Lui/i;->a:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lui/i;->b:I

    iget v3, p1, Lui/i;->b:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lui/i;->c:I

    iget v3, p1, Lui/i;->c:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lui/i;->d:I

    iget v3, p1, Lui/i;->d:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lui/i;->e:Ljava/lang/String;

    iget-object v3, p1, Lui/i;->e:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lui/i;->f:I

    iget v3, p1, Lui/i;->f:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lui/i;->g:Ljava/lang/String;

    iget-object v3, p1, Lui/i;->g:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget v1, p0, Lui/i;->h:I

    iget v3, p1, Lui/i;->h:I

    if-eq v1, v3, :cond_9

    return v2

    :cond_9
    iget v1, p0, Lui/i;->i:I

    iget v3, p1, Lui/i;->i:I

    if-eq v1, v3, :cond_a

    return v2

    :cond_a
    iget-object p0, p0, Lui/i;->j:Ljava/lang/String;

    iget-object p1, p1, Lui/i;->j:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    return v2

    :cond_b
    return v0
.end method

.method public final hashCode()I
    .locals 3

    iget v0, p0, Lui/i;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lui/i;->b:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lui/i;->c:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lui/i;->d:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lui/i;->e:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget v1, p0, Lui/i;->f:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lui/i;->g:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget v1, p0, Lui/i;->h:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lui/i;->i:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object p0, p0, Lui/i;->j:Ljava/lang/String;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    :goto_0
    add-int/2addr v0, p0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 12

    iget v0, p0, Lui/i;->a:I

    iget v1, p0, Lui/i;->b:I

    iget v2, p0, Lui/i;->d:I

    iget-object v3, p0, Lui/i;->e:Ljava/lang/String;

    iget v4, p0, Lui/i;->f:I

    iget-object v5, p0, Lui/i;->g:Ljava/lang/String;

    iget v6, p0, Lui/i;->h:I

    iget v7, p0, Lui/i;->i:I

    iget-object v8, p0, Lui/i;->j:Ljava/lang/String;

    const-string v9, "ItemData(id="

    const-string v10, ", containerId="

    const-string v11, ", type="

    invoke-static {v9, v0, v10, v1, v11}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Lui/i;->c:I

    const-string v1, ", pos="

    const-string v9, ", componentName="

    invoke-static {v0, p0, v1, v2, v9}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string p0, ", userId="

    const-string v1, ", label="

    invoke-static {v0, v3, p0, v4, v1}, Lcom/honeyspace/ui/common/parser/a;->x(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    const-string p0, ", colorIndex="

    const-string v1, ", options="

    invoke-static {v0, v5, p0, v6, v1}, Lcom/honeyspace/ui/common/parser/a;->x(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", intent="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
