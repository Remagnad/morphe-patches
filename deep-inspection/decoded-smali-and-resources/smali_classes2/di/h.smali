.class public final Ldi/h;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public b:Ljava/lang/String;

.field public c:I

.field public d:I

.field public e:Ljava/lang/String;

.field public f:I

.field public g:Ljava/lang/String;

.field public h:I

.field public i:Ljava/lang/String;

.field public j:I

.field public k:I


# direct methods
.method public constructor <init>(ILjava/lang/String;IILjava/lang/String;IILjava/lang/String;III)V
    .locals 4

    and-int/lit8 v0, p11, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move p1, v1

    :cond_0
    and-int/lit8 v0, p11, 0x2

    const-string v2, ""

    if-eqz v0, :cond_1

    move-object p2, v2

    :cond_1
    and-int/lit8 v0, p11, 0x4

    if-eqz v0, :cond_2

    move p3, v1

    :cond_2
    and-int/lit8 v0, p11, 0x8

    if-eqz v0, :cond_3

    move p4, v1

    :cond_3
    and-int/lit8 v0, p11, 0x10

    if-eqz v0, :cond_4

    move-object p5, v2

    :cond_4
    and-int/lit8 v0, p11, 0x20

    if-eqz v0, :cond_5

    move p6, v1

    :cond_5
    and-int/lit8 v0, p11, 0x40

    if-eqz v0, :cond_6

    move-object v0, v2

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    :goto_0
    and-int/lit16 v3, p11, 0x80

    if-eqz v3, :cond_7

    const/4 p7, -0x1

    :cond_7
    and-int/lit16 v3, p11, 0x100

    if-eqz v3, :cond_8

    move-object p8, v2

    :cond_8
    and-int/lit16 v2, p11, 0x200

    if-eqz v2, :cond_9

    move p9, v1

    :cond_9
    and-int/lit16 p11, p11, 0x400

    if-eqz p11, :cond_a

    move p10, v1

    :cond_a
    const-string p11, "info"

    invoke-static {p2, p11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p11, "componentName"

    invoke-static {p5, p11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p11, "infoArray"

    invoke-static {v0, p11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p11, "intent"

    invoke-static {p8, p11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ldi/h;->a:I

    iput-object p2, p0, Ldi/h;->b:Ljava/lang/String;

    iput p3, p0, Ldi/h;->c:I

    iput p4, p0, Ldi/h;->d:I

    iput-object p5, p0, Ldi/h;->e:Ljava/lang/String;

    iput p6, p0, Ldi/h;->f:I

    iput-object v0, p0, Ldi/h;->g:Ljava/lang/String;

    iput p7, p0, Ldi/h;->h:I

    iput-object p8, p0, Ldi/h;->i:Ljava/lang/String;

    iput p9, p0, Ldi/h;->j:I

    iput p10, p0, Ldi/h;->k:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Ldi/h;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Ldi/h;

    iget v1, p0, Ldi/h;->a:I

    iget v3, p1, Ldi/h;->a:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Ldi/h;->b:Ljava/lang/String;

    iget-object v3, p1, Ldi/h;->b:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Ldi/h;->c:I

    iget v3, p1, Ldi/h;->c:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Ldi/h;->d:I

    iget v3, p1, Ldi/h;->d:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Ldi/h;->e:Ljava/lang/String;

    iget-object v3, p1, Ldi/h;->e:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget v1, p0, Ldi/h;->f:I

    iget v3, p1, Ldi/h;->f:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Ldi/h;->g:Ljava/lang/String;

    iget-object v3, p1, Ldi/h;->g:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget v1, p0, Ldi/h;->h:I

    iget v3, p1, Ldi/h;->h:I

    if-eq v1, v3, :cond_9

    return v2

    :cond_9
    iget-object v1, p0, Ldi/h;->i:Ljava/lang/String;

    iget-object v3, p1, Ldi/h;->i:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    return v2

    :cond_a
    iget v1, p0, Ldi/h;->j:I

    iget v3, p1, Ldi/h;->j:I

    if-eq v1, v3, :cond_b

    return v2

    :cond_b
    iget p0, p0, Ldi/h;->k:I

    iget p1, p1, Ldi/h;->k:I

    if-eq p0, p1, :cond_c

    return v2

    :cond_c
    return v0
.end method

.method public final hashCode()I
    .locals 3

    iget v0, p0, Ldi/h;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Ldi/h;->b:Ljava/lang/String;

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget v1, p0, Ldi/h;->c:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Ldi/h;->d:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Ldi/h;->e:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget v1, p0, Ldi/h;->f:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Ldi/h;->g:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget v1, p0, Ldi/h;->h:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Ldi/h;->i:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget v1, p0, Ldi/h;->j:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget p0, p0, Ldi/h;->k:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 13

    iget v0, p0, Ldi/h;->a:I

    iget-object v1, p0, Ldi/h;->b:Ljava/lang/String;

    iget v2, p0, Ldi/h;->c:I

    iget v3, p0, Ldi/h;->d:I

    iget-object v4, p0, Ldi/h;->e:Ljava/lang/String;

    iget v5, p0, Ldi/h;->f:I

    iget-object v6, p0, Ldi/h;->g:Ljava/lang/String;

    iget v7, p0, Ldi/h;->h:I

    iget-object v8, p0, Ldi/h;->i:Ljava/lang/String;

    iget v9, p0, Ldi/h;->j:I

    iget p0, p0, Ldi/h;->k:I

    const-string v10, "AppsEdgeBackupValue(id="

    const-string v11, ", info="

    const-string v12, ", type="

    invoke-static {v10, v0, v11, v1, v12}, Li4/e;->l(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", pos="

    const-string v10, ", componentName="

    invoke-static {v0, v2, v1, v3, v10}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v1, ", userId="

    const-string v2, ", infoArray="

    invoke-static {v0, v4, v1, v5, v2}, Lcom/honeyspace/ui/common/parser/a;->x(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, ", containerId="

    const-string v2, ", intent="

    invoke-static {v0, v6, v1, v7, v2}, Lcom/honeyspace/ui/common/parser/a;->x(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, ", colorIndex="

    const-string v2, ", customColor="

    invoke-static {v0, v8, v1, v9, v2}, Lcom/honeyspace/ui/common/parser/a;->x(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    const-string v1, ")"

    invoke-static {v0, p0, v1}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
