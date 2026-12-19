.class public final Lw8/y;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lcom/honeyspace/sdk/database/field/ContainerType;)I
    .locals 1

    const-string v0, "value"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/field/ContainerType;->getValue()I

    move-result p0

    return p0
.end method

.method public static b(Lcom/honeyspace/sdk/database/field/DisplayType;)I
    .locals 1

    const-string v0, "value"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result p0

    return p0
.end method

.method public static c(Lcom/honeyspace/sdk/HoneyPositionData;)Ljava/lang/String;
    .locals 7

    const-string v0, "positionData"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lkn/b;->b:Lkn/a;

    iget-object v1, v0, Lkn/b;->a:Lln/c;

    iget-object v1, v1, Lln/c;->k:Lmn/a;

    const-class v2, Lcom/honeyspace/sdk/HoneyPositionData;

    invoke-static {v2}, Lkotlin/jvm/internal/a0;->c(Ljava/lang/Class;)Lkotlin/jvm/internal/c0;

    move-result-object v2

    invoke-static {v1, v2}, Luh/a;->Y(Lmn/a;Lbn/p;)Lgn/b;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Lln/m;

    sget-object v4, Lln/p;->k:Lln/p;

    invoke-static {}, Lln/p;->values()[Lln/p;

    move-result-object v5

    array-length v5, v5

    new-array v5, v5, [Lln/m;

    const-string v6, "mode"

    invoke-static {v4, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Lln/k;

    invoke-direct {v6, v2, v0}, Lln/k;-><init>(Ljava/lang/StringBuilder;Lkn/b;)V

    invoke-direct {v3, v6, v0, v4, v5}, Lln/m;-><init>(Lln/k;Lkn/b;Lln/p;[Lln/m;)V

    invoke-virtual {v3, v1, p0}, Lln/m;->l(Lgn/b;Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "result.toString()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static d(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneyPositionData;
    .locals 15

    const-string v0, "positionData"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lj8/j0;->m:Lj8/j0;

    sget-object v1, Lkn/b;->b:Lkn/a;

    const-string v2, "from"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lkn/g;

    iget-object v1, v1, Lkn/b;->a:Lln/c;

    invoke-direct {v2, v1}, Lkn/g;-><init>(Lln/c;)V

    invoke-virtual {v0, v2}, Lj8/j0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v0, v2, Lkn/g;->h:Z

    if-eqz v0, :cond_1

    iget-object v0, v2, Lkn/g;->i:Ljava/lang/String;

    const-string v1, "type"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Class discriminator should not be specified when array polymorphism is specified"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-boolean v3, v2, Lkn/g;->e:Z

    const-string v4, "    "

    iget-object v5, v2, Lkn/g;->f:Ljava/lang/String;

    if-nez v3, :cond_3

    invoke-static {v5, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_5

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Indent should not be specified when default printing mode is used"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    invoke-static {v5, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    xor-int/2addr v3, v0

    if-eqz v3, :cond_9

    move v3, v1

    :goto_1
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_7

    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v6, 0x20

    if-eq v4, v6, :cond_5

    const/16 v6, 0x9

    if-eq v4, v6, :cond_5

    const/16 v6, 0xd

    if-eq v4, v6, :cond_5

    const/16 v6, 0xa

    if-ne v4, v6, :cond_4

    goto :goto_2

    :cond_4
    move v4, v1

    goto :goto_3

    :cond_5
    :goto_2
    move v4, v0

    :goto_3
    if-nez v4, :cond_6

    move v3, v1

    goto :goto_4

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_7
    move v3, v0

    :goto_4
    if-eqz v3, :cond_8

    goto :goto_5

    :cond_8
    const-string p0, "Only whitespace, tab, newline and carriage return are allowed as pretty print symbols. Had "

    invoke-virtual {p0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    :goto_5
    new-instance v14, Lln/c;

    iget-boolean v3, v2, Lkn/g;->a:Z

    iget-boolean v4, v2, Lkn/g;->b:Z

    iget-boolean v5, v2, Lkn/g;->c:Z

    iget-boolean v6, v2, Lkn/g;->d:Z

    iget-boolean v7, v2, Lkn/g;->e:Z

    iget-object v8, v2, Lkn/g;->f:Ljava/lang/String;

    iget-boolean v9, v2, Lkn/g;->g:Z

    iget-boolean v10, v2, Lkn/g;->h:Z

    iget-object v11, v2, Lkn/g;->i:Ljava/lang/String;

    iget-boolean v12, v2, Lkn/g;->j:Z

    iget-object v13, v2, Lkn/g;->k:Lmn/a;

    move-object v2, v14

    invoke-direct/range {v2 .. v13}, Lln/c;-><init>(ZZZZZLjava/lang/String;ZZLjava/lang/String;ZLmn/a;)V

    new-instance v2, Lkn/l;

    invoke-direct {v2, v14}, Lkn/l;-><init>(Lln/c;)V

    const-class v3, Lcom/honeyspace/sdk/HoneyPositionData;

    invoke-static {v3}, Lkotlin/jvm/internal/a0;->c(Ljava/lang/Class;)Lkotlin/jvm/internal/c0;

    move-result-object v3

    iget-object v4, v14, Lln/c;->k:Lmn/a;

    invoke-static {v4, v3}, Luh/a;->Y(Lmn/a;Lbn/p;)Lgn/b;

    move-result-object v3

    new-instance v4, Lln/f;

    invoke-direct {v4, p0}, Lln/f;-><init>(Ljava/lang/String;)V

    new-instance p0, Lln/j;

    sget-object v5, Lln/p;->k:Lln/p;

    invoke-direct {p0, v2, v5, v4}, Lln/j;-><init>(Lkn/b;Lln/p;Lln/f;)V

    invoke-static {p0, v3}, Lt5/f;->j(Lkn/h;Lgn/a;)Ljava/lang/Object;

    move-result-object p0

    iget-byte v2, v4, Lln/f;->b:B

    const/16 v3, 0xc

    if-ne v2, v3, :cond_a

    goto :goto_6

    :cond_a
    move v0, v1

    :goto_6
    if-eqz v0, :cond_b

    check-cast p0, Lcom/honeyspace/sdk/HoneyPositionData;

    return-object p0

    :cond_b
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Reader has not consumed the whole input: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static e(I)Lcom/honeyspace/sdk/database/field/ContainerType;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->Companion:Lcom/honeyspace/sdk/database/field/ContainerType$Companion;

    invoke-virtual {v0, p0}, Lcom/honeyspace/sdk/database/field/ContainerType$Companion;->getType(I)Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object p0

    return-object p0
.end method

.method public static f(I)Lcom/honeyspace/sdk/database/field/DisplayType;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->Companion:Lcom/honeyspace/sdk/database/field/DisplayType$Companion;

    invoke-virtual {v0, p0}, Lcom/honeyspace/sdk/database/field/DisplayType$Companion;->getType(I)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p0

    return-object p0
.end method

.method public static g(I)Lcom/honeyspace/sdk/database/field/HiddenType;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/database/field/HiddenType;->Companion:Lcom/honeyspace/sdk/database/field/HiddenType$Companion;

    invoke-virtual {v0, p0}, Lcom/honeyspace/sdk/database/field/HiddenType$Companion;->getType(I)Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object p0

    return-object p0
.end method

.method public static h(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/ItemType;
    .locals 1

    const-string v0, "value"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->Companion:Lcom/honeyspace/sdk/database/field/ItemType$Companion;

    invoke-virtual {v0, p0}, Lcom/honeyspace/sdk/database/field/ItemType$Companion;->getType(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object p0

    return-object p0
.end method
