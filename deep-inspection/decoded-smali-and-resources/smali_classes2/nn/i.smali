.class public final Lnn/i;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final e:Lnn/i;

.field public static final f:Lnn/i;


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:[Ljava/lang/String;

.field public final d:[Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 24

    const/16 v0, 0xb

    new-array v1, v0, [Lnn/g;

    sget-object v2, Lnn/g;->q:Lnn/g;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v4, Lnn/g;->r:Lnn/g;

    const/4 v5, 0x1

    aput-object v4, v1, v5

    sget-object v6, Lnn/g;->s:Lnn/g;

    const/4 v7, 0x2

    aput-object v6, v1, v7

    sget-object v8, Lnn/g;->t:Lnn/g;

    const/4 v9, 0x3

    aput-object v8, v1, v9

    sget-object v10, Lnn/g;->u:Lnn/g;

    const/4 v11, 0x4

    aput-object v10, v1, v11

    sget-object v12, Lnn/g;->k:Lnn/g;

    const/4 v13, 0x5

    aput-object v12, v1, v13

    sget-object v14, Lnn/g;->m:Lnn/g;

    const/4 v15, 0x6

    aput-object v14, v1, v15

    sget-object v16, Lnn/g;->l:Lnn/g;

    const/16 v17, 0x7

    aput-object v16, v1, v17

    sget-object v18, Lnn/g;->n:Lnn/g;

    const/16 v19, 0x8

    aput-object v18, v1, v19

    sget-object v20, Lnn/g;->p:Lnn/g;

    const/16 v21, 0x9

    aput-object v20, v1, v21

    sget-object v22, Lnn/g;->o:Lnn/g;

    const/16 v23, 0xa

    aput-object v22, v1, v23

    const/16 v0, 0x12

    new-array v0, v0, [Lnn/g;

    aput-object v2, v0, v3

    aput-object v4, v0, v5

    aput-object v6, v0, v7

    aput-object v8, v0, v9

    aput-object v10, v0, v11

    aput-object v12, v0, v13

    aput-object v14, v0, v15

    aput-object v16, v0, v17

    aput-object v18, v0, v19

    aput-object v20, v0, v21

    aput-object v22, v0, v23

    sget-object v2, Lnn/g;->i:Lnn/g;

    const/16 v4, 0xb

    aput-object v2, v0, v4

    const/16 v2, 0xc

    sget-object v4, Lnn/g;->j:Lnn/g;

    aput-object v4, v0, v2

    const/16 v2, 0xd

    sget-object v4, Lnn/g;->g:Lnn/g;

    aput-object v4, v0, v2

    const/16 v2, 0xe

    sget-object v4, Lnn/g;->h:Lnn/g;

    aput-object v4, v0, v2

    const/16 v2, 0xf

    sget-object v4, Lnn/g;->e:Lnn/g;

    aput-object v4, v0, v2

    const/16 v2, 0x10

    sget-object v4, Lnn/g;->f:Lnn/g;

    aput-object v4, v0, v2

    const/16 v2, 0x11

    sget-object v4, Lnn/g;->d:Lnn/g;

    aput-object v4, v0, v2

    new-instance v2, Landroidx/appcompat/widget/j4;

    invoke-direct {v2, v5}, Landroidx/appcompat/widget/j4;-><init>(Z)V

    invoke-virtual {v2, v1}, Landroidx/appcompat/widget/j4;->b([Lnn/g;)V

    new-array v1, v7, [Lnn/e0;

    sget-object v4, Lnn/e0;->h:Lnn/e0;

    aput-object v4, v1, v3

    sget-object v6, Lnn/e0;->i:Lnn/e0;

    aput-object v6, v1, v5

    invoke-virtual {v2, v1}, Landroidx/appcompat/widget/j4;->e([Lnn/e0;)V

    iget-boolean v1, v2, Landroidx/appcompat/widget/j4;->a:Z

    const-string v8, "no TLS extensions for cleartext connections"

    if-eqz v1, :cond_2

    iput-boolean v5, v2, Landroidx/appcompat/widget/j4;->b:Z

    new-instance v1, Lnn/i;

    invoke-direct {v1, v2}, Lnn/i;-><init>(Landroidx/appcompat/widget/j4;)V

    new-instance v1, Landroidx/appcompat/widget/j4;

    invoke-direct {v1, v5}, Landroidx/appcompat/widget/j4;-><init>(Z)V

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/j4;->b([Lnn/g;)V

    new-array v2, v11, [Lnn/e0;

    aput-object v4, v2, v3

    aput-object v6, v2, v5

    sget-object v4, Lnn/e0;->j:Lnn/e0;

    aput-object v4, v2, v7

    sget-object v4, Lnn/e0;->k:Lnn/e0;

    aput-object v4, v2, v9

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/j4;->e([Lnn/e0;)V

    iget-boolean v2, v1, Landroidx/appcompat/widget/j4;->a:Z

    if-eqz v2, :cond_1

    iput-boolean v5, v1, Landroidx/appcompat/widget/j4;->b:Z

    new-instance v2, Lnn/i;

    invoke-direct {v2, v1}, Lnn/i;-><init>(Landroidx/appcompat/widget/j4;)V

    sput-object v2, Lnn/i;->e:Lnn/i;

    new-instance v1, Landroidx/appcompat/widget/j4;

    invoke-direct {v1, v5}, Landroidx/appcompat/widget/j4;-><init>(Z)V

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/j4;->b([Lnn/g;)V

    new-array v0, v5, [Lnn/e0;

    aput-object v4, v0, v3

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/j4;->e([Lnn/e0;)V

    iget-boolean v0, v1, Landroidx/appcompat/widget/j4;->a:Z

    if-eqz v0, :cond_0

    iput-boolean v5, v1, Landroidx/appcompat/widget/j4;->b:Z

    new-instance v0, Lnn/i;

    invoke-direct {v0, v1}, Lnn/i;-><init>(Landroidx/appcompat/widget/j4;)V

    new-instance v0, Landroidx/appcompat/widget/j4;

    invoke-direct {v0, v3}, Landroidx/appcompat/widget/j4;-><init>(Z)V

    new-instance v1, Lnn/i;

    invoke-direct {v1, v0}, Lnn/i;-><init>(Landroidx/appcompat/widget/j4;)V

    sput-object v1, Lnn/i;->f:Lnn/i;

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor <init>(Landroidx/appcompat/widget/j4;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-boolean v0, p1, Landroidx/appcompat/widget/j4;->a:Z

    iput-boolean v0, p0, Lnn/i;->a:Z

    iget-object v0, p1, Landroidx/appcompat/widget/j4;->c:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lnn/i;->c:[Ljava/lang/String;

    iget-object v0, p1, Landroidx/appcompat/widget/j4;->d:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lnn/i;->d:[Ljava/lang/String;

    iget-boolean p1, p1, Landroidx/appcompat/widget/j4;->b:Z

    iput-boolean p1, p0, Lnn/i;->b:Z

    return-void
.end method


# virtual methods
.method public final a(Ljavax/net/ssl/SSLSocket;)Z
    .locals 4

    iget-boolean v0, p0, Lnn/i;->a:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lnn/i;->d:[Ljava/lang/String;

    if-eqz v0, :cond_1

    sget-object v2, Lon/c;->o:Lhb/a0;

    invoke-virtual {p1}, Ljavax/net/ssl/SSLSocket;->getEnabledProtocols()[Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v0, v3}, Lon/c;->q(Lhb/a0;[Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    iget-object p0, p0, Lnn/i;->c:[Ljava/lang/String;

    if-eqz p0, :cond_2

    sget-object v0, Lnn/g;->b:Lhb/a0;

    invoke-virtual {p1}, Ljavax/net/ssl/SSLSocket;->getEnabledCipherSuites()[Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p0, p1}, Lon/c;->q(Lhb/a0;[Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    return v1

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    instance-of v0, p1, Lnn/i;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    if-ne p1, p0, :cond_1

    return v0

    :cond_1
    check-cast p1, Lnn/i;

    iget-boolean v2, p1, Lnn/i;->a:Z

    iget-boolean v3, p0, Lnn/i;->a:Z

    if-eq v3, v2, :cond_2

    return v1

    :cond_2
    if-eqz v3, :cond_5

    iget-object v2, p0, Lnn/i;->c:[Ljava/lang/String;

    iget-object v3, p1, Lnn/i;->c:[Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    :cond_3
    iget-object v2, p0, Lnn/i;->d:[Ljava/lang/String;

    iget-object v3, p1, Lnn/i;->d:[Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    :cond_4
    iget-boolean p0, p0, Lnn/i;->b:Z

    iget-boolean p1, p1, Lnn/i;->b:Z

    if-eq p0, p1, :cond_5

    return v1

    :cond_5
    return v0
.end method

.method public final hashCode()I
    .locals 2

    iget-boolean v0, p0, Lnn/i;->a:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnn/i;->c:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    const/16 v1, 0x20f

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lnn/i;->d:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean p0, p0, Lnn/i;->b:Z

    xor-int/lit8 p0, p0, 0x1

    add-int/2addr v1, p0

    goto :goto_0

    :cond_0
    const/16 v1, 0x11

    :goto_0
    return v1
.end method

.method public final toString()Ljava/lang/String;
    .locals 8

    iget-boolean v0, p0, Lnn/i;->a:Z

    if-nez v0, :cond_0

    const-string p0, "ConnectionSpec()"

    return-object p0

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    const-string v2, "[all enabled]"

    iget-object v3, p0, Lnn/i;->c:[Ljava/lang/String;

    if-eqz v3, :cond_3

    if-eqz v3, :cond_2

    new-instance v4, Ljava/util/ArrayList;

    array-length v5, v3

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    array-length v5, v3

    move v6, v0

    :goto_0
    if-ge v6, v5, :cond_1

    aget-object v7, v3, v6

    invoke-static {v7}, Lnn/g;->a(Ljava/lang/String;)Lnn/g;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    goto :goto_1

    :cond_2
    move-object v3, v1

    :goto_1
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    move-object v3, v2

    :goto_2
    iget-object v4, p0, Lnn/i;->d:[Ljava/lang/String;

    if-eqz v4, :cond_6

    if-eqz v4, :cond_5

    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v4

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    array-length v2, v4

    :goto_3
    if-ge v0, v2, :cond_4

    aget-object v5, v4, v0

    invoke-static {v5}, Lnn/e0;->a(Ljava/lang/String;)Lnn/e0;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_4
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    :cond_5
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_6
    const-string v0, "ConnectionSpec(cipherSuites="

    const-string v1, ", tlsVersions="

    const-string v4, ", supportsTlsExtensions="

    invoke-static {v0, v3, v1, v2, v4}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean p0, p0, Lnn/i;->b:Z

    const-string v1, ")"

    invoke-static {v0, p0, v1}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
