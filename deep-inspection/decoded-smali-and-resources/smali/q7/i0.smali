.class public final Lq7/i0;
.super Lq7/p;
.source "SourceFile"


# static fields
.field public static final m:Lq7/i0;


# instance fields
.field public final transient j:Ljava/lang/Object;

.field public final transient k:[Ljava/lang/Object;

.field public final transient l:I


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lq7/i0;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-direct {v0, v2, v1, v3}, Lq7/i0;-><init>([Ljava/lang/Object;ILjava/lang/Object;)V

    sput-object v0, Lq7/i0;->m:Lq7/i0;

    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Lq7/p;-><init>()V

    iput-object p3, p0, Lq7/i0;->j:Ljava/lang/Object;

    iput-object p1, p0, Lq7/i0;->k:[Ljava/lang/Object;

    iput p2, p0, Lq7/i0;->l:I

    return-void
.end method

.method public static b(I[Ljava/lang/Object;)Lq7/i0;
    .locals 11

    if-nez p0, :cond_0

    sget-object p0, Lq7/i0;->m:Lq7/i0;

    return-object p0

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-ne p0, v0, :cond_1

    aget-object p0, p1, v2

    aget-object v2, p1, v0

    invoke-static {p0, v2}, Lk9/c;->h(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance p0, Lq7/i0;

    invoke-direct {p0, p1, v0, v1}, Lq7/i0;-><init>([Ljava/lang/Object;ILjava/lang/Object;)V

    return-object p0

    :cond_1
    array-length v3, p1

    shr-int/2addr v3, v0

    invoke-static {p0, v3}, Lxn/s;->i(II)V

    invoke-static {p0}, Lq7/q;->w(I)I

    move-result v3

    if-ne p0, v0, :cond_2

    aget-object v2, p1, v2

    aget-object v0, p1, v0

    invoke-static {v2, v0}, Lk9/c;->h(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_2
    add-int/lit8 v0, v3, -0x1

    const/16 v1, 0x80

    const/4 v4, -0x1

    if-gt v3, v1, :cond_5

    new-array v1, v3, [B

    invoke-static {v1, v4}, Ljava/util/Arrays;->fill([BB)V

    move v3, v2

    :goto_0
    if-ge v3, p0, :cond_b

    mul-int/lit8 v4, v3, 0x2

    add-int/2addr v4, v2

    aget-object v5, p1, v4

    xor-int/lit8 v6, v4, 0x1

    aget-object v6, p1, v6

    invoke-static {v5, v6}, Lk9/c;->h(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v7

    invoke-static {v7}, Lk9/c;->R0(I)I

    move-result v7

    :goto_1
    and-int/2addr v7, v0

    aget-byte v8, v1, v7

    const/16 v9, 0xff

    and-int/2addr v8, v9

    if-ne v8, v9, :cond_3

    int-to-byte v4, v4

    aput-byte v4, v1, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    aget-object v9, p1, v8

    invoke-virtual {v9, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_4
    invoke-static {v5, v6, p1, v8}, Lq7/i0;->c(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/Object;I)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0

    :cond_5
    const v1, 0x8000

    if-gt v3, v1, :cond_8

    new-array v1, v3, [S

    invoke-static {v1, v4}, Ljava/util/Arrays;->fill([SS)V

    move v3, v2

    :goto_2
    if-ge v3, p0, :cond_b

    mul-int/lit8 v4, v3, 0x2

    add-int/2addr v4, v2

    aget-object v5, p1, v4

    xor-int/lit8 v6, v4, 0x1

    aget-object v6, p1, v6

    invoke-static {v5, v6}, Lk9/c;->h(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v7

    invoke-static {v7}, Lk9/c;->R0(I)I

    move-result v7

    :goto_3
    and-int/2addr v7, v0

    aget-short v8, v1, v7

    const v9, 0xffff

    and-int/2addr v8, v9

    if-ne v8, v9, :cond_6

    int-to-short v4, v4

    aput-short v4, v1, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_6
    aget-object v9, p1, v8

    invoke-virtual {v9, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_7
    invoke-static {v5, v6, p1, v8}, Lq7/i0;->c(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/Object;I)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0

    :cond_8
    new-array v1, v3, [I

    invoke-static {v1, v4}, Ljava/util/Arrays;->fill([II)V

    move v3, v2

    :goto_4
    if-ge v3, p0, :cond_b

    mul-int/lit8 v5, v3, 0x2

    add-int/2addr v5, v2

    aget-object v6, p1, v5

    xor-int/lit8 v7, v5, 0x1

    aget-object v7, p1, v7

    invoke-static {v6, v7}, Lk9/c;->h(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v6}, Ljava/lang/Object;->hashCode()I

    move-result v8

    invoke-static {v8}, Lk9/c;->R0(I)I

    move-result v8

    :goto_5
    and-int/2addr v8, v0

    aget v9, v1, v8

    if-ne v9, v4, :cond_9

    aput v5, v1, v8

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_9
    aget-object v10, p1, v9

    invoke-virtual {v10, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_a

    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_a
    invoke-static {v6, v7, p1, v9}, Lq7/i0;->c(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/Object;I)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0

    :cond_b
    :goto_6
    new-instance v0, Lq7/i0;

    invoke-direct {v0, p1, p0, v1}, Lq7/i0;-><init>([Ljava/lang/Object;ILjava/lang/Object;)V

    return-object v0
.end method

.method public static c(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/Object;I)Ljava/lang/IllegalArgumentException;
    .locals 3

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Multiple entries with same key: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " and "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p1, p2, p3

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    xor-int/lit8 p0, p3, 0x1

    aget-object p0, p2, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    const/4 v0, 0x0

    if-nez p1, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v1, 0x1

    iget-object v2, p0, Lq7/i0;->k:[Ljava/lang/Object;

    iget v3, p0, Lq7/i0;->l:I

    if-ne v3, v1, :cond_1

    const/4 p0, 0x0

    aget-object p0, v2, p0

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    aget-object v0, v2, v1

    goto/16 :goto_3

    :cond_1
    iget-object p0, p0, Lq7/i0;->j:Ljava/lang/Object;

    if-nez p0, :cond_2

    goto/16 :goto_3

    :cond_2
    instance-of v3, p0, [B

    const/4 v4, -0x1

    if-eqz v3, :cond_5

    move-object v3, p0

    check-cast v3, [B

    array-length p0, v3

    add-int/lit8 v5, p0, -0x1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-static {p0}, Lk9/c;->R0(I)I

    move-result p0

    :goto_0
    and-int/2addr p0, v5

    aget-byte v4, v3, p0

    const/16 v6, 0xff

    and-int/2addr v4, v6

    if-ne v4, v6, :cond_3

    goto :goto_3

    :cond_3
    aget-object v6, v2, v4

    invoke-virtual {v6, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    xor-int/lit8 p0, v4, 0x1

    aget-object v0, v2, p0

    goto :goto_3

    :cond_4
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_5
    instance-of v3, p0, [S

    if-eqz v3, :cond_8

    move-object v3, p0

    check-cast v3, [S

    array-length p0, v3

    add-int/lit8 v5, p0, -0x1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-static {p0}, Lk9/c;->R0(I)I

    move-result p0

    :goto_1
    and-int/2addr p0, v5

    aget-short v4, v3, p0

    const v6, 0xffff

    and-int/2addr v4, v6

    if-ne v4, v6, :cond_6

    goto :goto_3

    :cond_6
    aget-object v6, v2, v4

    invoke-virtual {v6, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    xor-int/lit8 p0, v4, 0x1

    aget-object v0, v2, p0

    goto :goto_3

    :cond_7
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_8
    check-cast p0, [I

    array-length v3, p0

    sub-int/2addr v3, v1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-static {v5}, Lk9/c;->R0(I)I

    move-result v5

    :goto_2
    and-int/2addr v5, v3

    aget v6, p0, v5

    if-ne v6, v4, :cond_9

    goto :goto_3

    :cond_9
    aget-object v7, v2, v6

    invoke-virtual {v7, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    xor-int/lit8 p0, v6, 0x1

    aget-object v0, v2, p0

    :cond_a
    :goto_3
    return-object v0

    :cond_b
    add-int/lit8 v5, v5, 0x1

    goto :goto_2
.end method

.method public final size()I
    .locals 0

    iget p0, p0, Lq7/i0;->l:I

    return p0
.end method
