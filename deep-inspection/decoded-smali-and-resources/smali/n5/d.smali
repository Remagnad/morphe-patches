.class public final Ln5/d;
.super Lk5/b;
.source "SourceFile"


# static fields
.field public static final R:I

.field public static final S:I

.field public static final T:I

.field public static final U:I

.field public static final V:I

.field public static final W:I

.field public static final X:I

.field public static final Y:I

.field public static final Z:[I


# instance fields
.field public L:Ljava/io/Reader;

.field public M:[C

.field public final N:Z

.field public final O:Lo5/e;

.field public final P:I

.field public Q:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lj5/h;->s:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/d;->R:I

    sget-object v0, Lj5/h;->p:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/d;->S:I

    sget-object v0, Lj5/h;->q:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/d;->T:I

    sget-object v0, Lj5/h;->r:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/d;->U:I

    sget-object v0, Lj5/h;->m:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/d;->V:I

    sget-object v0, Lj5/h;->l:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/d;->W:I

    sget-object v0, Lj5/h;->j:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/d;->X:I

    sget-object v0, Lj5/h;->k:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/d;->Y:I

    sget-object v0, Lm5/b;->c:[I

    sput-object v0, Ln5/d;->Z:[I

    return-void
.end method

.method public constructor <init>(Lm5/c;ILjava/io/Reader;Lo5/e;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1, p2}, Lk5/b;-><init>(Lm5/c;I)V

    .line 11
    iput-object p3, p0, Ln5/d;->L:Ljava/io/Reader;

    .line 12
    iget-object p2, p1, Lm5/c;->g:[C

    invoke-static {p2}, Lm5/c;->a(Ljava/lang/Object;)V

    .line 13
    iget-object p2, p1, Lm5/c;->d:Lp5/a;

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p3}, Lp5/a;->a(II)[C

    move-result-object p2

    .line 14
    iput-object p2, p1, Lm5/c;->g:[C

    .line 15
    iput-object p2, p0, Ln5/d;->M:[C

    .line 16
    iput p3, p0, Lk5/b;->k:I

    .line 17
    iput p3, p0, Lk5/b;->l:I

    .line 18
    iput-object p4, p0, Ln5/d;->O:Lo5/e;

    .line 19
    iget p1, p4, Lo5/e;->c:I

    .line 20
    iput p1, p0, Ln5/d;->P:I

    const/4 p1, 0x1

    .line 21
    iput-boolean p1, p0, Ln5/d;->N:Z

    return-void
.end method

.method public constructor <init>(Lm5/c;ILo5/e;[CIIZ)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lk5/b;-><init>(Lm5/c;I)V

    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, Ln5/d;->L:Ljava/io/Reader;

    .line 3
    iput-object p4, p0, Ln5/d;->M:[C

    .line 4
    iput p5, p0, Lk5/b;->k:I

    .line 5
    iput p6, p0, Lk5/b;->l:I

    .line 6
    iput-object p3, p0, Ln5/d;->O:Lo5/e;

    .line 7
    iget p1, p3, Lo5/e;->c:I

    .line 8
    iput p1, p0, Ln5/d;->P:I

    .line 9
    iput-boolean p7, p0, Ln5/d;->N:Z

    return-void
.end method


# virtual methods
.method public final B0(I)V
    .locals 5

    const/4 v0, 0x0

    const/16 v1, 0x7d

    const/16 v2, 0x5d

    if-ne p1, v2, :cond_1

    iget v3, p0, Lk5/b;->k:I

    iget v4, p0, Lk5/b;->n:I

    iput v4, p0, Lk5/b;->p:I

    iget v4, p0, Lk5/b;->o:I

    sub-int/2addr v3, v4

    iput v3, p0, Lk5/b;->q:I

    iget-object v3, p0, Lk5/b;->r:Ln5/b;

    invoke-virtual {v3}, Lj5/k;->b()Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lk5/b;->r:Ln5/b;

    iget-object v3, v3, Ln5/b;->c:Ln5/b;

    iput-object v3, p0, Lk5/b;->r:Ln5/b;

    sget-object v3, Lj5/l;->q:Lj5/l;

    iput-object v3, p0, Lk5/b;->h:Lj5/l;

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1, p1}, Lk5/b;->o0(CI)V

    throw v0

    :cond_1
    :goto_0
    if-ne p1, v1, :cond_3

    iget v1, p0, Lk5/b;->k:I

    iget v3, p0, Lk5/b;->n:I

    iput v3, p0, Lk5/b;->p:I

    iget v3, p0, Lk5/b;->o:I

    sub-int/2addr v1, v3

    iput v1, p0, Lk5/b;->q:I

    iget-object v1, p0, Lk5/b;->r:Ln5/b;

    invoke-virtual {v1}, Lj5/k;->c()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p1, p0, Lk5/b;->r:Ln5/b;

    iget-object p1, p1, Ln5/b;->c:Ln5/b;

    iput-object p1, p0, Lk5/b;->r:Ln5/b;

    sget-object p1, Lj5/l;->o:Lj5/l;

    iput-object p1, p0, Lk5/b;->h:Lj5/l;

    goto :goto_1

    :cond_2
    invoke-virtual {p0, v2, p1}, Lk5/b;->o0(CI)V

    throw v0

    :cond_3
    :goto_1
    return-void
.end method

.method public final C0()C
    .locals 7

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    const/4 v2, 0x0

    const-string v3, " in character escape sequence"

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lj5/l;->m:Lj5/l;

    invoke-virtual {p0, v3}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v2

    :cond_1
    :goto_0
    iget-object v0, p0, Ln5/d;->M:[C

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v4, v1, 0x1

    iput v4, p0, Lk5/b;->k:I

    aget-char v0, v0, v1

    const/16 v1, 0x22

    if-eq v0, v1, :cond_c

    const/16 v1, 0x2f

    if-eq v0, v1, :cond_c

    const/16 v1, 0x5c

    if-eq v0, v1, :cond_c

    const/16 v1, 0x62

    if-eq v0, v1, :cond_b

    const/16 v1, 0x66

    if-eq v0, v1, :cond_a

    const/16 v1, 0x6e

    if-eq v0, v1, :cond_9

    const/16 v1, 0x72

    if-eq v0, v1, :cond_8

    const/16 v1, 0x74

    if-eq v0, v1, :cond_7

    const/16 v1, 0x75

    if-eq v0, v1, :cond_2

    invoke-virtual {p0, v0}, Lk5/b;->g0(C)V

    return v0

    :cond_2
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    const/4 v4, 0x4

    if-ge v0, v4, :cond_6

    iget v4, p0, Lk5/b;->k:I

    iget v5, p0, Lk5/b;->l:I

    if-lt v4, v5, :cond_4

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_2

    :cond_3
    sget-object v0, Lj5/l;->m:Lj5/l;

    invoke-virtual {p0, v3}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v2

    :cond_4
    :goto_2
    iget-object v4, p0, Ln5/d;->M:[C

    iget v5, p0, Lk5/b;->k:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lk5/b;->k:I

    aget-char v4, v4, v5

    and-int/lit16 v5, v4, 0xff

    sget-object v6, Lm5/b;->i:[I

    aget v5, v6, v5

    if-ltz v5, :cond_5

    shl-int/lit8 v1, v1, 0x4

    or-int/2addr v1, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_5
    const-string v0, "expected a hex-digit for character escape sequence"

    invoke-virtual {p0, v4, v0}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v2

    :cond_6
    int-to-char p0, v1

    return p0

    :cond_7
    const/16 p0, 0x9

    return p0

    :cond_8
    const/16 p0, 0xd

    return p0

    :cond_9
    const/16 p0, 0xa

    return p0

    :cond_a
    const/16 p0, 0xc

    return p0

    :cond_b
    const/16 p0, 0x8

    return p0

    :cond_c
    return v0
.end method

.method public final D0(IZ)Lj5/l;
    .locals 11

    const/16 v0, 0x49

    const/4 v1, 0x0

    if-ne p1, v0, :cond_9

    iget p1, p0, Lk5/b;->k:I

    iget v0, p0, Lk5/b;->l:I

    if-lt p1, v0, :cond_1

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lj5/l;->t:Lj5/l;

    invoke-virtual {p0, p1}, Lk5/b;->n0(Lj5/l;)V

    throw v1

    :cond_1
    :goto_0
    iget-object p1, p0, Ln5/d;->M:[C

    iget v0, p0, Lk5/b;->k:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-char p1, p1, v0

    const/16 v0, 0x4e

    const-wide/high16 v2, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    const-wide/high16 v4, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    const-string v6, "\': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow"

    const-string v7, "Non-standard token \'"

    sget v8, Ln5/d;->T:I

    iget v9, p0, Lj5/i;->e:I

    const/4 v10, 0x3

    if-ne p1, v0, :cond_5

    if-eqz p2, :cond_2

    const-string p1, "-INF"

    goto :goto_1

    :cond_2
    const-string p1, "+INF"

    :goto_1
    invoke-virtual {p0, v10, p1}, Ln5/d;->F0(ILjava/lang/String;)V

    and-int v0, v9, v8

    if-eqz v0, :cond_4

    if-eqz p2, :cond_3

    goto :goto_2

    :cond_3
    move-wide v2, v4

    :goto_2
    invoke-virtual {p0, p1, v2, v3}, Lk5/b;->z0(Ljava/lang/String;D)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lk5/b;->l0(Ljava/lang/String;)V

    throw v1

    :cond_5
    const/16 v0, 0x6e

    if-ne p1, v0, :cond_9

    if-eqz p2, :cond_6

    const-string p1, "-Infinity"

    goto :goto_3

    :cond_6
    const-string p1, "+Infinity"

    :goto_3
    invoke-virtual {p0, v10, p1}, Ln5/d;->F0(ILjava/lang/String;)V

    and-int v0, v9, v8

    if-eqz v0, :cond_8

    if-eqz p2, :cond_7

    goto :goto_4

    :cond_7
    move-wide v2, v4

    :goto_4
    invoke-virtual {p0, p1, v2, v3}, Lk5/b;->z0(Ljava/lang/String;D)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_8
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lk5/b;->l0(Ljava/lang/String;)V

    throw v1

    :cond_9
    const-string p2, "expected digit (0-9) to follow minus sign, for valid numeric value"

    invoke-virtual {p0, p1, p2}, Lk5/b;->y0(ILjava/lang/String;)V

    throw v1
.end method

.method public final E0()Z
    .locals 5

    iget v0, p0, Lk5/b;->l:I

    iget-object v1, p0, Ln5/d;->L:Ljava/io/Reader;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-object v3, p0, Ln5/d;->M:[C

    array-length v4, v3

    invoke-virtual {v1, v3, v2, v4}, Ljava/io/Reader;->read([CII)I

    move-result v1

    if-lez v1, :cond_0

    iput v2, p0, Lk5/b;->k:I

    iput v1, p0, Lk5/b;->l:I

    iget-wide v1, p0, Lk5/b;->m:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lk5/b;->m:J

    iget v1, p0, Lk5/b;->o:I

    sub-int/2addr v1, v0

    iput v1, p0, Lk5/b;->o:I

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-virtual {p0}, Ln5/d;->c0()V

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Reader returned 0 characters when trying to read "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lk5/b;->l:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    return v2
.end method

.method public final F0(ILjava/lang/String;)V
    .locals 8

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lk5/b;->k:I

    add-int/2addr v1, v0

    iget v2, p0, Lk5/b;->l:I

    const/4 v3, 0x0

    const/16 v4, 0x7d

    const/16 v5, 0x5d

    const/16 v6, 0x30

    const/4 v7, 0x0

    if-lt v1, v2, :cond_6

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    :cond_0
    iget v1, p0, Lk5/b;->k:I

    iget v2, p0, Lk5/b;->l:I

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_1
    iget-object v1, p0, Ln5/d;->M:[C

    iget v2, p0, Lk5/b;->k:I

    aget-char v1, v1, v2

    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v1, v2, :cond_5

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lk5/b;->k:I

    add-int/lit8 p1, p1, 0x1

    if-lt p1, v0, :cond_0

    iget v0, p0, Lk5/b;->l:I

    if-lt v1, v0, :cond_2

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Ln5/d;->M:[C

    iget v1, p0, Lk5/b;->k:I

    aget-char v0, v0, v1

    if-lt v0, v6, :cond_4

    if-eq v0, v5, :cond_4

    if-eq v0, v4, :cond_4

    int-to-char v0, v0

    invoke-static {v0}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p2, v7, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lk5/b;->s0()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ln5/d;->J0(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    :cond_4
    :goto_0
    return-void

    :cond_5
    invoke-virtual {p2, v7, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lk5/b;->s0()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ln5/d;->J0(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    :cond_6
    iget-object v1, p0, Ln5/d;->M:[C

    iget v2, p0, Lk5/b;->k:I

    aget-char v1, v1, v2

    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v1, v2, :cond_9

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lk5/b;->k:I

    add-int/lit8 p1, p1, 0x1

    if-lt p1, v0, :cond_6

    iget-object v0, p0, Ln5/d;->M:[C

    aget-char v0, v0, v1

    if-lt v0, v6, :cond_8

    if-eq v0, v5, :cond_8

    if-eq v0, v4, :cond_8

    int-to-char v0, v0

    invoke-static {v0}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_1

    :cond_7
    invoke-virtual {p2, v7, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lk5/b;->s0()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ln5/d;->J0(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    :cond_8
    :goto_1
    return-void

    :cond_9
    invoke-virtual {p2, v7, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lk5/b;->s0()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ln5/d;->J0(Ljava/lang/String;Ljava/lang/String;)V

    throw v3
.end method

.method public final G0(IIIIZ)Lj5/l;
    .locals 7

    iget v0, p0, Lk5/b;->l:I

    const/4 v1, 0x0

    const/16 v2, 0x2e

    const/16 v3, 0x39

    const/16 v4, 0x30

    const/4 v5, 0x0

    if-ne p1, v2, :cond_4

    move p1, v5

    :goto_0
    if-lt p3, v0, :cond_0

    invoke-virtual {p0, p2, p5}, Ln5/d;->I0(IZ)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_0
    iget-object v2, p0, Ln5/d;->M:[C

    add-int/lit8 v6, p3, 0x1

    aget-char p3, v2, p3

    if-lt p3, v4, :cond_2

    if-le p3, v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    move p3, v6

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz p1, :cond_3

    move p1, p3

    move p3, v6

    goto :goto_2

    :cond_3
    const-string p1, "Decimal point not followed by a digit"

    invoke-virtual {p0, p3, p1}, Lk5/b;->y0(ILjava/lang/String;)V

    throw v1

    :cond_4
    :goto_2
    const/16 v2, 0x65

    if-eq p1, v2, :cond_5

    const/16 v2, 0x45

    if-ne p1, v2, :cond_c

    :cond_5
    if-lt p3, v0, :cond_6

    iput p2, p0, Lk5/b;->k:I

    invoke-virtual {p0, p2, p5}, Ln5/d;->I0(IZ)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_6
    iget-object p1, p0, Ln5/d;->M:[C

    add-int/lit8 v2, p3, 0x1

    aget-char p3, p1, p3

    const/16 v6, 0x2d

    if-eq p3, v6, :cond_8

    const/16 v6, 0x2b

    if-ne p3, v6, :cond_7

    goto :goto_3

    :cond_7
    move p1, p3

    move p3, v2

    goto :goto_4

    :cond_8
    :goto_3
    if-lt v2, v0, :cond_9

    iput p2, p0, Lk5/b;->k:I

    invoke-virtual {p0, p2, p5}, Ln5/d;->I0(IZ)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_9
    add-int/lit8 p3, v2, 0x1

    aget-char p1, p1, v2

    :goto_4
    move v2, v5

    :goto_5
    if-gt p1, v3, :cond_b

    if-lt p1, v4, :cond_b

    add-int/lit8 v2, v2, 0x1

    if-lt p3, v0, :cond_a

    iput p2, p0, Lk5/b;->k:I

    invoke-virtual {p0, p2, p5}, Ln5/d;->I0(IZ)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_a
    iget-object p1, p0, Ln5/d;->M:[C

    add-int/lit8 v6, p3, 0x1

    aget-char p3, p1, p3

    move p1, p3

    move p3, v6

    goto :goto_5

    :cond_b
    if-eqz v2, :cond_e

    :cond_c
    add-int/lit8 p3, p3, -0x1

    iput p3, p0, Lk5/b;->k:I

    iget-object v0, p0, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0}, Lj5/k;->d()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {p0, p1}, Ln5/d;->Q0(I)V

    :cond_d
    sub-int/2addr p3, p2

    iget-object p1, p0, Lk5/b;->t:Lp5/g;

    iget-object v0, p0, Ln5/d;->M:[C

    invoke-virtual {p1, v0, p2, p3}, Lp5/g;->k([CII)V

    iput-boolean p5, p0, Lk5/b;->A:Z

    iput p4, p0, Lk5/b;->B:I

    iput v5, p0, Lk5/b;->u:I

    sget-object p0, Lj5/l;->u:Lj5/l;

    return-object p0

    :cond_e
    const-string p2, "Exponent indicator not followed by a digit"

    invoke-virtual {p0, p1, p2}, Lk5/b;->y0(ILjava/lang/String;)V

    throw v1
.end method

.method public final H0(III)Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Ln5/d;->M:[C

    iget v1, p0, Lk5/b;->k:I

    sub-int/2addr v1, p1

    iget-object v2, p0, Lk5/b;->t:Lp5/g;

    invoke-virtual {v2, v0, p1, v1}, Lp5/g;->k([CII)V

    invoke-virtual {v2}, Lp5/g;->i()[C

    move-result-object p1

    iget v0, v2, Lp5/g;->i:I

    :goto_0
    iget v1, p0, Lk5/b;->k:I

    iget v3, p0, Lk5/b;->l:I

    if-lt v1, v3, :cond_1

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    sget-object p1, Lj5/l;->m:Lj5/l;

    const-string p1, " in field name"

    invoke-virtual {p0, p1}, Lk5/b;->m0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_1
    iget-object v1, p0, Ln5/d;->M:[C

    iget v3, p0, Lk5/b;->k:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lk5/b;->k:I

    aget-char v1, v1, v3

    const/4 v3, 0x0

    const/16 v4, 0x5c

    if-gt v1, v4, :cond_5

    if-ne v1, v4, :cond_2

    invoke-virtual {p0}, Ln5/d;->C0()C

    move-result v1

    goto :goto_2

    :cond_2
    if-gt v1, p3, :cond_5

    if-ne v1, p3, :cond_4

    iput v0, v2, Lp5/g;->i:I

    invoke-virtual {v2}, Lp5/g;->j()[C

    move-result-object p1

    iget p3, v2, Lp5/g;->c:I

    if-ltz p3, :cond_3

    move v3, p3

    :cond_3
    invoke-virtual {v2}, Lp5/g;->l()I

    move-result p3

    iget-object p0, p0, Ln5/d;->O:Lo5/e;

    invoke-virtual {p0, v3, p3, p2, p1}, Lo5/e;->b(III[C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    const/16 v4, 0x20

    if-ge v1, v4, :cond_5

    const-string v4, "name"

    invoke-virtual {p0, v1, v4}, Lk5/b;->r0(ILjava/lang/String;)V

    :cond_5
    :goto_2
    mul-int/lit8 p2, p2, 0x21

    add-int/2addr p2, v1

    add-int/lit8 v4, v0, 0x1

    aput-char v1, p1, v0

    array-length v0, p1

    if-lt v4, v0, :cond_6

    invoke-virtual {v2}, Lp5/g;->h()[C

    move-result-object p1

    move v0, v3

    goto :goto_0

    :cond_6
    move v0, v4

    goto :goto_0
.end method

.method public final I0(IZ)Lj5/l;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p2

    if-eqz v1, :cond_0

    add-int/lit8 v2, p1, 0x1

    goto :goto_0

    :cond_0
    move/from16 v2, p1

    :goto_0
    iput v2, v0, Lk5/b;->k:I

    iget-object v2, v0, Lk5/b;->t:Lp5/g;

    invoke-virtual {v2}, Lp5/g;->f()[C

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/16 v6, 0x2d

    if-eqz v1, :cond_1

    aput-char v6, v3, v4

    move v7, v5

    goto :goto_1

    :cond_1
    move v7, v4

    :goto_1
    iget v8, v0, Lk5/b;->k:I

    iget v9, v0, Lk5/b;->l:I

    if-ge v8, v9, :cond_2

    iget-object v9, v0, Ln5/d;->M:[C

    add-int/lit8 v10, v8, 0x1

    iput v10, v0, Lk5/b;->k:I

    aget-char v8, v9, v8

    goto :goto_2

    :cond_2
    sget-object v8, Lj5/l;->m:Lj5/l;

    const-string v8, "No digit following minus sign"

    invoke-virtual {v0, v8}, Ln5/d;->R0(Ljava/lang/String;)C

    move-result v8

    :goto_2
    const/4 v9, 0x0

    const/16 v10, 0x39

    const/16 v11, 0x30

    if-ne v8, v11, :cond_b

    iget v8, v0, Lk5/b;->k:I

    iget v12, v0, Lk5/b;->l:I

    if-ge v8, v12, :cond_3

    iget-object v13, v0, Ln5/d;->M:[C

    aget-char v13, v13, v8

    if-lt v13, v11, :cond_a

    if-le v13, v10, :cond_3

    goto :goto_3

    :cond_3
    if-lt v8, v12, :cond_4

    invoke-virtual/range {p0 .. p0}, Ln5/d;->E0()Z

    move-result v8

    if-nez v8, :cond_4

    goto :goto_3

    :cond_4
    iget-object v8, v0, Ln5/d;->M:[C

    iget v12, v0, Lk5/b;->k:I

    aget-char v8, v8, v12

    if-lt v8, v11, :cond_a

    if-le v8, v10, :cond_5

    goto :goto_3

    :cond_5
    iget v13, v0, Lj5/i;->e:I

    sget v14, Ln5/d;->S:I

    and-int/2addr v13, v14

    if-eqz v13, :cond_9

    add-int/2addr v12, v5

    iput v12, v0, Lk5/b;->k:I

    if-ne v8, v11, :cond_b

    :cond_6
    iget v12, v0, Lk5/b;->k:I

    iget v13, v0, Lk5/b;->l:I

    if-lt v12, v13, :cond_7

    invoke-virtual/range {p0 .. p0}, Ln5/d;->E0()Z

    move-result v12

    if-eqz v12, :cond_b

    :cond_7
    iget-object v8, v0, Ln5/d;->M:[C

    iget v12, v0, Lk5/b;->k:I

    aget-char v8, v8, v12

    if-lt v8, v11, :cond_a

    if-le v8, v10, :cond_8

    goto :goto_3

    :cond_8
    add-int/lit8 v12, v12, 0x1

    iput v12, v0, Lk5/b;->k:I

    if-eq v8, v11, :cond_6

    goto :goto_4

    :cond_9
    const-string v1, "Invalid numeric value: Leading zeroes not allowed"

    invoke-virtual {v0, v1}, Lk5/b;->l0(Ljava/lang/String;)V

    throw v9

    :cond_a
    :goto_3
    move v8, v11

    :cond_b
    :goto_4
    move v12, v4

    :goto_5
    if-lt v8, v11, :cond_e

    if-gt v8, v10, :cond_e

    add-int/lit8 v12, v12, 0x1

    array-length v13, v3

    if-lt v7, v13, :cond_c

    invoke-virtual {v2}, Lp5/g;->h()[C

    move-result-object v3

    move v7, v4

    :cond_c
    add-int/lit8 v13, v7, 0x1

    aput-char v8, v3, v7

    iget v7, v0, Lk5/b;->k:I

    iget v8, v0, Lk5/b;->l:I

    if-lt v7, v8, :cond_d

    invoke-virtual/range {p0 .. p0}, Ln5/d;->E0()Z

    move-result v7

    if-nez v7, :cond_d

    move v8, v4

    move v7, v13

    move v13, v5

    goto :goto_6

    :cond_d
    iget-object v7, v0, Ln5/d;->M:[C

    iget v8, v0, Lk5/b;->k:I

    add-int/lit8 v14, v8, 0x1

    iput v14, v0, Lk5/b;->k:I

    aget-char v8, v7, v8

    move v7, v13

    goto :goto_5

    :cond_e
    move v13, v4

    :goto_6
    if-nez v12, :cond_f

    invoke-virtual {v0, v8, v1}, Ln5/d;->D0(IZ)Lj5/l;

    move-result-object v0

    return-object v0

    :cond_f
    const/16 v14, 0x2e

    if-ne v8, v14, :cond_16

    array-length v14, v3

    if-lt v7, v14, :cond_10

    invoke-virtual {v2}, Lp5/g;->h()[C

    move-result-object v3

    move v7, v4

    :cond_10
    add-int/lit8 v14, v7, 0x1

    aput-char v8, v3, v7

    move v7, v14

    move v14, v4

    :goto_7
    iget v15, v0, Lk5/b;->k:I

    iget v4, v0, Lk5/b;->l:I

    if-lt v15, v4, :cond_11

    invoke-virtual/range {p0 .. p0}, Ln5/d;->E0()Z

    move-result v4

    if-nez v4, :cond_11

    move v13, v5

    goto :goto_8

    :cond_11
    iget-object v4, v0, Ln5/d;->M:[C

    iget v8, v0, Lk5/b;->k:I

    add-int/lit8 v15, v8, 0x1

    iput v15, v0, Lk5/b;->k:I

    aget-char v8, v4, v8

    if-lt v8, v11, :cond_14

    if-le v8, v10, :cond_12

    goto :goto_8

    :cond_12
    add-int/lit8 v14, v14, 0x1

    array-length v4, v3

    if-lt v7, v4, :cond_13

    invoke-virtual {v2}, Lp5/g;->h()[C

    move-result-object v3

    const/4 v7, 0x0

    :cond_13
    add-int/lit8 v4, v7, 0x1

    aput-char v8, v3, v7

    move v7, v4

    const/4 v4, 0x0

    goto :goto_7

    :cond_14
    :goto_8
    if-eqz v14, :cond_15

    goto :goto_9

    :cond_15
    const-string v1, "Decimal point not followed by a digit"

    invoke-virtual {v0, v8, v1}, Lk5/b;->y0(ILjava/lang/String;)V

    throw v9

    :cond_16
    const/4 v14, 0x0

    :goto_9
    const/16 v4, 0x65

    if-eq v8, v4, :cond_18

    const/16 v4, 0x45

    if-ne v8, v4, :cond_17

    goto :goto_a

    :cond_17
    const/4 v6, 0x0

    goto/16 :goto_f

    :cond_18
    :goto_a
    array-length v4, v3

    if-lt v7, v4, :cond_19

    invoke-virtual {v2}, Lp5/g;->h()[C

    move-result-object v3

    const/4 v7, 0x0

    :cond_19
    add-int/lit8 v4, v7, 0x1

    aput-char v8, v3, v7

    iget v7, v0, Lk5/b;->k:I

    iget v8, v0, Lk5/b;->l:I

    const-string v15, "expected a digit for number exponent"

    if-ge v7, v8, :cond_1a

    iget-object v8, v0, Ln5/d;->M:[C

    add-int/lit8 v9, v7, 0x1

    iput v9, v0, Lk5/b;->k:I

    aget-char v7, v8, v7

    goto :goto_b

    :cond_1a
    invoke-virtual {v0, v15}, Ln5/d;->R0(Ljava/lang/String;)C

    move-result v7

    :goto_b
    if-eq v7, v6, :cond_1b

    const/16 v6, 0x2b

    if-ne v7, v6, :cond_1e

    :cond_1b
    array-length v6, v3

    if-lt v4, v6, :cond_1c

    invoke-virtual {v2}, Lp5/g;->h()[C

    move-result-object v3

    const/4 v4, 0x0

    :cond_1c
    add-int/lit8 v6, v4, 0x1

    aput-char v7, v3, v4

    iget v4, v0, Lk5/b;->k:I

    iget v7, v0, Lk5/b;->l:I

    if-ge v4, v7, :cond_1d

    iget-object v7, v0, Ln5/d;->M:[C

    add-int/lit8 v8, v4, 0x1

    iput v8, v0, Lk5/b;->k:I

    aget-char v4, v7, v4

    goto :goto_c

    :cond_1d
    invoke-virtual {v0, v15}, Ln5/d;->R0(Ljava/lang/String;)C

    move-result v4

    :goto_c
    move v7, v4

    move v4, v6

    :cond_1e
    move v8, v7

    const/4 v6, 0x0

    :goto_d
    if-gt v8, v10, :cond_21

    if-lt v8, v11, :cond_21

    add-int/lit8 v6, v6, 0x1

    array-length v7, v3

    if-lt v4, v7, :cond_1f

    invoke-virtual {v2}, Lp5/g;->h()[C

    move-result-object v3

    const/4 v4, 0x0

    :cond_1f
    add-int/lit8 v7, v4, 0x1

    aput-char v8, v3, v4

    iget v4, v0, Lk5/b;->k:I

    iget v9, v0, Lk5/b;->l:I

    if-lt v4, v9, :cond_20

    invoke-virtual/range {p0 .. p0}, Ln5/d;->E0()Z

    move-result v4

    if-nez v4, :cond_20

    move v13, v5

    goto :goto_e

    :cond_20
    iget-object v4, v0, Ln5/d;->M:[C

    iget v8, v0, Lk5/b;->k:I

    add-int/lit8 v9, v8, 0x1

    iput v9, v0, Lk5/b;->k:I

    aget-char v8, v4, v8

    move v4, v7

    goto :goto_d

    :cond_21
    move v7, v4

    :goto_e
    if-eqz v6, :cond_24

    :goto_f
    if-nez v13, :cond_22

    iget v3, v0, Lk5/b;->k:I

    sub-int/2addr v3, v5

    iput v3, v0, Lk5/b;->k:I

    iget-object v3, v0, Lk5/b;->r:Ln5/b;

    invoke-virtual {v3}, Lj5/k;->d()Z

    move-result v3

    if-eqz v3, :cond_22

    invoke-virtual {v0, v8}, Ln5/d;->Q0(I)V

    :cond_22
    iput v7, v2, Lp5/g;->i:I

    if-ge v14, v5, :cond_23

    if-ge v6, v5, :cond_23

    invoke-virtual {v0, v12, v1}, Lk5/b;->A0(IZ)Lj5/l;

    move-result-object v0

    goto :goto_10

    :cond_23
    iput-boolean v1, v0, Lk5/b;->A:Z

    iput v12, v0, Lk5/b;->B:I

    const/4 v1, 0x0

    iput v1, v0, Lk5/b;->u:I

    sget-object v0, Lj5/l;->u:Lj5/l;

    :goto_10
    return-object v0

    :cond_24
    const-string v1, "Exponent indicator not followed by a digit"

    invoke-virtual {v0, v8, v1}, Lk5/b;->y0(ILjava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public final J0(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_0
    iget p1, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    const/4 v2, 0x1

    if-lt p1, v1, :cond_0

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_0
    iget-object p1, p0, Ln5/d;->M:[C

    iget v1, p0, Lk5/b;->k:I

    aget-char p1, p1, v1

    invoke-static {p1}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v1

    if-eqz v1, :cond_2

    iget v1, p0, Lk5/b;->k:I

    add-int/2addr v1, v2

    iput v1, p0, Lk5/b;->k:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    const/16 v1, 0x100

    if-ge p1, v1, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object v0, p1, v1

    aput-object p2, p1, v2

    const-string p2, "Unrecognized token \'%s\': was expecting %s"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lj5/g;

    invoke-direct {p2, p0, p1}, Lj5/g;-><init>(Lj5/i;Ljava/lang/String;)V

    throw p2
.end method

.method public final K0()I
    .locals 4

    :cond_0
    :goto_0
    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_2

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected end-of-input within/between "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lk5/b;->r:Ln5/b;

    invoke-virtual {v1}, Lj5/k;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " entries"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lj5/g;

    invoke-direct {v1, p0, v0}, Lj5/g;-><init>(Lj5/i;Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_1
    iget-object v0, p0, Ln5/d;->M:[C

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-char v0, v0, v1

    const/4 v1, 0x1

    const/16 v3, 0x20

    if-le v0, v3, :cond_6

    const/16 v2, 0x2f

    if-ne v0, v2, :cond_3

    invoke-virtual {p0}, Ln5/d;->N0()V

    goto :goto_0

    :cond_3
    const/16 v2, 0x23

    if-ne v0, v2, :cond_5

    iget v2, p0, Lj5/i;->e:I

    sget v3, Ln5/d;->Y:I

    and-int/2addr v2, v3

    if-nez v2, :cond_4

    const/4 v1, 0x0

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Ln5/d;->O0()V

    :goto_2
    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    return v0

    :cond_6
    if-ge v0, v3, :cond_0

    const/16 v3, 0xa

    if-ne v0, v3, :cond_7

    iget v0, p0, Lk5/b;->n:I

    add-int/2addr v0, v1

    iput v0, p0, Lk5/b;->n:I

    iput v2, p0, Lk5/b;->o:I

    goto :goto_0

    :cond_7
    const/16 v1, 0xd

    if-ne v0, v1, :cond_8

    invoke-virtual {p0}, Ln5/d;->L0()V

    goto :goto_0

    :cond_8
    const/16 v1, 0x9

    if-ne v0, v1, :cond_9

    goto :goto_0

    :cond_9
    invoke-virtual {p0, v0}, Lk5/b;->q0(I)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final L0()V
    .locals 3

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Ln5/d;->M:[C

    iget v1, p0, Lk5/b;->k:I

    aget-char v0, v0, v1

    const/16 v2, 0xa

    if-ne v0, v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lk5/b;->k:I

    :cond_1
    iget v0, p0, Lk5/b;->n:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lk5/b;->n:I

    iget v0, p0, Lk5/b;->k:I

    iput v0, p0, Lk5/b;->o:I

    return-void
.end method

.method public final M0(Z)I
    .locals 5

    :cond_0
    :goto_0
    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, " within/between "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0}, Lj5/k;->e()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " entries"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v2

    :cond_2
    :goto_1
    iget-object v0, p0, Ln5/d;->M:[C

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lk5/b;->k:I

    aget-char v0, v0, v1

    const/4 v1, 0x1

    const/16 v4, 0x20

    if-le v0, v4, :cond_8

    const/16 v3, 0x2f

    if-ne v0, v3, :cond_3

    invoke-virtual {p0}, Ln5/d;->N0()V

    goto :goto_0

    :cond_3
    const/16 v3, 0x23

    if-ne v0, v3, :cond_5

    iget v3, p0, Lj5/i;->e:I

    sget v4, Ln5/d;->Y:I

    and-int/2addr v3, v4

    if-nez v3, :cond_4

    const/4 v3, 0x0

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Ln5/d;->O0()V

    move v3, v1

    :goto_2
    if-eqz v3, :cond_5

    goto :goto_0

    :cond_5
    if-eqz p1, :cond_6

    return v0

    :cond_6
    const/16 p1, 0x3a

    if-ne v0, p1, :cond_7

    move p1, v1

    goto :goto_0

    :cond_7
    const-string p1, "was expecting a colon to separate field name and value"

    invoke-virtual {p0, v0, p1}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v2

    :cond_8
    if-ge v0, v4, :cond_0

    const/16 v4, 0xa

    if-ne v0, v4, :cond_9

    iget v0, p0, Lk5/b;->n:I

    add-int/2addr v0, v1

    iput v0, p0, Lk5/b;->n:I

    iput v3, p0, Lk5/b;->o:I

    goto :goto_0

    :cond_9
    const/16 v1, 0xd

    if-ne v0, v1, :cond_a

    invoke-virtual {p0}, Ln5/d;->L0()V

    goto :goto_0

    :cond_a
    const/16 v1, 0x9

    if-ne v0, v1, :cond_b

    goto :goto_0

    :cond_b
    invoke-virtual {p0, v0}, Lk5/b;->q0(I)V

    throw v2
.end method

.method public final N()Lj5/f;
    .locals 11

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->o:I

    sub-int/2addr v0, v1

    add-int/lit8 v8, v0, 0x1

    new-instance v0, Lj5/f;

    invoke-virtual {p0}, Lk5/b;->e0()Ljava/lang/Object;

    move-result-object v2

    const-wide/16 v3, -0x1

    iget-wide v5, p0, Lk5/b;->m:J

    iget v1, p0, Lk5/b;->k:I

    int-to-long v9, v1

    add-long/2addr v5, v9

    iget v7, p0, Lk5/b;->n:I

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lj5/f;-><init>(Ljava/lang/Object;JJII)V

    return-object v0
.end method

.method public final N0()V
    .locals 7

    iget v0, p0, Lj5/i;->e:I

    sget v1, Ln5/d;->X:I

    and-int/2addr v0, v1

    const/4 v1, 0x0

    const/16 v2, 0x2f

    if-eqz v0, :cond_c

    iget v0, p0, Lk5/b;->k:I

    iget v3, p0, Lk5/b;->l:I

    const-string v4, " in a comment"

    if-lt v0, v3, :cond_1

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v4}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    iget-object v0, p0, Ln5/d;->M:[C

    iget v3, p0, Lk5/b;->k:I

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Lk5/b;->k:I

    aget-char v0, v0, v3

    if-ne v0, v2, :cond_2

    invoke-virtual {p0}, Ln5/d;->O0()V

    goto :goto_3

    :cond_2
    const/16 v3, 0x2a

    if-ne v0, v3, :cond_b

    :cond_3
    :goto_1
    iget v0, p0, Lk5/b;->k:I

    iget v5, p0, Lk5/b;->l:I

    if-lt v0, v5, :cond_4

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    iget-object v0, p0, Ln5/d;->M:[C

    iget v5, p0, Lk5/b;->k:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lk5/b;->k:I

    aget-char v0, v0, v5

    if-gt v0, v3, :cond_3

    if-ne v0, v3, :cond_7

    iget v0, p0, Lk5/b;->l:I

    if-lt v6, v0, :cond_6

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {p0, v4}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v1

    :cond_6
    :goto_2
    iget-object v0, p0, Ln5/d;->M:[C

    iget v5, p0, Lk5/b;->k:I

    aget-char v0, v0, v5

    if-ne v0, v2, :cond_3

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lk5/b;->k:I

    :goto_3
    return-void

    :cond_7
    const/16 v5, 0x20

    if-ge v0, v5, :cond_3

    const/16 v5, 0xa

    if-ne v0, v5, :cond_8

    iget v0, p0, Lk5/b;->n:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lk5/b;->n:I

    iput v6, p0, Lk5/b;->o:I

    goto :goto_1

    :cond_8
    const/16 v5, 0xd

    if-ne v0, v5, :cond_9

    invoke-virtual {p0}, Ln5/d;->L0()V

    goto :goto_1

    :cond_9
    const/16 v5, 0x9

    if-ne v0, v5, :cond_a

    goto :goto_1

    :cond_a
    invoke-virtual {p0, v0}, Lk5/b;->q0(I)V

    throw v1

    :cond_b
    const-string v2, "was expecting either \'*\' or \'/\' for a comment"

    invoke-virtual {p0, v0, v2}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v1

    :cond_c
    const-string v0, "maybe a (non-standard) comment? (not recognized as one since Feature \'ALLOW_COMMENTS\' not enabled for parser)"

    invoke-virtual {p0, v2, v0}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v1
.end method

.method public final O0()V
    .locals 3

    :cond_0
    :goto_0
    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_1
    iget-object v0, p0, Ln5/d;->M:[C

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-char v0, v0, v1

    const/16 v1, 0x20

    if-ge v0, v1, :cond_0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_2

    iget v0, p0, Lk5/b;->n:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lk5/b;->n:I

    iput v2, p0, Lk5/b;->o:I

    goto :goto_1

    :cond_2
    const/16 v1, 0xd

    if-ne v0, v1, :cond_4

    invoke-virtual {p0}, Ln5/d;->L0()V

    :cond_3
    :goto_1
    return-void

    :cond_4
    const/16 v1, 0x9

    if-ne v0, v1, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {p0, v0}, Lk5/b;->q0(I)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final P0()I
    .locals 4

    :cond_0
    :goto_0
    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lk5/b;->f0()V

    const/4 p0, -0x1

    return p0

    :cond_1
    iget-object v0, p0, Ln5/d;->M:[C

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-char v0, v0, v1

    const/4 v1, 0x1

    const/16 v3, 0x20

    if-le v0, v3, :cond_5

    const/16 v2, 0x2f

    if-ne v0, v2, :cond_2

    invoke-virtual {p0}, Ln5/d;->N0()V

    goto :goto_0

    :cond_2
    const/16 v2, 0x23

    if-ne v0, v2, :cond_4

    iget v2, p0, Lj5/i;->e:I

    sget v3, Ln5/d;->Y:I

    and-int/2addr v2, v3

    if-nez v2, :cond_3

    const/4 v1, 0x0

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Ln5/d;->O0()V

    :goto_1
    if-eqz v1, :cond_4

    goto :goto_0

    :cond_4
    return v0

    :cond_5
    if-eq v0, v3, :cond_0

    const/16 v3, 0xa

    if-ne v0, v3, :cond_6

    iget v0, p0, Lk5/b;->n:I

    add-int/2addr v0, v1

    iput v0, p0, Lk5/b;->n:I

    iput v2, p0, Lk5/b;->o:I

    goto :goto_0

    :cond_6
    const/16 v1, 0xd

    if-ne v0, v1, :cond_7

    invoke-virtual {p0}, Ln5/d;->L0()V

    goto :goto_0

    :cond_7
    const/16 v1, 0x9

    if-ne v0, v1, :cond_8

    goto :goto_0

    :cond_8
    invoke-virtual {p0, v0}, Lk5/b;->q0(I)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final Q0(I)V
    .locals 2

    iget v0, p0, Lk5/b;->k:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lk5/b;->k:I

    const/16 v1, 0x9

    if-eq p1, v1, :cond_3

    const/16 v1, 0xa

    if-eq p1, v1, :cond_2

    const/16 v0, 0xd

    if-eq p1, v0, :cond_1

    const/16 v0, 0x20

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "Expected space separating root-level values"

    invoke-virtual {p0, p1, v0}, Lk5/b;->p0(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    invoke-virtual {p0}, Ln5/d;->L0()V

    return-void

    :cond_2
    iget p1, p0, Lk5/b;->n:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lk5/b;->n:I

    iput v0, p0, Lk5/b;->o:I

    :cond_3
    :goto_0
    return-void
.end method

.method public final R0(Ljava/lang/String;)C
    .locals 2

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lk5/b;->m0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    iget-object p1, p0, Ln5/d;->M:[C

    iget v0, p0, Lk5/b;->k:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lk5/b;->k:I

    aget-char p0, p1, v0

    return p0
.end method

.method public final Z()Ljava/lang/String;
    .locals 12

    iget-object v0, p0, Lk5/b;->h:Lj5/l;

    sget-object v1, Lj5/l;->s:Lj5/l;

    iget-object v2, p0, Lk5/b;->t:Lp5/g;

    const/4 v3, 0x0

    if-ne v0, v1, :cond_f

    iget-boolean v0, p0, Ln5/d;->Q:Z

    if-eqz v0, :cond_e

    const/4 v0, 0x0

    iput-boolean v0, p0, Ln5/d;->Q:Z

    iget v1, p0, Lk5/b;->k:I

    iget v4, p0, Lk5/b;->l:I

    const/16 v5, 0x22

    sget-object v6, Ln5/d;->Z:[I

    if-ge v1, v4, :cond_2

    array-length v7, v6

    :cond_0
    iget-object v8, p0, Ln5/d;->M:[C

    aget-char v9, v8, v1

    if-ge v9, v7, :cond_1

    aget v10, v6, v9

    if-eqz v10, :cond_1

    if-ne v9, v5, :cond_2

    iget v0, p0, Lk5/b;->k:I

    sub-int v3, v1, v0

    invoke-virtual {v2, v8, v0, v3}, Lp5/g;->k([CII)V

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lk5/b;->k:I

    goto/16 :goto_5

    :cond_1
    add-int/lit8 v1, v1, 0x1

    if-lt v1, v4, :cond_0

    :cond_2
    iget-object v4, p0, Ln5/d;->M:[C

    iget v7, p0, Lk5/b;->k:I

    sub-int v8, v1, v7

    iput-object v3, v2, Lp5/g;->b:[C

    const/4 v9, -0x1

    iput v9, v2, Lp5/g;->c:I

    iput v0, v2, Lp5/g;->d:I

    iput-object v3, v2, Lp5/g;->j:Ljava/lang/String;

    iput-object v3, v2, Lp5/g;->k:[C

    iget-boolean v9, v2, Lp5/g;->f:Z

    if-eqz v9, :cond_3

    invoke-virtual {v2}, Lp5/g;->b()V

    goto :goto_0

    :cond_3
    iget-object v9, v2, Lp5/g;->h:[C

    if-nez v9, :cond_4

    invoke-virtual {v2, v8}, Lp5/g;->a(I)[C

    move-result-object v9

    iput-object v9, v2, Lp5/g;->h:[C

    :cond_4
    :goto_0
    iput v0, v2, Lp5/g;->g:I

    iput v0, v2, Lp5/g;->i:I

    iget v9, v2, Lp5/g;->c:I

    if-ltz v9, :cond_5

    invoke-virtual {v2, v8}, Lp5/g;->m(I)V

    :cond_5
    iput-object v3, v2, Lp5/g;->j:Ljava/lang/String;

    iput-object v3, v2, Lp5/g;->k:[C

    iget-object v9, v2, Lp5/g;->h:[C

    array-length v10, v9

    iget v11, v2, Lp5/g;->i:I

    sub-int/2addr v10, v11

    if-lt v10, v8, :cond_6

    invoke-static {v4, v7, v9, v11, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v4, v2, Lp5/g;->i:I

    add-int/2addr v4, v8

    iput v4, v2, Lp5/g;->i:I

    goto :goto_1

    :cond_6
    if-lez v10, :cond_7

    invoke-static {v4, v7, v9, v11, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v7, v10

    sub-int/2addr v8, v10

    :cond_7
    invoke-virtual {v2}, Lp5/g;->g()V

    iget-object v9, v2, Lp5/g;->h:[C

    array-length v9, v9

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v9

    iget-object v10, v2, Lp5/g;->h:[C

    invoke-static {v4, v7, v10, v0, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v10, v2, Lp5/g;->i:I

    add-int/2addr v10, v9

    iput v10, v2, Lp5/g;->i:I

    add-int/2addr v7, v9

    sub-int/2addr v8, v9

    if-gtz v8, :cond_7

    :goto_1
    iput v1, p0, Lk5/b;->k:I

    invoke-virtual {v2}, Lp5/g;->i()[C

    move-result-object v1

    iget v4, v2, Lp5/g;->i:I

    array-length v9, v6

    :goto_2
    iget v7, p0, Lk5/b;->k:I

    iget v8, p0, Lk5/b;->l:I

    if-lt v7, v8, :cond_9

    invoke-virtual {p0}, Ln5/d;->E0()Z

    move-result v7

    if-eqz v7, :cond_8

    goto :goto_3

    :cond_8
    sget-object v0, Lj5/l;->m:Lj5/l;

    const-string v0, ": was expecting closing quote for a string value"

    invoke-virtual {p0, v0}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v3

    :cond_9
    :goto_3
    iget-object v7, p0, Ln5/d;->M:[C

    iget v8, p0, Lk5/b;->k:I

    add-int/lit8 v10, v8, 0x1

    iput v10, p0, Lk5/b;->k:I

    aget-char v7, v7, v8

    if-ge v7, v9, :cond_c

    aget v8, v6, v7

    if-eqz v8, :cond_c

    if-ne v7, v5, :cond_a

    iput v4, v2, Lp5/g;->i:I

    goto :goto_5

    :cond_a
    const/16 v8, 0x5c

    if-ne v7, v8, :cond_b

    invoke-virtual {p0}, Ln5/d;->C0()C

    move-result v7

    goto :goto_4

    :cond_b
    const/16 v8, 0x20

    if-ge v7, v8, :cond_c

    const-string v8, "string value"

    invoke-virtual {p0, v7, v8}, Lk5/b;->r0(ILjava/lang/String;)V

    :cond_c
    :goto_4
    array-length v8, v1

    if-lt v4, v8, :cond_d

    invoke-virtual {v2}, Lp5/g;->h()[C

    move-result-object v1

    move v4, v0

    :cond_d
    add-int/lit8 v8, v4, 0x1

    aput-char v7, v1, v4

    move v4, v8

    goto :goto_2

    :cond_e
    :goto_5
    invoke-virtual {v2}, Lp5/g;->e()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_f
    if-nez v0, :cond_10

    goto :goto_6

    :cond_10
    const/4 v1, 0x5

    iget v3, v0, Lj5/l;->j:I

    if-eq v3, v1, :cond_12

    const/4 p0, 0x6

    if-eq v3, p0, :cond_11

    const/4 p0, 0x7

    if-eq v3, p0, :cond_11

    const/16 p0, 0x8

    if-eq v3, p0, :cond_11

    iget-object v3, v0, Lj5/l;->e:Ljava/lang/String;

    goto :goto_6

    :cond_11
    invoke-virtual {v2}, Lp5/g;->e()Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    :cond_12
    iget-object p0, p0, Lk5/b;->r:Ln5/b;

    iget-object v3, p0, Ln5/b;->f:Ljava/lang/String;

    :goto_6
    return-object v3
.end method

.method public final b0()Lj5/l;
    .locals 21

    move-object/from16 v6, p0

    iget-object v0, v6, Lk5/b;->h:Lj5/l;

    sget-object v1, Lj5/l;->r:Lj5/l;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    iget-object v0, v6, Lk5/b;->s:Lj5/l;

    iput-object v2, v6, Lk5/b;->s:Lj5/l;

    sget-object v1, Lj5/l;->p:Lj5/l;

    if-ne v0, v1, :cond_0

    iget-object v1, v6, Lk5/b;->r:Ln5/b;

    iget v2, v6, Lk5/b;->p:I

    iget v3, v6, Lk5/b;->q:I

    invoke-virtual {v1, v2, v3}, Ln5/b;->f(II)Ln5/b;

    move-result-object v1

    iput-object v1, v6, Lk5/b;->r:Ln5/b;

    goto :goto_0

    :cond_0
    sget-object v1, Lj5/l;->n:Lj5/l;

    if-ne v0, v1, :cond_1

    iget-object v1, v6, Lk5/b;->r:Ln5/b;

    iget v2, v6, Lk5/b;->p:I

    iget v3, v6, Lk5/b;->q:I

    invoke-virtual {v1, v2, v3}, Ln5/b;->g(II)Ln5/b;

    move-result-object v1

    iput-object v1, v6, Lk5/b;->r:Ln5/b;

    :cond_1
    :goto_0
    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    return-object v0

    :cond_2
    const/4 v0, 0x0

    iput v0, v6, Lk5/b;->u:I

    iget-boolean v1, v6, Ln5/d;->Q:Z

    const/16 v3, 0x5c

    const/16 v4, 0x22

    const-string v5, "string value"

    const-string v7, ": was expecting closing quote for a string value"

    const/16 v8, 0x20

    if-eqz v1, :cond_8

    iput-boolean v0, v6, Ln5/d;->Q:Z

    iget v1, v6, Lk5/b;->k:I

    iget v9, v6, Lk5/b;->l:I

    iget-object v10, v6, Ln5/d;->M:[C

    :goto_1
    if-lt v1, v9, :cond_4

    iput v1, v6, Lk5/b;->k:I

    invoke-virtual/range {p0 .. p0}, Ln5/d;->E0()Z

    move-result v1

    if-eqz v1, :cond_3

    iget v1, v6, Lk5/b;->k:I

    iget v9, v6, Lk5/b;->l:I

    goto :goto_2

    :cond_3
    sget-object v0, Lj5/l;->m:Lj5/l;

    invoke-virtual {v6, v7}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v2

    :cond_4
    :goto_2
    add-int/lit8 v11, v1, 0x1

    aget-char v1, v10, v1

    if-gt v1, v3, :cond_7

    if-ne v1, v3, :cond_5

    iput v11, v6, Lk5/b;->k:I

    invoke-virtual/range {p0 .. p0}, Ln5/d;->C0()C

    iget v1, v6, Lk5/b;->k:I

    iget v9, v6, Lk5/b;->l:I

    goto :goto_1

    :cond_5
    if-gt v1, v4, :cond_7

    if-ne v1, v4, :cond_6

    iput v11, v6, Lk5/b;->k:I

    goto :goto_3

    :cond_6
    if-ge v1, v8, :cond_7

    iput v11, v6, Lk5/b;->k:I

    invoke-virtual {v6, v1, v5}, Lk5/b;->r0(ILjava/lang/String;)V

    :cond_7
    move v1, v11

    goto :goto_1

    :cond_8
    :goto_3
    iget v1, v6, Lk5/b;->k:I

    iget v9, v6, Lk5/b;->l:I

    const/16 v10, 0x9

    const/4 v11, -0x1

    const/16 v12, 0x23

    const/16 v13, 0x2f

    const/4 v14, 0x1

    const/16 v15, 0xa

    const/16 v3, 0xd

    if-lt v1, v9, :cond_9

    invoke-virtual/range {p0 .. p0}, Ln5/d;->E0()Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual/range {p0 .. p0}, Lk5/b;->f0()V

    move v1, v11

    goto/16 :goto_5

    :cond_9
    iget-object v1, v6, Ln5/d;->M:[C

    iget v9, v6, Lk5/b;->k:I

    add-int/lit8 v0, v9, 0x1

    iput v0, v6, Lk5/b;->k:I

    aget-char v1, v1, v9

    if-le v1, v8, :cond_b

    if-eq v1, v13, :cond_a

    if-ne v1, v12, :cond_16

    :cond_a
    add-int/2addr v0, v11

    iput v0, v6, Lk5/b;->k:I

    invoke-virtual/range {p0 .. p0}, Ln5/d;->P0()I

    move-result v1

    goto :goto_5

    :cond_b
    if-eq v1, v8, :cond_f

    if-ne v1, v15, :cond_c

    iget v1, v6, Lk5/b;->n:I

    add-int/2addr v1, v14

    iput v1, v6, Lk5/b;->n:I

    iput v0, v6, Lk5/b;->o:I

    goto :goto_4

    :cond_c
    if-ne v1, v3, :cond_d

    invoke-virtual/range {p0 .. p0}, Ln5/d;->L0()V

    goto :goto_4

    :cond_d
    if-ne v1, v10, :cond_e

    goto :goto_4

    :cond_e
    invoke-virtual {v6, v1}, Lk5/b;->q0(I)V

    throw v2

    :cond_f
    :goto_4
    iget v0, v6, Lk5/b;->k:I

    iget v1, v6, Lk5/b;->l:I

    if-ge v0, v1, :cond_15

    iget-object v1, v6, Ln5/d;->M:[C

    add-int/lit8 v9, v0, 0x1

    iput v9, v6, Lk5/b;->k:I

    aget-char v1, v1, v0

    if-le v1, v8, :cond_11

    if-eq v1, v13, :cond_10

    if-ne v1, v12, :cond_16

    :cond_10
    add-int/2addr v9, v11

    iput v9, v6, Lk5/b;->k:I

    invoke-virtual/range {p0 .. p0}, Ln5/d;->P0()I

    move-result v1

    goto :goto_5

    :cond_11
    if-eq v1, v8, :cond_f

    if-ne v1, v15, :cond_12

    iget v0, v6, Lk5/b;->n:I

    add-int/2addr v0, v14

    iput v0, v6, Lk5/b;->n:I

    iput v9, v6, Lk5/b;->o:I

    goto :goto_4

    :cond_12
    if-ne v1, v3, :cond_13

    invoke-virtual/range {p0 .. p0}, Ln5/d;->L0()V

    goto :goto_4

    :cond_13
    if-ne v1, v10, :cond_14

    goto :goto_4

    :cond_14
    invoke-virtual {v6, v1}, Lk5/b;->q0(I)V

    throw v2

    :cond_15
    invoke-virtual/range {p0 .. p0}, Ln5/d;->P0()I

    move-result v1

    :cond_16
    :goto_5
    if-gez v1, :cond_17

    invoke-virtual/range {p0 .. p0}, Lk5/b;->close()V

    iput-object v2, v6, Lk5/b;->h:Lj5/l;

    return-object v2

    :cond_17
    const/16 v0, 0x5d

    if-eq v1, v0, :cond_85

    const/16 v9, 0x7d

    if-ne v1, v9, :cond_18

    goto/16 :goto_2b

    :cond_18
    iget-object v4, v6, Lk5/b;->r:Ln5/b;

    iget v9, v4, Lj5/k;->b:I

    add-int/2addr v9, v14

    iput v9, v4, Lj5/k;->b:I

    iget v4, v4, Lj5/k;->a:I

    if-eqz v4, :cond_19

    if-lez v9, :cond_19

    move v4, v14

    goto :goto_6

    :cond_19
    const/4 v4, 0x0

    :goto_6
    const/16 v9, 0x2c

    iget v0, v6, Lj5/i;->e:I

    if-eqz v4, :cond_24

    if-ne v1, v9, :cond_23

    :goto_7
    iget v1, v6, Lk5/b;->k:I

    iget v4, v6, Lk5/b;->l:I

    if-ge v1, v4, :cond_20

    iget-object v4, v6, Ln5/d;->M:[C

    add-int/lit8 v9, v1, 0x1

    iput v9, v6, Lk5/b;->k:I

    aget-char v1, v4, v1

    if-le v1, v8, :cond_1b

    if-eq v1, v13, :cond_1a

    if-ne v1, v12, :cond_21

    :cond_1a
    add-int/2addr v9, v11

    iput v9, v6, Lk5/b;->k:I

    invoke-virtual/range {p0 .. p0}, Ln5/d;->K0()I

    move-result v1

    goto :goto_9

    :cond_1b
    if-ge v1, v8, :cond_1f

    if-ne v1, v15, :cond_1c

    iget v1, v6, Lk5/b;->n:I

    add-int/2addr v1, v14

    iput v1, v6, Lk5/b;->n:I

    iput v9, v6, Lk5/b;->o:I

    goto :goto_8

    :cond_1c
    if-ne v1, v3, :cond_1d

    invoke-virtual/range {p0 .. p0}, Ln5/d;->L0()V

    goto :goto_8

    :cond_1d
    if-ne v1, v10, :cond_1e

    goto :goto_8

    :cond_1e
    invoke-virtual {v6, v1}, Lk5/b;->q0(I)V

    throw v2

    :cond_1f
    :goto_8
    const/16 v9, 0x2c

    goto :goto_7

    :cond_20
    invoke-virtual/range {p0 .. p0}, Ln5/d;->K0()I

    move-result v1

    :cond_21
    :goto_9
    sget v3, Ln5/d;->R:I

    and-int/2addr v3, v0

    if-eqz v3, :cond_24

    const/16 v3, 0x5d

    if-eq v1, v3, :cond_22

    const/16 v3, 0x7d

    if-ne v1, v3, :cond_24

    :cond_22
    invoke-virtual {v6, v1}, Ln5/d;->B0(I)V

    iget-object v0, v6, Lk5/b;->h:Lj5/l;

    return-object v0

    :cond_23
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "was expecting comma to separate "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v3}, Lj5/k;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " entries"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v1, v0}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v2

    :cond_24
    iget-object v3, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v3}, Lj5/k;->c()Z

    move-result v9

    sget v3, Ln5/d;->V:I

    const/16 v4, 0x27

    iget-object v15, v6, Lk5/b;->t:Lp5/g;

    if-eqz v9, :cond_4e

    iget v11, v6, Lk5/b;->k:I

    sget-object v2, Ln5/d;->Z:[I

    iget-object v10, v6, Ln5/d;->O:Lo5/e;

    iget v12, v6, Ln5/d;->P:I

    const/16 v13, 0x22

    if-ne v1, v13, :cond_27

    :goto_a
    iget v1, v6, Lk5/b;->l:I

    if-ge v11, v1, :cond_26

    iget-object v1, v6, Ln5/d;->M:[C

    aget-char v8, v1, v11

    array-length v14, v2

    if-ge v8, v14, :cond_25

    aget v14, v2, v8

    if-eqz v14, :cond_25

    if-ne v8, v13, :cond_26

    iget v2, v6, Lk5/b;->k:I

    add-int/lit8 v8, v11, 0x1

    iput v8, v6, Lk5/b;->k:I

    sub-int/2addr v11, v2

    invoke-virtual {v10, v2, v11, v12, v1}, Lo5/e;->b(III[C)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_11

    :cond_25
    mul-int/lit8 v12, v12, 0x21

    add-int/2addr v12, v8

    add-int/lit8 v11, v11, 0x1

    const/16 v8, 0x20

    const/16 v13, 0x22

    const/4 v14, 0x1

    goto :goto_a

    :cond_26
    iget v1, v6, Lk5/b;->k:I

    iput v11, v6, Lk5/b;->k:I

    const/16 v2, 0x22

    invoke-virtual {v6, v1, v12, v2}, Ln5/d;->H0(III)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_11

    :cond_27
    if-ne v1, v4, :cond_2c

    and-int v8, v3, v0

    if-eqz v8, :cond_2c

    iget v1, v6, Lk5/b;->l:I

    if-ge v11, v1, :cond_2b

    array-length v8, v2

    :cond_28
    iget-object v13, v6, Ln5/d;->M:[C

    aget-char v14, v13, v11

    if-ne v14, v4, :cond_29

    iget v1, v6, Lk5/b;->k:I

    add-int/lit8 v2, v11, 0x1

    iput v2, v6, Lk5/b;->k:I

    sub-int/2addr v11, v1

    invoke-virtual {v10, v1, v11, v12, v13}, Lo5/e;->b(III[C)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_11

    :cond_29
    if-ge v14, v8, :cond_2a

    aget v13, v2, v14

    if-eqz v13, :cond_2a

    goto :goto_b

    :cond_2a
    mul-int/lit8 v12, v12, 0x21

    add-int/2addr v12, v14

    add-int/lit8 v11, v11, 0x1

    if-lt v11, v1, :cond_28

    :cond_2b
    :goto_b
    iget v1, v6, Lk5/b;->k:I

    iput v11, v6, Lk5/b;->k:I

    invoke-virtual {v6, v1, v12, v4}, Ln5/d;->H0(III)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_11

    :cond_2c
    sget v2, Ln5/d;->W:I

    and-int/2addr v2, v0

    if-eqz v2, :cond_4d

    sget-object v2, Lm5/b;->e:[I

    array-length v8, v2

    if-ge v1, v8, :cond_2e

    aget v11, v2, v1

    if-nez v11, :cond_2d

    const/4 v11, 0x1

    goto :goto_c

    :cond_2d
    const/4 v11, 0x0

    goto :goto_c

    :cond_2e
    int-to-char v11, v1

    invoke-static {v11}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v11

    :goto_c
    if-eqz v11, :cond_4c

    iget v1, v6, Lk5/b;->k:I

    iget v11, v6, Lk5/b;->l:I

    if-ge v1, v11, :cond_33

    :cond_2f
    iget-object v13, v6, Ln5/d;->M:[C

    aget-char v14, v13, v1

    if-ge v14, v8, :cond_31

    aget v20, v2, v14

    if-eqz v20, :cond_30

    iget v2, v6, Lk5/b;->k:I

    const/16 v19, 0x1

    add-int/lit8 v2, v2, -0x1

    iput v1, v6, Lk5/b;->k:I

    sub-int/2addr v1, v2

    invoke-virtual {v10, v2, v1, v12, v13}, Lo5/e;->b(III[C)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_11

    :cond_30
    const/16 v19, 0x1

    goto :goto_d

    :cond_31
    const/16 v19, 0x1

    int-to-char v13, v14

    invoke-static {v13}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v13

    if-nez v13, :cond_32

    iget v2, v6, Lk5/b;->k:I

    add-int/lit8 v2, v2, -0x1

    iput v1, v6, Lk5/b;->k:I

    iget-object v8, v6, Ln5/d;->M:[C

    sub-int/2addr v1, v2

    invoke-virtual {v10, v2, v1, v12, v8}, Lo5/e;->b(III[C)Ljava/lang/String;

    move-result-object v1

    goto :goto_11

    :cond_32
    :goto_d
    mul-int/lit8 v12, v12, 0x21

    add-int/2addr v12, v14

    add-int/lit8 v1, v1, 0x1

    if-lt v1, v11, :cond_2f

    :cond_33
    iget v8, v6, Lk5/b;->k:I

    const/4 v11, 0x1

    sub-int/2addr v8, v11

    iput v1, v6, Lk5/b;->k:I

    iget-object v11, v6, Ln5/d;->M:[C

    sub-int/2addr v1, v8

    invoke-virtual {v15, v11, v8, v1}, Lp5/g;->k([CII)V

    invoke-virtual {v15}, Lp5/g;->i()[C

    move-result-object v1

    iget v8, v15, Lp5/g;->i:I

    array-length v11, v2

    :goto_e
    iget v13, v6, Lk5/b;->k:I

    iget v14, v6, Lk5/b;->l:I

    if-lt v13, v14, :cond_34

    invoke-virtual/range {p0 .. p0}, Ln5/d;->E0()Z

    move-result v13

    if-nez v13, :cond_34

    goto :goto_f

    :cond_34
    iget-object v13, v6, Ln5/d;->M:[C

    iget v14, v6, Lk5/b;->k:I

    aget-char v13, v13, v14

    if-ge v13, v11, :cond_36

    aget v14, v2, v13

    if-eqz v14, :cond_35

    goto :goto_f

    :cond_35
    const/4 v14, 0x1

    const/16 v16, 0x9

    const/16 v17, 0x23

    const/16 v18, 0x2f

    goto/16 :goto_18

    :cond_36
    invoke-static {v13}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v14

    if-nez v14, :cond_35

    :goto_f
    iput v8, v15, Lp5/g;->i:I

    invoke-virtual {v15}, Lp5/g;->j()[C

    move-result-object v1

    iget v2, v15, Lp5/g;->c:I

    if-ltz v2, :cond_37

    goto :goto_10

    :cond_37
    const/4 v2, 0x0

    :goto_10
    invoke-virtual {v15}, Lp5/g;->l()I

    move-result v8

    invoke-virtual {v10, v2, v8, v12, v1}, Lo5/e;->b(III[C)Ljava/lang/String;

    move-result-object v1

    :goto_11
    iget-object v2, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v2, v1}, Ln5/b;->h(Ljava/lang/String;)V

    sget-object v1, Lj5/l;->r:Lj5/l;

    iput-object v1, v6, Lk5/b;->h:Lj5/l;

    iget v1, v6, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x4

    iget v8, v6, Lk5/b;->l:I

    if-lt v2, v8, :cond_38

    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Ln5/d;->M0(Z)I

    move-result v1

    goto/16 :goto_19

    :cond_38
    iget-object v2, v6, Ln5/d;->M:[C

    aget-char v8, v2, v1

    const/16 v10, 0x3a

    if-ne v8, v10, :cond_40

    const/4 v14, 0x1

    add-int/2addr v1, v14

    iput v1, v6, Lk5/b;->k:I

    aget-char v8, v2, v1

    const/16 v10, 0x20

    if-le v8, v10, :cond_3b

    const/16 v11, 0x2f

    if-eq v8, v11, :cond_3a

    const/16 v2, 0x23

    if-ne v8, v2, :cond_39

    goto :goto_13

    :cond_39
    add-int/2addr v1, v14

    iput v1, v6, Lk5/b;->k:I

    :goto_12
    move v1, v8

    goto/16 :goto_19

    :cond_3a
    :goto_13
    invoke-virtual {v6, v14}, Ln5/d;->M0(Z)I

    move-result v1

    goto/16 :goto_19

    :cond_3b
    if-eq v8, v10, :cond_3c

    const/16 v11, 0x9

    if-ne v8, v11, :cond_3f

    :cond_3c
    add-int/2addr v1, v14

    iput v1, v6, Lk5/b;->k:I

    aget-char v2, v2, v1

    if-le v2, v10, :cond_3f

    const/16 v8, 0x2f

    if-eq v2, v8, :cond_3e

    const/16 v8, 0x23

    if-ne v2, v8, :cond_3d

    goto :goto_14

    :cond_3d
    add-int/2addr v1, v14

    iput v1, v6, Lk5/b;->k:I

    goto/16 :goto_17

    :cond_3e
    :goto_14
    invoke-virtual {v6, v14}, Ln5/d;->M0(Z)I

    move-result v1

    goto/16 :goto_19

    :cond_3f
    invoke-virtual {v6, v14}, Ln5/d;->M0(Z)I

    move-result v1

    goto/16 :goto_19

    :cond_40
    const/16 v11, 0x20

    const/4 v14, 0x1

    if-eq v8, v11, :cond_41

    const/16 v11, 0x9

    if-ne v8, v11, :cond_42

    :cond_41
    add-int/2addr v1, v14

    iput v1, v6, Lk5/b;->k:I

    aget-char v8, v2, v1

    :cond_42
    if-ne v8, v10, :cond_4a

    iget v1, v6, Lk5/b;->k:I

    add-int/2addr v1, v14

    iput v1, v6, Lk5/b;->k:I

    aget-char v8, v2, v1

    const/16 v10, 0x20

    if-le v8, v10, :cond_45

    const/16 v11, 0x2f

    if-eq v8, v11, :cond_44

    const/16 v2, 0x23

    if-ne v8, v2, :cond_43

    goto :goto_15

    :cond_43
    add-int/2addr v1, v14

    iput v1, v6, Lk5/b;->k:I

    goto :goto_12

    :cond_44
    :goto_15
    invoke-virtual {v6, v14}, Ln5/d;->M0(Z)I

    move-result v1

    goto :goto_19

    :cond_45
    if-eq v8, v10, :cond_46

    const/16 v11, 0x9

    if-ne v8, v11, :cond_49

    :cond_46
    add-int/2addr v1, v14

    iput v1, v6, Lk5/b;->k:I

    aget-char v2, v2, v1

    if-le v2, v10, :cond_49

    const/16 v8, 0x2f

    if-eq v2, v8, :cond_48

    const/16 v8, 0x23

    if-ne v2, v8, :cond_47

    goto :goto_16

    :cond_47
    add-int/2addr v1, v14

    iput v1, v6, Lk5/b;->k:I

    goto :goto_17

    :cond_48
    :goto_16
    invoke-virtual {v6, v14}, Ln5/d;->M0(Z)I

    move-result v1

    goto :goto_19

    :cond_49
    invoke-virtual {v6, v14}, Ln5/d;->M0(Z)I

    move-result v1

    goto :goto_19

    :cond_4a
    const/4 v1, 0x0

    invoke-virtual {v6, v1}, Ln5/d;->M0(Z)I

    move-result v2

    :goto_17
    move v1, v2

    goto :goto_19

    :goto_18
    iget v4, v6, Lk5/b;->k:I

    add-int/2addr v4, v14

    iput v4, v6, Lk5/b;->k:I

    mul-int/lit8 v12, v12, 0x21

    add-int/2addr v12, v13

    add-int/lit8 v4, v8, 0x1

    aput-char v13, v1, v8

    array-length v8, v1

    if-lt v4, v8, :cond_4b

    invoke-virtual {v15}, Lp5/g;->h()[C

    move-result-object v1

    const/16 v4, 0x27

    const/4 v8, 0x0

    goto/16 :goto_e

    :cond_4b
    move v8, v4

    const/16 v4, 0x27

    goto/16 :goto_e

    :cond_4c
    const-string v0, "was expecting either valid name character (for unquoted name) or double-quote (for quoted) to start field name"

    invoke-virtual {v6, v1, v0}, Lk5/b;->p0(ILjava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_4d
    const/4 v0, 0x0

    const-string v2, "was expecting double-quote to start field name"

    invoke-virtual {v6, v1, v2}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v0

    :cond_4e
    :goto_19
    iget v2, v6, Lk5/b;->k:I

    iget v4, v6, Lk5/b;->n:I

    iput v4, v6, Lk5/b;->p:I

    iget v8, v6, Lk5/b;->o:I

    sub-int v8, v2, v8

    iput v8, v6, Lk5/b;->q:I

    const/16 v10, 0x22

    if-eq v1, v10, :cond_83

    const/16 v10, 0x39

    const/16 v11, 0x2d

    const/16 v12, 0x65

    const/16 v13, 0x30

    if-eq v1, v11, :cond_78

    const/16 v11, 0x5b

    if-eq v1, v11, :cond_76

    const/16 v11, 0x66

    const/16 v14, 0x6c

    if-eq v1, v11, :cond_73

    const/16 v11, 0x6e

    if-eq v1, v11, :cond_70

    const/16 v11, 0x74

    if-eq v1, v11, :cond_6d

    const/16 v11, 0x7b

    if-eq v1, v11, :cond_6b

    const/16 v11, 0x7d

    if-eq v1, v11, :cond_6a

    packed-switch v1, :pswitch_data_0

    const/16 v4, 0x27

    if-eq v1, v4, :cond_5f

    const/16 v3, 0x49

    sget v4, Ln5/d;->T:I

    if-eq v1, v3, :cond_5d

    const/16 v3, 0x4e

    if-eq v1, v3, :cond_5b

    const/16 v3, 0x5d

    if-eq v1, v3, :cond_59

    const/16 v3, 0x2b

    if-eq v1, v3, :cond_56

    const/16 v3, 0x2c

    if-eq v1, v3, :cond_5a

    goto/16 :goto_22

    :pswitch_0
    add-int/lit8 v3, v2, -0x1

    iget v0, v6, Lk5/b;->l:I

    if-ne v1, v13, :cond_4f

    const/4 v1, 0x0

    invoke-virtual {v6, v3, v1}, Ln5/d;->I0(IZ)Lj5/l;

    move-result-object v0

    goto/16 :goto_2a

    :cond_4f
    const/4 v1, 0x0

    const/4 v4, 0x1

    :goto_1a
    if-lt v2, v0, :cond_50

    iput v3, v6, Lk5/b;->k:I

    invoke-virtual {v6, v3, v1}, Ln5/d;->I0(IZ)Lj5/l;

    move-result-object v0

    goto/16 :goto_2a

    :cond_50
    iget-object v1, v6, Ln5/d;->M:[C

    add-int/lit8 v5, v2, 0x1

    aget-char v1, v1, v2

    if-lt v1, v13, :cond_52

    if-le v1, v10, :cond_51

    goto :goto_1b

    :cond_51
    add-int/lit8 v4, v4, 0x1

    move v2, v5

    const/4 v1, 0x0

    goto :goto_1a

    :cond_52
    :goto_1b
    const/16 v0, 0x2e

    if-eq v1, v0, :cond_55

    if-eq v1, v12, :cond_55

    const/16 v0, 0x45

    if-ne v1, v0, :cond_53

    goto :goto_1c

    :cond_53
    const/4 v0, -0x1

    add-int/2addr v5, v0

    iput v5, v6, Lk5/b;->k:I

    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0}, Lj5/k;->d()Z

    move-result v0

    if-eqz v0, :cond_54

    invoke-virtual {v6, v1}, Ln5/d;->Q0(I)V

    :cond_54
    sub-int/2addr v5, v3

    iget-object v0, v6, Ln5/d;->M:[C

    invoke-virtual {v15, v0, v3, v5}, Lp5/g;->k([CII)V

    const/4 v0, 0x0

    invoke-virtual {v6, v4, v0}, Lk5/b;->A0(IZ)Lj5/l;

    move-result-object v0

    goto/16 :goto_2a

    :cond_55
    :goto_1c
    iput v5, v6, Lk5/b;->k:I

    const/4 v7, 0x0

    move-object/from16 v0, p0

    move v2, v3

    move v3, v5

    move v5, v7

    invoke-virtual/range {v0 .. v5}, Ln5/d;->G0(IIIIZ)Lj5/l;

    move-result-object v0

    goto/16 :goto_2a

    :cond_56
    iget v0, v6, Lk5/b;->l:I

    if-lt v2, v0, :cond_58

    invoke-virtual/range {p0 .. p0}, Ln5/d;->E0()Z

    move-result v0

    if-eqz v0, :cond_57

    goto :goto_1d

    :cond_57
    sget-object v0, Lj5/l;->t:Lj5/l;

    invoke-virtual {v6, v0}, Lk5/b;->n0(Lj5/l;)V

    const/4 v0, 0x0

    throw v0

    :cond_58
    :goto_1d
    iget-object v0, v6, Ln5/d;->M:[C

    iget v1, v6, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, v6, Lk5/b;->k:I

    aget-char v0, v0, v1

    const/4 v2, 0x0

    invoke-virtual {v6, v0, v2}, Ln5/d;->D0(IZ)Lj5/l;

    move-result-object v0

    goto/16 :goto_2a

    :cond_59
    iget-object v2, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v2}, Lj5/k;->b()Z

    move-result v2

    if-nez v2, :cond_5a

    goto/16 :goto_22

    :cond_5a
    sget v2, Ln5/d;->U:I

    and-int/2addr v0, v2

    if-eqz v0, :cond_68

    iget v0, v6, Lk5/b;->k:I

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    iput v0, v6, Lk5/b;->k:I

    sget-object v0, Lj5/l;->x:Lj5/l;

    goto/16 :goto_2a

    :cond_5b
    const/4 v2, 0x1

    const-string v1, "NaN"

    invoke-virtual {v6, v2, v1}, Ln5/d;->F0(ILjava/lang/String;)V

    and-int/2addr v0, v4

    if-eqz v0, :cond_5c

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v6, v1, v2, v3}, Lk5/b;->z0(Ljava/lang/String;D)Lj5/l;

    move-result-object v0

    goto/16 :goto_2a

    :cond_5c
    const-string v0, "Non-standard token \'NaN\': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow"

    invoke-virtual {v6, v0}, Lk5/b;->l0(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_5d
    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "Infinity"

    invoke-virtual {v6, v2, v3}, Ln5/d;->F0(ILjava/lang/String;)V

    and-int/2addr v0, v4

    if-eqz v0, :cond_5e

    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    invoke-virtual {v6, v3, v0, v1}, Lk5/b;->z0(Ljava/lang/String;D)Lj5/l;

    move-result-object v0

    goto/16 :goto_2a

    :cond_5e
    const-string v0, "Non-standard token \'Infinity\': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow"

    invoke-virtual {v6, v0}, Lk5/b;->l0(Ljava/lang/String;)V

    throw v1

    :cond_5f
    const/4 v2, 0x0

    and-int/2addr v0, v3

    if-eqz v0, :cond_68

    invoke-virtual {v15}, Lp5/g;->f()[C

    move-result-object v0

    iget v1, v15, Lp5/g;->i:I

    :goto_1e
    iget v3, v6, Lk5/b;->k:I

    iget v4, v6, Lk5/b;->l:I

    if-lt v3, v4, :cond_61

    invoke-virtual/range {p0 .. p0}, Ln5/d;->E0()Z

    move-result v3

    if-eqz v3, :cond_60

    goto :goto_1f

    :cond_60
    sget-object v0, Lj5/l;->m:Lj5/l;

    invoke-virtual {v6, v7}, Lk5/b;->m0(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_61
    :goto_1f
    iget-object v3, v6, Ln5/d;->M:[C

    iget v4, v6, Lk5/b;->k:I

    add-int/lit8 v8, v4, 0x1

    iput v8, v6, Lk5/b;->k:I

    aget-char v3, v3, v4

    const/16 v4, 0x5c

    if-gt v3, v4, :cond_64

    if-ne v3, v4, :cond_62

    invoke-virtual/range {p0 .. p0}, Ln5/d;->C0()C

    move-result v3

    goto :goto_20

    :cond_62
    const/16 v8, 0x27

    if-gt v3, v8, :cond_65

    if-ne v3, v8, :cond_63

    iput v1, v15, Lp5/g;->i:I

    sget-object v0, Lj5/l;->s:Lj5/l;

    goto/16 :goto_2a

    :cond_63
    const/16 v10, 0x20

    if-ge v3, v10, :cond_66

    invoke-virtual {v6, v3, v5}, Lk5/b;->r0(ILjava/lang/String;)V

    goto :goto_21

    :cond_64
    :goto_20
    const/16 v8, 0x27

    :cond_65
    const/16 v10, 0x20

    :cond_66
    :goto_21
    array-length v11, v0

    if-lt v1, v11, :cond_67

    invoke-virtual {v15}, Lp5/g;->h()[C

    move-result-object v0

    move v1, v2

    :cond_67
    add-int/lit8 v11, v1, 0x1

    aput-char v3, v0, v1

    move v1, v11

    goto :goto_1e

    :cond_68
    :goto_22
    invoke-static {v1}, Ljava/lang/Character;->isJavaIdentifierStart(I)Z

    move-result v0

    if-eqz v0, :cond_69

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lk5/b;->s0()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Ln5/d;->J0(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_69
    const/4 v0, 0x0

    invoke-virtual/range {p0 .. p0}, Lk5/b;->s0()Ljava/lang/String;

    move-result-object v2

    const-string v3, "expected a valid value "

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v0

    :cond_6a
    const/4 v0, 0x0

    const-string v2, "expected a value"

    invoke-virtual {v6, v1, v2}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v0

    :cond_6b
    if-nez v9, :cond_6c

    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0, v4, v8}, Ln5/b;->g(II)Ln5/b;

    move-result-object v0

    iput-object v0, v6, Lk5/b;->r:Ln5/b;

    :cond_6c
    sget-object v0, Lj5/l;->n:Lj5/l;

    goto/16 :goto_2a

    :cond_6d
    add-int/lit8 v0, v2, 0x3

    iget v1, v6, Lk5/b;->l:I

    if-ge v0, v1, :cond_6f

    iget-object v0, v6, Ln5/d;->M:[C

    aget-char v1, v0, v2

    const/16 v3, 0x72

    if-ne v1, v3, :cond_6f

    const/4 v1, 0x1

    add-int/2addr v2, v1

    aget-char v3, v0, v2

    const/16 v4, 0x75

    if-ne v3, v4, :cond_6f

    add-int/2addr v2, v1

    aget-char v3, v0, v2

    if-ne v3, v12, :cond_6f

    add-int/2addr v2, v1

    aget-char v0, v0, v2

    if-lt v0, v13, :cond_6e

    const/16 v1, 0x5d

    if-eq v0, v1, :cond_6e

    const/16 v1, 0x7d

    if-ne v0, v1, :cond_6f

    :cond_6e
    iput v2, v6, Lk5/b;->k:I

    goto :goto_23

    :cond_6f
    const-string v0, "true"

    const/4 v1, 0x1

    invoke-virtual {v6, v1, v0}, Ln5/d;->F0(ILjava/lang/String;)V

    :goto_23
    sget-object v0, Lj5/l;->v:Lj5/l;

    goto/16 :goto_2a

    :cond_70
    add-int/lit8 v0, v2, 0x3

    iget v1, v6, Lk5/b;->l:I

    if-ge v0, v1, :cond_72

    iget-object v0, v6, Ln5/d;->M:[C

    aget-char v1, v0, v2

    const/16 v3, 0x75

    if-ne v1, v3, :cond_72

    const/4 v1, 0x1

    add-int/2addr v2, v1

    aget-char v3, v0, v2

    if-ne v3, v14, :cond_72

    add-int/2addr v2, v1

    aget-char v3, v0, v2

    if-ne v3, v14, :cond_72

    add-int/2addr v2, v1

    aget-char v0, v0, v2

    if-lt v0, v13, :cond_71

    const/16 v1, 0x5d

    if-eq v0, v1, :cond_71

    const/16 v1, 0x7d

    if-ne v0, v1, :cond_72

    :cond_71
    iput v2, v6, Lk5/b;->k:I

    goto :goto_24

    :cond_72
    const-string v0, "null"

    const/4 v1, 0x1

    invoke-virtual {v6, v1, v0}, Ln5/d;->F0(ILjava/lang/String;)V

    :goto_24
    sget-object v0, Lj5/l;->x:Lj5/l;

    goto/16 :goto_2a

    :cond_73
    add-int/lit8 v0, v2, 0x4

    iget v1, v6, Lk5/b;->l:I

    if-ge v0, v1, :cond_75

    iget-object v0, v6, Ln5/d;->M:[C

    aget-char v1, v0, v2

    const/16 v3, 0x61

    if-ne v1, v3, :cond_75

    const/4 v1, 0x1

    add-int/2addr v2, v1

    aget-char v3, v0, v2

    if-ne v3, v14, :cond_75

    add-int/2addr v2, v1

    aget-char v3, v0, v2

    const/16 v4, 0x73

    if-ne v3, v4, :cond_75

    add-int/2addr v2, v1

    aget-char v3, v0, v2

    if-ne v3, v12, :cond_75

    add-int/2addr v2, v1

    aget-char v0, v0, v2

    if-lt v0, v13, :cond_74

    const/16 v1, 0x5d

    if-eq v0, v1, :cond_74

    const/16 v1, 0x7d

    if-ne v0, v1, :cond_75

    :cond_74
    iput v2, v6, Lk5/b;->k:I

    goto :goto_25

    :cond_75
    const-string v0, "false"

    const/4 v1, 0x1

    invoke-virtual {v6, v1, v0}, Ln5/d;->F0(ILjava/lang/String;)V

    :goto_25
    sget-object v0, Lj5/l;->w:Lj5/l;

    goto/16 :goto_2a

    :cond_76
    if-nez v9, :cond_77

    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0, v4, v8}, Ln5/b;->f(II)Ln5/b;

    move-result-object v0

    iput-object v0, v6, Lk5/b;->r:Ln5/b;

    :cond_77
    sget-object v0, Lj5/l;->p:Lj5/l;

    goto/16 :goto_2a

    :cond_78
    add-int/lit8 v3, v2, -0x1

    iget v0, v6, Lk5/b;->l:I

    if-lt v2, v0, :cond_79

    const/4 v1, 0x1

    invoke-virtual {v6, v3, v1}, Ln5/d;->I0(IZ)Lj5/l;

    move-result-object v0

    goto/16 :goto_2a

    :cond_79
    const/4 v1, 0x1

    iget-object v4, v6, Ln5/d;->M:[C

    add-int/lit8 v5, v2, 0x1

    aget-char v2, v4, v2

    if-gt v2, v10, :cond_82

    if-ge v2, v13, :cond_7a

    goto :goto_29

    :cond_7a
    if-ne v2, v13, :cond_7b

    invoke-virtual {v6, v3, v1}, Ln5/d;->I0(IZ)Lj5/l;

    move-result-object v0

    goto :goto_2a

    :cond_7b
    move v4, v1

    :goto_26
    if-lt v5, v0, :cond_7c

    invoke-virtual {v6, v3, v1}, Ln5/d;->I0(IZ)Lj5/l;

    move-result-object v0

    goto :goto_2a

    :cond_7c
    iget-object v1, v6, Ln5/d;->M:[C

    add-int/lit8 v7, v5, 0x1

    aget-char v1, v1, v5

    if-lt v1, v13, :cond_7e

    if-le v1, v10, :cond_7d

    goto :goto_27

    :cond_7d
    add-int/lit8 v4, v4, 0x1

    move v5, v7

    const/4 v1, 0x1

    goto :goto_26

    :cond_7e
    :goto_27
    const/16 v0, 0x2e

    if-eq v1, v0, :cond_81

    if-eq v1, v12, :cond_81

    const/16 v0, 0x45

    if-ne v1, v0, :cond_7f

    goto :goto_28

    :cond_7f
    const/4 v0, -0x1

    add-int/2addr v7, v0

    iput v7, v6, Lk5/b;->k:I

    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0}, Lj5/k;->d()Z

    move-result v0

    if-eqz v0, :cond_80

    invoke-virtual {v6, v1}, Ln5/d;->Q0(I)V

    :cond_80
    sub-int/2addr v7, v3

    iget-object v0, v6, Ln5/d;->M:[C

    invoke-virtual {v15, v0, v3, v7}, Lp5/g;->k([CII)V

    const/4 v0, 0x1

    invoke-virtual {v6, v4, v0}, Lk5/b;->A0(IZ)Lj5/l;

    move-result-object v0

    goto :goto_2a

    :cond_81
    :goto_28
    iput v7, v6, Lk5/b;->k:I

    const/4 v5, 0x1

    move-object/from16 v0, p0

    move v2, v3

    move v3, v7

    invoke-virtual/range {v0 .. v5}, Ln5/d;->G0(IIIIZ)Lj5/l;

    move-result-object v0

    goto :goto_2a

    :cond_82
    :goto_29
    iput v5, v6, Lk5/b;->k:I

    const/4 v0, 0x1

    invoke-virtual {v6, v2, v0}, Ln5/d;->D0(IZ)Lj5/l;

    move-result-object v0

    goto :goto_2a

    :cond_83
    const/4 v0, 0x1

    iput-boolean v0, v6, Ln5/d;->Q:Z

    sget-object v0, Lj5/l;->s:Lj5/l;

    :goto_2a
    if-eqz v9, :cond_84

    iput-object v0, v6, Lk5/b;->s:Lj5/l;

    iget-object v0, v6, Lk5/b;->h:Lj5/l;

    return-object v0

    :cond_84
    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    return-object v0

    :cond_85
    :goto_2b
    invoke-virtual {v6, v1}, Ln5/d;->B0(I)V

    iget-object v0, v6, Lk5/b;->h:Lj5/l;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x30
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final c0()V
    .locals 1

    iget-object v0, p0, Ln5/d;->L:Ljava/io/Reader;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lk5/b;->i:Lm5/c;

    iget-boolean v0, v0, Lm5/c;->c:Z

    if-nez v0, :cond_0

    sget-object v0, Lj5/h;->i:Lj5/h;

    invoke-virtual {p0, v0}, Lj5/i;->a0(Lj5/h;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Ln5/d;->L:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Ln5/d;->L:Ljava/io/Reader;

    :cond_2
    return-void
.end method

.method public final k0()V
    .locals 7

    invoke-super {p0}, Lk5/b;->k0()V

    iget-object v0, p0, Ln5/d;->O:Lo5/e;

    iget-boolean v1, v0, Lo5/e;->l:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, v0, Lo5/e;->a:Lo5/e;

    if-eqz v1, :cond_3

    iget-boolean v3, v0, Lo5/e;->e:Z

    if-eqz v3, :cond_3

    new-instance v3, Lo5/d;

    invoke-direct {v3, v0}, Lo5/d;-><init>(Lo5/e;)V

    iget-object v1, v1, Lo5/e;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo5/d;

    iget v5, v4, Lo5/d;->a:I

    iget v6, v3, Lo5/d;->a:I

    if-ne v6, v5, :cond_1

    goto :goto_0

    :cond_1
    const/16 v5, 0x2ee0

    if-le v6, v5, :cond_2

    new-instance v3, Lo5/d;

    const/16 v5, 0x40

    new-array v5, v5, [Ljava/lang/String;

    const/16 v6, 0x20

    new-array v6, v6, [Lo5/c;

    invoke-direct {v3, v5, v6}, Lo5/d;-><init>([Ljava/lang/String;[Lo5/c;)V

    :cond_2
    invoke-virtual {v1, v4, v3}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    :goto_0
    iput-boolean v2, v0, Lo5/e;->l:Z

    :cond_3
    :goto_1
    iget-boolean v0, p0, Ln5/d;->N:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Ln5/d;->M:[C

    if-eqz v0, :cond_6

    const/4 v1, 0x0

    iput-object v1, p0, Ln5/d;->M:[C

    iget-object p0, p0, Lk5/b;->i:Lm5/c;

    iget-object v2, p0, Lm5/c;->g:[C

    if-eq v0, v2, :cond_5

    array-length v3, v0

    array-length v2, v2

    if-lt v3, v2, :cond_4

    goto :goto_2

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Trying to release buffer smaller than original"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    :goto_2
    iput-object v1, p0, Lm5/c;->g:[C

    iget-object p0, p0, Lm5/c;->d:Lp5/a;

    iget-object p0, p0, Lp5/a;->b:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->set(ILjava/lang/Object;)V

    :cond_6
    return-void
.end method
