.class public final Ln5/f;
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

.field public static final a0:[I


# instance fields
.field public final L:Lo5/b;

.field public M:[I

.field public N:Z

.field public O:Ljava/io/InputStream;

.field public P:[B

.field public final Q:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lj5/h;->s:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/f;->R:I

    sget-object v0, Lj5/h;->p:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/f;->S:I

    sget-object v0, Lj5/h;->q:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/f;->T:I

    sget-object v0, Lj5/h;->r:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/f;->U:I

    sget-object v0, Lj5/h;->m:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/f;->V:I

    sget-object v0, Lj5/h;->l:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/f;->W:I

    sget-object v0, Lj5/h;->j:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/f;->X:I

    sget-object v0, Lj5/h;->k:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    sput v0, Ln5/f;->Y:I

    sget-object v0, Lm5/b;->d:[I

    sput-object v0, Ln5/f;->Z:[I

    sget-object v0, Lm5/b;->c:[I

    sput-object v0, Ln5/f;->a0:[I

    return-void
.end method

.method public constructor <init>(Lm5/c;ILjava/io/InputStream;Lo5/b;[BIIIZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lk5/b;-><init>(Lm5/c;I)V

    const/16 p1, 0x10

    new-array p1, p1, [I

    iput-object p1, p0, Ln5/f;->M:[I

    iput-object p3, p0, Ln5/f;->O:Ljava/io/InputStream;

    iput-object p4, p0, Ln5/f;->L:Lo5/b;

    iput-object p5, p0, Ln5/f;->P:[B

    iput p6, p0, Lk5/b;->k:I

    iput p7, p0, Lk5/b;->l:I

    sub-int p1, p6, p8

    iput p1, p0, Lk5/b;->o:I

    neg-int p1, p6

    add-int/2addr p1, p8

    int-to-long p1, p1

    iput-wide p1, p0, Lk5/b;->m:J

    iput-boolean p9, p0, Ln5/f;->Q:Z

    return-void
.end method

.method public static final Q0(II)I
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    shl-int/lit8 p1, p1, 0x3

    const/4 v0, -0x1

    shl-int p1, v0, p1

    or-int/2addr p0, p1

    :goto_0
    return p0
.end method


# virtual methods
.method public final B0(I)I
    .locals 7

    and-int/lit16 p1, p1, 0xff

    const/16 v0, 0x7f

    if-le p1, v0, :cond_6

    and-int/lit16 v0, p1, 0xe0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0xc0

    if-ne v0, v4, :cond_0

    and-int/lit8 p1, p1, 0x1f

    move v0, v2

    goto :goto_0

    :cond_0
    and-int/lit16 v0, p1, 0xf0

    const/16 v4, 0xe0

    if-ne v0, v4, :cond_1

    and-int/lit8 p1, p1, 0xf

    move v0, v1

    goto :goto_0

    :cond_1
    and-int/lit16 v0, p1, 0xf8

    const/16 v4, 0xf0

    if-ne v0, v4, :cond_5

    and-int/lit8 p1, p1, 0x7

    const/4 v0, 0x3

    :goto_0
    invoke-virtual {p0}, Ln5/f;->q1()I

    move-result v4

    and-int/lit16 v5, v4, 0xc0

    const/16 v6, 0x80

    if-ne v5, v6, :cond_4

    shl-int/lit8 p1, p1, 0x6

    and-int/lit8 v4, v4, 0x3f

    or-int/2addr p1, v4

    if-le v0, v2, :cond_6

    invoke-virtual {p0}, Ln5/f;->q1()I

    move-result v2

    and-int/lit16 v4, v2, 0xc0

    if-ne v4, v6, :cond_3

    shl-int/lit8 p1, p1, 0x6

    and-int/lit8 v2, v2, 0x3f

    or-int/2addr p1, v2

    if-le v0, v1, :cond_6

    invoke-virtual {p0}, Ln5/f;->q1()I

    move-result v0

    and-int/lit16 v1, v0, 0xc0

    if-ne v1, v6, :cond_2

    shl-int/lit8 p0, p1, 0x6

    and-int/lit8 p1, v0, 0x3f

    or-int/2addr p1, p0

    goto :goto_1

    :cond_2
    and-int/lit16 p1, v0, 0xff

    invoke-virtual {p0, p1}, Ln5/f;->X0(I)V

    throw v3

    :cond_3
    and-int/lit16 p1, v2, 0xff

    invoke-virtual {p0, p1}, Ln5/f;->X0(I)V

    throw v3

    :cond_4
    and-int/lit16 p1, v4, 0xff

    invoke-virtual {p0, p1}, Ln5/f;->X0(I)V

    throw v3

    :cond_5
    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ln5/f;->W0(I)V

    throw v3

    :cond_6
    :goto_1
    return p1
.end method

.method public final C0()C
    .locals 7

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    const/4 v2, 0x0

    const-string v3, " in character escape sequence"

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lj5/l;->m:Lj5/l;

    invoke-virtual {p0, v3}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v2

    :cond_1
    :goto_0
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v4, v1, 0x1

    iput v4, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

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

    invoke-virtual {p0, v0}, Ln5/f;->B0(I)I

    move-result v0

    int-to-char v0, v0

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

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_2

    :cond_3
    sget-object v0, Lj5/l;->m:Lj5/l;

    invoke-virtual {p0, v3}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v2

    :cond_4
    :goto_2
    iget-object v4, p0, Ln5/f;->P:[B

    iget v5, p0, Lk5/b;->k:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lk5/b;->k:I

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    sget-object v5, Lm5/b;->i:[I

    aget v5, v5, v4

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
    int-to-char p0, v0

    return p0
.end method

.method public final D0(I)I
    .locals 4

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_0
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v1, v0, 0xc0

    const/16 v3, 0x80

    if-ne v1, v3, :cond_1

    and-int/lit8 p0, p1, 0x1f

    shl-int/lit8 p0, p0, 0x6

    and-int/lit8 p1, v0, 0x3f

    or-int/2addr p0, p1

    return p0

    :cond_1
    and-int/lit16 p1, v0, 0xff

    invoke-virtual {p0, p1, v2}, Ln5/f;->Y0(II)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final E0(I)I
    .locals 5

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_0
    and-int/lit8 p1, p1, 0xf

    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v1, v0, 0xc0

    const/4 v3, 0x0

    const/16 v4, 0x80

    if-ne v1, v4, :cond_3

    shl-int/lit8 p1, p1, 0x6

    and-int/lit8 v0, v0, 0x3f

    or-int/2addr p1, v0

    iget v0, p0, Lk5/b;->l:I

    if-lt v2, v0, :cond_1

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_1
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v1, v0, 0xc0

    if-ne v1, v4, :cond_2

    shl-int/lit8 p0, p1, 0x6

    and-int/lit8 p1, v0, 0x3f

    or-int/2addr p0, p1

    return p0

    :cond_2
    and-int/lit16 p1, v0, 0xff

    invoke-virtual {p0, p1, v2}, Ln5/f;->Y0(II)V

    throw v3

    :cond_3
    and-int/lit16 p1, v0, 0xff

    invoke-virtual {p0, p1, v2}, Ln5/f;->Y0(II)V

    throw v3
.end method

.method public final F0(I)I
    .locals 6

    and-int/lit8 p1, p1, 0xf

    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v1, v0, v1

    and-int/lit16 v3, v1, 0xc0

    const/4 v4, 0x0

    const/16 v5, 0x80

    if-ne v3, v5, :cond_1

    shl-int/lit8 p1, p1, 0x6

    and-int/lit8 v1, v1, 0x3f

    or-int/2addr p1, v1

    add-int/lit8 v1, v2, 0x1

    iput v1, p0, Lk5/b;->k:I

    aget-byte v0, v0, v2

    and-int/lit16 v2, v0, 0xc0

    if-ne v2, v5, :cond_0

    shl-int/lit8 p0, p1, 0x6

    and-int/lit8 p1, v0, 0x3f

    or-int/2addr p0, p1

    return p0

    :cond_0
    and-int/lit16 p1, v0, 0xff

    invoke-virtual {p0, p1, v1}, Ln5/f;->Y0(II)V

    throw v4

    :cond_1
    and-int/lit16 p1, v1, 0xff

    invoke-virtual {p0, p1, v2}, Ln5/f;->Y0(II)V

    throw v4
.end method

.method public final G0(I)I
    .locals 5

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_0
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v1, v0, 0xc0

    const/4 v3, 0x0

    const/16 v4, 0x80

    if-ne v1, v4, :cond_5

    and-int/lit8 p1, p1, 0x7

    shl-int/lit8 p1, p1, 0x6

    and-int/lit8 v0, v0, 0x3f

    or-int/2addr p1, v0

    iget v0, p0, Lk5/b;->l:I

    if-lt v2, v0, :cond_1

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_1
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v1, v0, 0xc0

    if-ne v1, v4, :cond_4

    shl-int/lit8 p1, p1, 0x6

    and-int/lit8 v0, v0, 0x3f

    or-int/2addr p1, v0

    iget v0, p0, Lk5/b;->l:I

    if-lt v2, v0, :cond_2

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_2
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v1, v0, 0xc0

    if-ne v1, v4, :cond_3

    shl-int/lit8 p0, p1, 0x6

    and-int/lit8 p1, v0, 0x3f

    or-int/2addr p0, p1

    const/high16 p1, 0x10000

    sub-int/2addr p0, p1

    return p0

    :cond_3
    and-int/lit16 p1, v0, 0xff

    invoke-virtual {p0, p1, v2}, Ln5/f;->Y0(II)V

    throw v3

    :cond_4
    and-int/lit16 p1, v0, 0xff

    invoke-virtual {p0, p1, v2}, Ln5/f;->Y0(II)V

    throw v3

    :cond_5
    and-int/lit16 p1, v0, 0xff

    invoke-virtual {p0, p1, v2}, Ln5/f;->Y0(II)V

    throw v3
.end method

.method public final H0(IZ)Lj5/l;
    .locals 3

    const/16 v0, 0x49

    const/4 v1, 0x0

    if-ne p1, v0, :cond_7

    iget p1, p0, Lk5/b;->k:I

    iget v0, p0, Lk5/b;->l:I

    if-lt p1, v0, :cond_1

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lj5/l;->u:Lj5/l;

    invoke-virtual {p0, p1}, Lk5/b;->n0(Lj5/l;)V

    throw v1

    :cond_1
    :goto_0
    iget-object p1, p0, Ln5/f;->P:[B

    iget v0, p0, Lk5/b;->k:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte p1, p1, v0

    const/16 v0, 0x4e

    if-ne p1, v0, :cond_3

    if-eqz p2, :cond_2

    const-string p1, "-INF"

    goto :goto_1

    :cond_2
    const-string p1, "+INF"

    goto :goto_1

    :cond_3
    const/16 v0, 0x6e

    if-ne p1, v0, :cond_7

    if-eqz p2, :cond_4

    const-string p1, "-Infinity"

    goto :goto_1

    :cond_4
    const-string p1, "+Infinity"

    :goto_1
    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Ln5/f;->N0(ILjava/lang/String;)V

    iget v0, p0, Lj5/i;->e:I

    sget v1, Ln5/f;->T:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_6

    if-eqz p2, :cond_5

    const-wide/high16 v0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    goto :goto_2

    :cond_5
    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    :goto_2
    invoke-virtual {p0, p1, v0, v1}, Lk5/b;->z0(Ljava/lang/String;D)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_6
    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const-string p1, "Non-standard token \'%s\': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow"

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lj5/g;

    invoke-direct {p2, p0, p1}, Lj5/g;-><init>(Lj5/i;Ljava/lang/String;)V

    throw p2

    :cond_7
    const-string p2, "expected digit (0-9) to follow minus sign, for valid numeric value"

    invoke-virtual {p0, p1, p2}, Lk5/b;->y0(ILjava/lang/String;)V

    throw v1
.end method

.method public final I0(I)Lj5/l;
    .locals 12

    const/4 v0, 0x0

    const/16 v1, 0x27

    iget v2, p0, Lj5/i;->e:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq p1, v1, :cond_a

    const/16 v1, 0x49

    sget v5, Ln5/f;->T:I

    if-eq p1, v1, :cond_8

    const/16 v1, 0x4e

    if-eq p1, v1, :cond_6

    const/16 v1, 0x5d

    if-eq p1, v1, :cond_3

    const/16 v1, 0x7d

    if-eq p1, v1, :cond_5

    const/16 v1, 0x2b

    if-eq p1, v1, :cond_0

    const/16 v0, 0x2c

    if-eq p1, v0, :cond_4

    goto/16 :goto_6

    :cond_0
    iget p1, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt p1, v1, :cond_2

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    sget-object p1, Lj5/l;->t:Lj5/l;

    invoke-virtual {p0, p1}, Lk5/b;->n0(Lj5/l;)V

    throw v3

    :cond_2
    :goto_0
    iget-object p1, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte p1, p1, v1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1, v0}, Ln5/f;->H0(IZ)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_3
    iget-object v0, p0, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0}, Lj5/k;->b()Z

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_6

    :cond_4
    sget v0, Ln5/f;->U:I

    and-int/2addr v0, v2

    if-eqz v0, :cond_5

    iget p1, p0, Lk5/b;->k:I

    sub-int/2addr p1, v4

    iput p1, p0, Lk5/b;->k:I

    sget-object p0, Lj5/l;->x:Lj5/l;

    return-object p0

    :cond_5
    const-string v0, "expected a value"

    invoke-virtual {p0, p1, v0}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v3

    :cond_6
    const-string p1, "NaN"

    invoke-virtual {p0, v4, p1}, Ln5/f;->N0(ILjava/lang/String;)V

    and-int v0, v2, v5

    if-eqz v0, :cond_7

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p0, p1, v0, v1}, Lk5/b;->z0(Ljava/lang/String;D)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_7
    const-string p1, "Non-standard token \'NaN\': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow"

    invoke-virtual {p0, p1}, Lk5/b;->l0(Ljava/lang/String;)V

    throw v3

    :cond_8
    const-string p1, "Infinity"

    invoke-virtual {p0, v4, p1}, Ln5/f;->N0(ILjava/lang/String;)V

    and-int v0, v2, v5

    if-eqz v0, :cond_9

    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    invoke-virtual {p0, p1, v0, v1}, Lk5/b;->z0(Ljava/lang/String;D)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_9
    const-string p1, "Non-standard token \'Infinity\': enable JsonParser.Feature.ALLOW_NON_NUMERIC_NUMBERS to allow"

    invoke-virtual {p0, p1}, Lk5/b;->l0(Ljava/lang/String;)V

    throw v3

    :cond_a
    sget v5, Ln5/f;->V:I

    and-int/2addr v2, v5

    if-eqz v2, :cond_1a

    iget-object v2, p0, Lk5/b;->t:Lp5/g;

    invoke-virtual {v2}, Lp5/g;->f()[C

    move-result-object p1

    iget-object v5, p0, Ln5/f;->P:[B

    move v6, v0

    :cond_b
    :goto_1
    iget v7, p0, Lk5/b;->k:I

    iget v8, p0, Lk5/b;->l:I

    if-lt v7, v8, :cond_c

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_c
    array-length v7, p1

    if-lt v6, v7, :cond_d

    invoke-virtual {v2}, Lp5/g;->h()[C

    move-result-object p1

    move v6, v0

    :cond_d
    iget v7, p0, Lk5/b;->l:I

    iget v8, p0, Lk5/b;->k:I

    array-length v9, p1

    sub-int/2addr v9, v6

    add-int/2addr v9, v8

    if-ge v9, v7, :cond_e

    move v7, v9

    :cond_e
    :goto_2
    iget v8, p0, Lk5/b;->k:I

    if-ge v8, v7, :cond_b

    add-int/lit8 v9, v8, 0x1

    iput v9, p0, Lk5/b;->k:I

    aget-byte v8, v5, v8

    and-int/lit16 v8, v8, 0xff

    sget-object v10, Ln5/f;->Z:[I

    if-eq v8, v1, :cond_10

    aget v11, v10, v8

    if-eqz v11, :cond_f

    goto :goto_3

    :cond_f
    add-int/lit8 v9, v6, 0x1

    int-to-char v8, v8

    aput-char v8, p1, v6

    move v6, v9

    goto :goto_2

    :cond_10
    :goto_3
    if-ne v8, v1, :cond_11

    iput v6, v2, Lp5/g;->i:I

    sget-object p0, Lj5/l;->s:Lj5/l;

    return-object p0

    :cond_11
    aget v7, v10, v8

    if-eq v7, v4, :cond_18

    const/4 v10, 0x2

    if-eq v7, v10, :cond_17

    const/4 v11, 0x3

    if-eq v7, v11, :cond_15

    const/4 v9, 0x4

    if-eq v7, v9, :cond_13

    const/16 p1, 0x20

    if-ge v8, p1, :cond_12

    const-string p1, "string value"

    invoke-virtual {p0, v8, p1}, Lk5/b;->r0(ILjava/lang/String;)V

    :cond_12
    invoke-virtual {p0, v8}, Ln5/f;->V0(I)V

    throw v3

    :cond_13
    invoke-virtual {p0, v8}, Ln5/f;->G0(I)I

    move-result v7

    add-int/lit8 v8, v6, 0x1

    shr-int/lit8 v9, v7, 0xa

    const v10, 0xd800

    or-int/2addr v9, v10

    int-to-char v9, v9

    aput-char v9, p1, v6

    array-length v6, p1

    if-lt v8, v6, :cond_14

    invoke-virtual {v2}, Lp5/g;->h()[C

    move-result-object p1

    move v6, v0

    goto :goto_4

    :cond_14
    move v6, v8

    :goto_4
    and-int/lit16 v7, v7, 0x3ff

    const v8, 0xdc00

    or-int/2addr v7, v8

    goto :goto_5

    :cond_15
    iget v7, p0, Lk5/b;->l:I

    sub-int/2addr v7, v9

    if-lt v7, v10, :cond_16

    invoke-virtual {p0, v8}, Ln5/f;->F0(I)I

    move-result v7

    goto :goto_5

    :cond_16
    invoke-virtual {p0, v8}, Ln5/f;->E0(I)I

    move-result v7

    goto :goto_5

    :cond_17
    invoke-virtual {p0, v8}, Ln5/f;->D0(I)I

    move-result v7

    goto :goto_5

    :cond_18
    invoke-virtual {p0}, Ln5/f;->C0()C

    move-result v7

    :goto_5
    array-length v8, p1

    if-lt v6, v8, :cond_19

    invoke-virtual {v2}, Lp5/g;->h()[C

    move-result-object p1

    move v6, v0

    :cond_19
    add-int/lit8 v8, v6, 0x1

    int-to-char v7, v7

    aput-char v7, p1, v6

    move v6, v8

    goto/16 :goto_1

    :cond_1a
    :goto_6
    invoke-static {p1}, Ljava/lang/Character;->isJavaIdentifierStart(I)Z

    move-result v0

    if-eqz v0, :cond_1b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lk5/b;->s0()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Ln5/f;->Z0(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    :cond_1b
    invoke-virtual {p0}, Lk5/b;->s0()Ljava/lang/String;

    move-result-object v0

    const-string v1, "expected a valid value "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v3
.end method

.method public final J0()Z
    .locals 5

    iget-object v0, p0, Ln5/f;->O:Ljava/io/InputStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v2, p0, Ln5/f;->P:[B

    array-length v3, v2

    if-nez v3, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0, v2, v1, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-lez v0, :cond_1

    iput v1, p0, Lk5/b;->k:I

    iput v0, p0, Lk5/b;->l:I

    iget-wide v1, p0, Lk5/b;->m:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lk5/b;->m:J

    iget v1, p0, Lk5/b;->o:I

    sub-int/2addr v1, v0

    iput v1, p0, Lk5/b;->o:I

    const/4 p0, 0x1

    return p0

    :cond_1
    invoke-virtual {p0}, Ln5/f;->c0()V

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "InputStream.read() returned 0 characters when trying to read "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Ln5/f;->P:[B

    array-length p0, p0

    const-string v2, " bytes"

    invoke-static {v1, p0, v2}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_0
    return v1
.end method

.method public final K0()V
    .locals 2

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " in "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lk5/b;->h:Lj5/l;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lk5/b;->m0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final L0()V
    .locals 4

    iget v0, p0, Lk5/b;->k:I

    add-int/lit8 v1, v0, 0x4

    iget v2, p0, Lk5/b;->l:I

    if-ge v1, v2, :cond_1

    iget-object v1, p0, Ln5/f;->P:[B

    add-int/lit8 v2, v0, 0x1

    aget-byte v0, v1, v0

    const/16 v3, 0x61

    if-ne v0, v3, :cond_1

    add-int/lit8 v0, v2, 0x1

    aget-byte v2, v1, v2

    const/16 v3, 0x6c

    if-ne v2, v3, :cond_1

    add-int/lit8 v2, v0, 0x1

    aget-byte v0, v1, v0

    const/16 v3, 0x73

    if-ne v0, v3, :cond_1

    add-int/lit8 v0, v2, 0x1

    aget-byte v2, v1, v2

    const/16 v3, 0x65

    if-ne v2, v3, :cond_1

    aget-byte v1, v1, v0

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x30

    if-lt v1, v2, :cond_0

    const/16 v2, 0x5d

    if-eq v1, v2, :cond_0

    const/16 v2, 0x7d

    if-ne v1, v2, :cond_1

    :cond_0
    iput v0, p0, Lk5/b;->k:I

    return-void

    :cond_1
    const-string v0, "false"

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Ln5/f;->O0(ILjava/lang/String;)V

    return-void
.end method

.method public final M0()V
    .locals 4

    iget v0, p0, Lk5/b;->k:I

    add-int/lit8 v1, v0, 0x3

    iget v2, p0, Lk5/b;->l:I

    if-ge v1, v2, :cond_1

    iget-object v1, p0, Ln5/f;->P:[B

    add-int/lit8 v2, v0, 0x1

    aget-byte v0, v1, v0

    const/16 v3, 0x75

    if-ne v0, v3, :cond_1

    add-int/lit8 v0, v2, 0x1

    aget-byte v2, v1, v2

    const/16 v3, 0x6c

    if-ne v2, v3, :cond_1

    add-int/lit8 v2, v0, 0x1

    aget-byte v0, v1, v0

    if-ne v0, v3, :cond_1

    aget-byte v0, v1, v2

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x30

    if-lt v0, v1, :cond_0

    const/16 v1, 0x5d

    if-eq v0, v1, :cond_0

    const/16 v1, 0x7d

    if-ne v0, v1, :cond_1

    :cond_0
    iput v2, p0, Lk5/b;->k:I

    return-void

    :cond_1
    const-string v0, "null"

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Ln5/f;->O0(ILjava/lang/String;)V

    return-void
.end method

.method public final N()Lj5/f;
    .locals 9

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->o:I

    sub-int/2addr v0, v1

    add-int/lit8 v8, v0, 0x1

    new-instance v0, Lj5/f;

    invoke-virtual {p0}, Lk5/b;->e0()Ljava/lang/Object;

    move-result-object v2

    iget-wide v3, p0, Lk5/b;->m:J

    iget v1, p0, Lk5/b;->k:I

    int-to-long v5, v1

    add-long/2addr v3, v5

    const-wide/16 v5, -0x1

    iget v7, p0, Lk5/b;->n:I

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lj5/f;-><init>(Ljava/lang/Object;JJII)V

    return-object v0
.end method

.method public final N0(ILjava/lang/String;)V
    .locals 5

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lk5/b;->k:I

    add-int/2addr v1, v0

    iget v2, p0, Lk5/b;->l:I

    if-lt v1, v2, :cond_0

    invoke-virtual {p0, p1, p2}, Ln5/f;->O0(ILjava/lang/String;)V

    return-void

    :cond_0
    iget-object v1, p0, Ln5/f;->P:[B

    iget v2, p0, Lk5/b;->k:I

    aget-byte v1, v1, v2

    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-ne v1, v2, :cond_3

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lk5/b;->k:I

    add-int/lit8 p1, p1, 0x1

    if-lt p1, v0, :cond_0

    iget-object v0, p0, Ln5/f;->P:[B

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x30

    if-lt v0, v1, :cond_2

    const/16 v1, 0x5d

    if-eq v0, v1, :cond_2

    const/16 v1, 0x7d

    if-eq v0, v1, :cond_2

    invoke-virtual {p0, v0}, Ln5/f;->B0(I)I

    move-result v0

    int-to-char v0, v0

    invoke-static {v0}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p2, v4, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lk5/b;->s0()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ln5/f;->Z0(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    :cond_2
    :goto_0
    return-void

    :cond_3
    invoke-virtual {p2, v4, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lk5/b;->s0()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ln5/f;->Z0(Ljava/lang/String;Ljava/lang/String;)V

    throw v3
.end method

.method public final O0(ILjava/lang/String;)V
    .locals 5

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    :cond_0
    iget v1, p0, Lk5/b;->k:I

    iget v2, p0, Lk5/b;->l:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_1
    iget-object v1, p0, Ln5/f;->P:[B

    iget v2, p0, Lk5/b;->k:I

    aget-byte v1, v1, v2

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

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x30

    if-lt v0, v1, :cond_4

    const/16 v1, 0x5d

    if-eq v0, v1, :cond_4

    const/16 v1, 0x7d

    if-eq v0, v1, :cond_4

    invoke-virtual {p0, v0}, Ln5/f;->B0(I)I

    move-result v0

    int-to-char v0, v0

    invoke-static {v0}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p2, v4, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lk5/b;->s0()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ln5/f;->Z0(Ljava/lang/String;Ljava/lang/String;)V

    throw v3

    :cond_4
    :goto_0
    return-void

    :cond_5
    invoke-virtual {p2, v4, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lk5/b;->s0()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ln5/f;->Z0(Ljava/lang/String;Ljava/lang/String;)V

    throw v3
.end method

.method public final P0()V
    .locals 4

    iget v0, p0, Lk5/b;->k:I

    add-int/lit8 v1, v0, 0x3

    iget v2, p0, Lk5/b;->l:I

    if-ge v1, v2, :cond_1

    iget-object v1, p0, Ln5/f;->P:[B

    add-int/lit8 v2, v0, 0x1

    aget-byte v0, v1, v0

    const/16 v3, 0x72

    if-ne v0, v3, :cond_1

    add-int/lit8 v0, v2, 0x1

    aget-byte v2, v1, v2

    const/16 v3, 0x75

    if-ne v2, v3, :cond_1

    add-int/lit8 v2, v0, 0x1

    aget-byte v0, v1, v0

    const/16 v3, 0x65

    if-ne v0, v3, :cond_1

    aget-byte v0, v1, v2

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x30

    if-lt v0, v1, :cond_0

    const/16 v1, 0x5d

    if-eq v0, v1, :cond_0

    const/16 v1, 0x7d

    if-ne v0, v1, :cond_1

    :cond_0
    iput v2, p0, Lk5/b;->k:I

    return-void

    :cond_1
    const-string v0, "true"

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Ln5/f;->O0(ILjava/lang/String;)V

    return-void
.end method

.method public final R0([CIIZI)Lj5/l;
    .locals 10

    const/4 v0, 0x0

    const/16 v1, 0x2e

    const/16 v2, 0x39

    const/16 v3, 0x30

    iget-object v4, p0, Lk5/b;->t:Lp5/g;

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne p3, v1, :cond_6

    array-length v1, p1

    if-lt p2, v1, :cond_0

    invoke-virtual {v4}, Lp5/g;->h()[C

    move-result-object p1

    move p2, v6

    :cond_0
    add-int/lit8 v1, p2, 0x1

    int-to-char v7, p3

    aput-char v7, p1, p2

    move p2, v1

    move v1, v6

    :goto_0
    iget v7, p0, Lk5/b;->k:I

    iget v8, p0, Lk5/b;->l:I

    if-lt v7, v8, :cond_1

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v7

    if-nez v7, :cond_1

    move v7, v5

    goto :goto_2

    :cond_1
    iget-object p3, p0, Ln5/f;->P:[B

    iget v7, p0, Lk5/b;->k:I

    add-int/lit8 v8, v7, 0x1

    iput v8, p0, Lk5/b;->k:I

    aget-byte p3, p3, v7

    and-int/lit16 p3, p3, 0xff

    if-lt p3, v3, :cond_4

    if-le p3, v2, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    array-length v7, p1

    if-lt p2, v7, :cond_3

    invoke-virtual {v4}, Lp5/g;->h()[C

    move-result-object p1

    move p2, v6

    :cond_3
    add-int/lit8 v7, p2, 0x1

    int-to-char v8, p3

    aput-char v8, p1, p2

    move p2, v7

    goto :goto_0

    :cond_4
    :goto_1
    move v7, v6

    :goto_2
    if-eqz v1, :cond_5

    goto :goto_3

    :cond_5
    const-string p1, "Decimal point not followed by a digit"

    invoke-virtual {p0, p3, p1}, Lk5/b;->y0(ILjava/lang/String;)V

    throw v0

    :cond_6
    move v7, v6

    :goto_3
    const/16 v1, 0x65

    if-eq p3, v1, :cond_7

    const/16 v1, 0x45

    if-ne p3, v1, :cond_11

    :cond_7
    array-length v1, p1

    if-lt p2, v1, :cond_8

    invoke-virtual {v4}, Lp5/g;->h()[C

    move-result-object p1

    move p2, v6

    :cond_8
    add-int/lit8 v1, p2, 0x1

    int-to-char p3, p3

    aput-char p3, p1, p2

    iget p2, p0, Lk5/b;->k:I

    iget p3, p0, Lk5/b;->l:I

    if-lt p2, p3, :cond_9

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_9
    iget-object p2, p0, Ln5/f;->P:[B

    iget p3, p0, Lk5/b;->k:I

    add-int/lit8 v8, p3, 0x1

    iput v8, p0, Lk5/b;->k:I

    aget-byte p2, p2, p3

    and-int/lit16 p2, p2, 0xff

    const/16 p3, 0x2d

    if-eq p2, p3, :cond_a

    const/16 p3, 0x2b

    if-ne p2, p3, :cond_d

    :cond_a
    array-length p3, p1

    if-lt v1, p3, :cond_b

    invoke-virtual {v4}, Lp5/g;->h()[C

    move-result-object p1

    move v1, v6

    :cond_b
    add-int/lit8 p3, v1, 0x1

    int-to-char p2, p2

    aput-char p2, p1, v1

    iget p2, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt p2, v1, :cond_c

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_c
    iget-object p2, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v8, v1, 0x1

    iput v8, p0, Lk5/b;->k:I

    aget-byte p2, p2, v1

    and-int/lit16 p2, p2, 0xff

    move v1, p3

    :cond_d
    move p3, p2

    move p2, v6

    :goto_4
    if-lt p3, v3, :cond_10

    if-gt p3, v2, :cond_10

    add-int/lit8 p2, p2, 0x1

    array-length v8, p1

    if-lt v1, v8, :cond_e

    invoke-virtual {v4}, Lp5/g;->h()[C

    move-result-object p1

    move v1, v6

    :cond_e
    add-int/lit8 v8, v1, 0x1

    int-to-char v9, p3

    aput-char v9, p1, v1

    iget v1, p0, Lk5/b;->k:I

    iget v9, p0, Lk5/b;->l:I

    if-lt v1, v9, :cond_f

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v1

    if-nez v1, :cond_f

    move v7, v5

    move v1, v8

    goto :goto_5

    :cond_f
    iget-object p3, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v9, v1, 0x1

    iput v9, p0, Lk5/b;->k:I

    aget-byte p3, p3, v1

    and-int/lit16 p3, p3, 0xff

    move v1, v8

    goto :goto_4

    :cond_10
    :goto_5
    if-eqz p2, :cond_13

    move p2, v1

    :cond_11
    if-nez v7, :cond_12

    iget p1, p0, Lk5/b;->k:I

    sub-int/2addr p1, v5

    iput p1, p0, Lk5/b;->k:I

    iget-object p1, p0, Lk5/b;->r:Ln5/b;

    invoke-virtual {p1}, Lj5/k;->d()Z

    move-result p1

    if-eqz p1, :cond_12

    invoke-virtual {p0, p3}, Ln5/f;->k1(I)V

    :cond_12
    iput p2, v4, Lp5/g;->i:I

    iput-boolean p4, p0, Lk5/b;->A:Z

    iput p5, p0, Lk5/b;->B:I

    iput v6, p0, Lk5/b;->u:I

    sget-object p0, Lj5/l;->u:Lj5/l;

    return-object p0

    :cond_13
    const-string p1, "Exponent indicator not followed by a digit"

    invoke-virtual {p0, p3, p1}, Lk5/b;->y0(ILjava/lang/String;)V

    throw v0
.end method

.method public final S0()Lj5/l;
    .locals 11

    iget-object v0, p0, Lk5/b;->t:Lp5/g;

    invoke-virtual {v0}, Lp5/g;->f()[C

    move-result-object v2

    const/16 v1, 0x2d

    const/4 v3, 0x0

    aput-char v1, v2, v3

    iget v1, p0, Lk5/b;->k:I

    iget v3, p0, Lk5/b;->l:I

    if-lt v1, v3, :cond_0

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_0
    iget-object v1, p0, Ln5/f;->P:[B

    iget v3, p0, Lk5/b;->k:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lk5/b;->k:I

    aget-byte v1, v1, v3

    and-int/lit16 v1, v1, 0xff

    const/16 v3, 0x39

    const/16 v4, 0x30

    const/4 v5, 0x1

    if-gt v1, v4, :cond_2

    if-eq v1, v4, :cond_1

    invoke-virtual {p0, v1, v5}, Ln5/f;->H0(IZ)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Ln5/f;->j1()I

    move-result v1

    goto :goto_0

    :cond_2
    if-le v1, v3, :cond_3

    invoke-virtual {p0, v1, v5}, Ln5/f;->H0(IZ)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_0
    int-to-char v1, v1

    aput-char v1, v2, v5

    iget v1, p0, Lk5/b;->l:I

    iget v6, p0, Lk5/b;->k:I

    array-length v7, v2

    add-int/2addr v6, v7

    const/4 v7, 0x2

    sub-int/2addr v6, v7

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v1

    move v6, v5

    :goto_1
    iget v8, p0, Lk5/b;->k:I

    if-lt v8, v1, :cond_4

    invoke-virtual {p0, v7, v6, v5, v2}, Ln5/f;->T0(IIZ[C)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_4
    iget-object v9, p0, Ln5/f;->P:[B

    add-int/lit8 v10, v8, 0x1

    iput v10, p0, Lk5/b;->k:I

    aget-byte v8, v9, v8

    and-int/lit16 v8, v8, 0xff

    if-lt v8, v4, :cond_6

    if-le v8, v3, :cond_5

    goto :goto_2

    :cond_5
    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v9, v7, 0x1

    int-to-char v8, v8

    aput-char v8, v2, v7

    move v7, v9

    goto :goto_1

    :cond_6
    :goto_2
    const/16 v1, 0x2e

    if-eq v8, v1, :cond_9

    const/16 v1, 0x65

    if-eq v8, v1, :cond_9

    const/16 v1, 0x45

    if-ne v8, v1, :cond_7

    goto :goto_3

    :cond_7
    sub-int/2addr v10, v5

    iput v10, p0, Lk5/b;->k:I

    iput v7, v0, Lp5/g;->i:I

    iget-object v0, p0, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0}, Lj5/k;->d()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p0, v8}, Ln5/f;->k1(I)V

    :cond_8
    invoke-virtual {p0, v6, v5}, Lk5/b;->A0(IZ)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_9
    :goto_3
    const/4 v5, 0x1

    move-object v1, p0

    move v3, v7

    move v4, v8

    invoke-virtual/range {v1 .. v6}, Ln5/f;->R0([CIIZI)Lj5/l;

    move-result-object p0

    return-object p0
.end method

.method public final T0(IIZ[C)Lj5/l;
    .locals 6

    move v2, p1

    move v5, p2

    move-object v1, p4

    :goto_0
    iget p1, p0, Lk5/b;->k:I

    iget p2, p0, Lk5/b;->l:I

    iget-object p4, p0, Lk5/b;->t:Lp5/g;

    if-lt p1, p2, :cond_0

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result p1

    if-nez p1, :cond_0

    iput v2, p4, Lp5/g;->i:I

    invoke-virtual {p0, v5, p3}, Lk5/b;->A0(IZ)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_0
    iget-object p1, p0, Ln5/f;->P:[B

    iget p2, p0, Lk5/b;->k:I

    add-int/lit8 v0, p2, 0x1

    iput v0, p0, Lk5/b;->k:I

    aget-byte p1, p1, p2

    and-int/lit16 v3, p1, 0xff

    const/16 p1, 0x39

    if-gt v3, p1, :cond_3

    const/16 p1, 0x30

    if-ge v3, p1, :cond_1

    goto :goto_1

    :cond_1
    array-length p1, v1

    if-lt v2, p1, :cond_2

    invoke-virtual {p4}, Lp5/g;->h()[C

    move-result-object p1

    const/4 v2, 0x0

    move-object v1, p1

    :cond_2
    add-int/lit8 p1, v2, 0x1

    int-to-char p2, v3

    aput-char p2, v1, v2

    add-int/lit8 v5, v5, 0x1

    move v2, p1

    goto :goto_0

    :cond_3
    :goto_1
    const/16 p1, 0x2e

    if-eq v3, p1, :cond_6

    const/16 p1, 0x65

    if-eq v3, p1, :cond_6

    const/16 p1, 0x45

    if-ne v3, p1, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lk5/b;->k:I

    iput v2, p4, Lp5/g;->i:I

    iget-object p1, p0, Lk5/b;->r:Ln5/b;

    invoke-virtual {p1}, Lj5/k;->d()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Ln5/f;->P:[B

    iget p2, p0, Lk5/b;->k:I

    aget-byte p1, p1, p2

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ln5/f;->k1(I)V

    :cond_5
    invoke-virtual {p0, v5, p3}, Lk5/b;->A0(IZ)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_6
    :goto_2
    move-object v0, p0

    move v4, p3

    invoke-virtual/range {v0 .. v5}, Ln5/f;->R0([CIIZI)Lj5/l;

    move-result-object p0

    return-object p0
.end method

.method public final U0(I)Lj5/l;
    .locals 10

    iget-object v0, p0, Lk5/b;->t:Lp5/g;

    invoke-virtual {v0}, Lp5/g;->f()[C

    move-result-object v2

    const/16 v1, 0x30

    if-ne p1, v1, :cond_0

    invoke-virtual {p0}, Ln5/f;->j1()I

    move-result p1

    :cond_0
    int-to-char p1, p1

    const/4 v3, 0x0

    aput-char p1, v2, v3

    iget p1, p0, Lk5/b;->l:I

    iget v4, p0, Lk5/b;->k:I

    array-length v5, v2

    add-int/2addr v4, v5

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    invoke-static {p1, v4}, Ljava/lang/Math;->min(II)I

    move-result p1

    move v4, v5

    move v6, v4

    :goto_0
    iget v7, p0, Lk5/b;->k:I

    if-lt v7, p1, :cond_1

    invoke-virtual {p0, v4, v6, v3, v2}, Ln5/f;->T0(IIZ[C)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_1
    iget-object v8, p0, Ln5/f;->P:[B

    add-int/lit8 v9, v7, 0x1

    iput v9, p0, Lk5/b;->k:I

    aget-byte v7, v8, v7

    and-int/lit16 v7, v7, 0xff

    if-lt v7, v1, :cond_3

    const/16 v8, 0x39

    if-le v7, v8, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v8, v4, 0x1

    int-to-char v7, v7

    aput-char v7, v2, v4

    move v4, v8

    goto :goto_0

    :cond_3
    :goto_1
    const/16 p1, 0x2e

    if-eq v7, p1, :cond_6

    const/16 p1, 0x65

    if-eq v7, p1, :cond_6

    const/16 p1, 0x45

    if-ne v7, p1, :cond_4

    goto :goto_2

    :cond_4
    sub-int/2addr v9, v5

    iput v9, p0, Lk5/b;->k:I

    iput v4, v0, Lp5/g;->i:I

    iget-object p1, p0, Lk5/b;->r:Ln5/b;

    invoke-virtual {p1}, Lj5/k;->d()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p0, v7}, Ln5/f;->k1(I)V

    :cond_5
    invoke-virtual {p0, v6, v3}, Lk5/b;->A0(IZ)Lj5/l;

    move-result-object p0

    return-object p0

    :cond_6
    :goto_2
    const/4 v5, 0x0

    move-object v1, p0

    move v3, v4

    move v4, v7

    invoke-virtual/range {v1 .. v6}, Ln5/f;->R0([CIIZI)Lj5/l;

    move-result-object p0

    return-object p0
.end method

.method public final V0(I)V
    .locals 2

    const/16 v0, 0x20

    const/4 v1, 0x0

    if-ge p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lk5/b;->q0(I)V

    throw v1

    :cond_0
    invoke-virtual {p0, p1}, Ln5/f;->W0(I)V

    throw v1
.end method

.method public final W0(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid UTF-8 start byte 0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lk5/b;->l0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final X0(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid UTF-8 middle byte 0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lk5/b;->l0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final Y0(II)V
    .locals 0

    iput p2, p0, Lk5/b;->k:I

    invoke-virtual {p0, p1}, Ln5/f;->X0(I)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final Z()Ljava/lang/String;
    .locals 14

    iget-object v0, p0, Lk5/b;->h:Lj5/l;

    sget-object v1, Lj5/l;->s:Lj5/l;

    const/4 v2, 0x0

    iget-object v3, p0, Lk5/b;->t:Lp5/g;

    if-ne v0, v1, :cond_13

    iget-boolean v0, p0, Ln5/f;->N:Z

    if-eqz v0, :cond_12

    const/4 v0, 0x0

    iput-boolean v0, p0, Ln5/f;->N:Z

    iget v1, p0, Lk5/b;->k:I

    iget v4, p0, Lk5/b;->l:I

    if-lt v1, v4, :cond_0

    invoke-virtual {p0}, Ln5/f;->K0()V

    iget v1, p0, Lk5/b;->k:I

    :cond_0
    invoke-virtual {v3}, Lp5/g;->f()[C

    move-result-object v4

    iget v5, p0, Lk5/b;->l:I

    array-length v6, v4

    add-int/2addr v6, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget-object v6, p0, Ln5/f;->P:[B

    move v7, v0

    :goto_0
    const/4 v8, 0x1

    const/16 v9, 0x22

    sget-object v10, Ln5/f;->Z:[I

    if-ge v1, v5, :cond_4

    aget-byte v11, v6, v1

    and-int/lit16 v11, v11, 0xff

    aget v12, v10, v11

    if-eqz v12, :cond_3

    if-ne v11, v9, :cond_4

    add-int/2addr v1, v8

    iput v1, p0, Lk5/b;->k:I

    iput v7, v3, Lp5/g;->i:I

    iget p0, v3, Lp5/g;->g:I

    if-lez p0, :cond_1

    invoke-virtual {v3}, Lp5/g;->e()Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_1
    if-nez v7, :cond_2

    const-string p0, ""

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/String;

    iget-object v1, v3, Lp5/g;->h:[C

    invoke-direct {p0, v1, v0, v7}, Ljava/lang/String;-><init>([CII)V

    :goto_1
    iput-object p0, v3, Lp5/g;->j:Ljava/lang/String;

    goto :goto_4

    :cond_3
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v8, v7, 0x1

    int-to-char v9, v11

    aput-char v9, v4, v7

    move v7, v8

    goto :goto_0

    :cond_4
    iput v1, p0, Lk5/b;->k:I

    iget-object v1, p0, Ln5/f;->P:[B

    :goto_2
    iget v5, p0, Lk5/b;->k:I

    iget v6, p0, Lk5/b;->l:I

    if-lt v5, v6, :cond_5

    invoke-virtual {p0}, Ln5/f;->K0()V

    iget v5, p0, Lk5/b;->k:I

    :cond_5
    array-length v6, v4

    if-lt v7, v6, :cond_6

    invoke-virtual {v3}, Lp5/g;->h()[C

    move-result-object v4

    move v7, v0

    :cond_6
    iget v6, p0, Lk5/b;->l:I

    array-length v11, v4

    sub-int/2addr v11, v7

    add-int/2addr v11, v5

    invoke-static {v6, v11}, Ljava/lang/Math;->min(II)I

    move-result v6

    :goto_3
    if-ge v5, v6, :cond_11

    add-int/lit8 v11, v5, 0x1

    aget-byte v5, v1, v5

    and-int/lit16 v5, v5, 0xff

    aget v12, v10, v5

    if-eqz v12, :cond_10

    iput v11, p0, Lk5/b;->k:I

    if-ne v5, v9, :cond_7

    iput v7, v3, Lp5/g;->i:I

    invoke-virtual {v3}, Lp5/g;->e()Ljava/lang/String;

    move-result-object p0

    :goto_4
    return-object p0

    :cond_7
    if-eq v12, v8, :cond_e

    const/4 v6, 0x2

    if-eq v12, v6, :cond_d

    const/4 v13, 0x3

    if-eq v12, v13, :cond_b

    const/4 v6, 0x4

    if-eq v12, v6, :cond_9

    const/16 v6, 0x20

    if-ge v5, v6, :cond_8

    const-string v6, "string value"

    invoke-virtual {p0, v5, v6}, Lk5/b;->r0(ILjava/lang/String;)V

    goto :goto_6

    :cond_8
    invoke-virtual {p0, v5}, Ln5/f;->V0(I)V

    throw v2

    :cond_9
    invoke-virtual {p0, v5}, Ln5/f;->G0(I)I

    move-result v5

    add-int/lit8 v6, v7, 0x1

    shr-int/lit8 v11, v5, 0xa

    const v12, 0xd800

    or-int/2addr v11, v12

    int-to-char v11, v11

    aput-char v11, v4, v7

    array-length v7, v4

    if-lt v6, v7, :cond_a

    invoke-virtual {v3}, Lp5/g;->h()[C

    move-result-object v4

    move v7, v0

    goto :goto_5

    :cond_a
    move v7, v6

    :goto_5
    and-int/lit16 v5, v5, 0x3ff

    const v6, 0xdc00

    or-int/2addr v5, v6

    goto :goto_6

    :cond_b
    iget v12, p0, Lk5/b;->l:I

    sub-int/2addr v12, v11

    if-lt v12, v6, :cond_c

    invoke-virtual {p0, v5}, Ln5/f;->F0(I)I

    move-result v5

    goto :goto_6

    :cond_c
    invoke-virtual {p0, v5}, Ln5/f;->E0(I)I

    move-result v5

    goto :goto_6

    :cond_d
    invoke-virtual {p0, v5}, Ln5/f;->D0(I)I

    move-result v5

    goto :goto_6

    :cond_e
    invoke-virtual {p0}, Ln5/f;->C0()C

    move-result v5

    :goto_6
    array-length v6, v4

    if-lt v7, v6, :cond_f

    invoke-virtual {v3}, Lp5/g;->h()[C

    move-result-object v4

    move v7, v0

    :cond_f
    add-int/lit8 v6, v7, 0x1

    int-to-char v5, v5

    aput-char v5, v4, v7

    move v7, v6

    goto/16 :goto_2

    :cond_10
    add-int/lit8 v12, v7, 0x1

    int-to-char v5, v5

    aput-char v5, v4, v7

    move v5, v11

    move v7, v12

    goto :goto_3

    :cond_11
    iput v5, p0, Lk5/b;->k:I

    goto/16 :goto_2

    :cond_12
    invoke-virtual {v3}, Lp5/g;->e()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    if-nez v0, :cond_14

    goto :goto_7

    :cond_14
    const/4 v1, 0x5

    iget v2, v0, Lj5/l;->j:I

    if-eq v2, v1, :cond_16

    const/4 p0, 0x6

    if-eq v2, p0, :cond_15

    const/4 p0, 0x7

    if-eq v2, p0, :cond_15

    const/16 p0, 0x8

    if-eq v2, p0, :cond_15

    iget-object v2, v0, Lj5/l;->e:Ljava/lang/String;

    goto :goto_7

    :cond_15
    invoke-virtual {v3}, Lp5/g;->e()Ljava/lang/String;

    move-result-object v2

    goto :goto_7

    :cond_16
    iget-object p0, p0, Lk5/b;->r:Ln5/b;

    iget-object v2, p0, Ln5/b;->f:Ljava/lang/String;

    :goto_7
    return-object v2
.end method

.method public final Z0(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_0
    iget p1, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt p1, v1, :cond_0

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_0
    iget-object p1, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte p1, p1, v1

    invoke-virtual {p0, p1}, Ln5/f;->B0(I)I

    move-result p1

    int-to-char p1, p1

    invoke-static {p1}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v1

    if-eqz v1, :cond_2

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

    const/4 v0, 0x1

    aput-object p2, p1, v0

    const-string p2, "Unrecognized token \'%s\': was expecting %s"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lj5/g;

    invoke-direct {p2, p0, p1}, Lj5/g;-><init>(Lj5/i;Ljava/lang/String;)V

    throw p2
.end method

.method public final a1()V
    .locals 3

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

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

.method public final b0()Lj5/l;
    .locals 18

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
    const/4 v7, 0x0

    iput v7, v6, Lk5/b;->u:I

    iget-boolean v0, v6, Ln5/f;->N:Z

    const/4 v1, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x4

    const/4 v8, 0x1

    const/16 v9, 0x22

    const/16 v10, 0x20

    if-eqz v0, :cond_c

    iput-boolean v7, v6, Ln5/f;->N:Z

    iget-object v0, v6, Ln5/f;->P:[B

    :goto_1
    iget v5, v6, Lk5/b;->k:I

    iget v11, v6, Lk5/b;->l:I

    if-lt v5, v11, :cond_3

    invoke-virtual/range {p0 .. p0}, Ln5/f;->K0()V

    iget v5, v6, Lk5/b;->k:I

    iget v11, v6, Lk5/b;->l:I

    :cond_3
    :goto_2
    if-ge v5, v11, :cond_b

    add-int/lit8 v12, v5, 0x1

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    sget-object v13, Ln5/f;->Z:[I

    aget v13, v13, v5

    if-eqz v13, :cond_a

    iput v12, v6, Lk5/b;->k:I

    if-ne v5, v9, :cond_4

    goto :goto_3

    :cond_4
    if-eq v13, v8, :cond_9

    if-eq v13, v1, :cond_8

    if-eq v13, v3, :cond_7

    if-eq v13, v4, :cond_6

    if-ge v5, v10, :cond_5

    const-string v11, "string value"

    invoke-virtual {v6, v5, v11}, Lk5/b;->r0(ILjava/lang/String;)V

    goto :goto_1

    :cond_5
    invoke-virtual {v6, v5}, Ln5/f;->V0(I)V

    throw v2

    :cond_6
    invoke-virtual/range {p0 .. p0}, Ln5/f;->g1()V

    goto :goto_1

    :cond_7
    invoke-virtual/range {p0 .. p0}, Ln5/f;->f1()V

    goto :goto_1

    :cond_8
    invoke-virtual/range {p0 .. p0}, Ln5/f;->e1()V

    goto :goto_1

    :cond_9
    invoke-virtual/range {p0 .. p0}, Ln5/f;->C0()C

    goto :goto_1

    :cond_a
    move v5, v12

    goto :goto_2

    :cond_b
    iput v5, v6, Lk5/b;->k:I

    goto :goto_1

    :cond_c
    :goto_3
    iget v0, v6, Lk5/b;->k:I

    iget v5, v6, Lk5/b;->l:I

    const/16 v11, 0xd

    const/4 v12, -0x1

    const/16 v13, 0x9

    const/16 v14, 0x23

    const/16 v15, 0xa

    const/16 v7, 0x2f

    if-lt v0, v5, :cond_d

    invoke-virtual/range {p0 .. p0}, Ln5/f;->J0()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual/range {p0 .. p0}, Lk5/b;->f0()V

    move v0, v12

    goto/16 :goto_5

    :cond_d
    iget-object v0, v6, Ln5/f;->P:[B

    iget v5, v6, Lk5/b;->k:I

    add-int/lit8 v3, v5, 0x1

    iput v3, v6, Lk5/b;->k:I

    aget-byte v0, v0, v5

    and-int/lit16 v0, v0, 0xff

    if-le v0, v10, :cond_f

    if-eq v0, v7, :cond_e

    if-ne v0, v14, :cond_1a

    :cond_e
    add-int/2addr v3, v12

    iput v3, v6, Lk5/b;->k:I

    invoke-virtual/range {p0 .. p0}, Ln5/f;->i1()I

    move-result v0

    goto :goto_5

    :cond_f
    if-eq v0, v10, :cond_13

    if-ne v0, v15, :cond_10

    iget v0, v6, Lk5/b;->n:I

    add-int/2addr v0, v8

    iput v0, v6, Lk5/b;->n:I

    iput v3, v6, Lk5/b;->o:I

    goto :goto_4

    :cond_10
    if-ne v0, v11, :cond_11

    invoke-virtual/range {p0 .. p0}, Ln5/f;->a1()V

    goto :goto_4

    :cond_11
    if-ne v0, v13, :cond_12

    goto :goto_4

    :cond_12
    invoke-virtual {v6, v0}, Lk5/b;->q0(I)V

    throw v2

    :cond_13
    :goto_4
    iget v0, v6, Lk5/b;->k:I

    iget v3, v6, Lk5/b;->l:I

    if-ge v0, v3, :cond_19

    iget-object v3, v6, Ln5/f;->P:[B

    add-int/lit8 v5, v0, 0x1

    iput v5, v6, Lk5/b;->k:I

    aget-byte v0, v3, v0

    and-int/lit16 v0, v0, 0xff

    if-le v0, v10, :cond_15

    if-eq v0, v7, :cond_14

    if-ne v0, v14, :cond_1a

    :cond_14
    add-int/2addr v5, v12

    iput v5, v6, Lk5/b;->k:I

    invoke-virtual/range {p0 .. p0}, Ln5/f;->i1()I

    move-result v0

    goto :goto_5

    :cond_15
    if-eq v0, v10, :cond_13

    if-ne v0, v15, :cond_16

    iget v0, v6, Lk5/b;->n:I

    add-int/2addr v0, v8

    iput v0, v6, Lk5/b;->n:I

    iput v5, v6, Lk5/b;->o:I

    goto :goto_4

    :cond_16
    if-ne v0, v11, :cond_17

    invoke-virtual/range {p0 .. p0}, Ln5/f;->a1()V

    goto :goto_4

    :cond_17
    if-ne v0, v13, :cond_18

    goto :goto_4

    :cond_18
    invoke-virtual {v6, v0}, Lk5/b;->q0(I)V

    throw v2

    :cond_19
    invoke-virtual/range {p0 .. p0}, Ln5/f;->i1()I

    move-result v0

    :cond_1a
    :goto_5
    if-gez v0, :cond_1b

    invoke-virtual/range {p0 .. p0}, Lk5/b;->close()V

    iput-object v2, v6, Lk5/b;->h:Lj5/l;

    return-object v2

    :cond_1b
    const/16 v3, 0x7d

    const/16 v5, 0x5d

    if-ne v0, v5, :cond_1d

    iget v0, v6, Lk5/b;->n:I

    iput v0, v6, Lk5/b;->p:I

    iget v0, v6, Lk5/b;->k:I

    iget v1, v6, Lk5/b;->o:I

    sub-int/2addr v0, v1

    iput v0, v6, Lk5/b;->q:I

    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0}, Lj5/k;->b()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    iget-object v0, v0, Ln5/b;->c:Ln5/b;

    iput-object v0, v6, Lk5/b;->r:Ln5/b;

    sget-object v0, Lj5/l;->q:Lj5/l;

    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    return-object v0

    :cond_1c
    invoke-virtual {v6, v3, v5}, Lk5/b;->o0(CI)V

    throw v2

    :cond_1d
    if-ne v0, v3, :cond_1f

    iget v0, v6, Lk5/b;->n:I

    iput v0, v6, Lk5/b;->p:I

    iget v0, v6, Lk5/b;->k:I

    iget v1, v6, Lk5/b;->o:I

    sub-int/2addr v0, v1

    iput v0, v6, Lk5/b;->q:I

    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0}, Lj5/k;->c()Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    iget-object v0, v0, Ln5/b;->c:Ln5/b;

    iput-object v0, v6, Lk5/b;->r:Ln5/b;

    sget-object v0, Lj5/l;->o:Lj5/l;

    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    return-object v0

    :cond_1e
    invoke-virtual {v6, v5, v3}, Lk5/b;->o0(CI)V

    throw v2

    :cond_1f
    iget-object v1, v6, Lk5/b;->r:Ln5/b;

    iget v4, v1, Lj5/k;->b:I

    add-int/2addr v4, v8

    iput v4, v1, Lj5/k;->b:I

    iget v1, v1, Lj5/k;->a:I

    if-eqz v1, :cond_20

    if-lez v4, :cond_20

    move v1, v8

    goto :goto_6

    :cond_20
    const/4 v1, 0x0

    :goto_6
    iget v4, v6, Lj5/i;->e:I

    if-eqz v1, :cond_2e

    const/16 v1, 0x2c

    if-ne v0, v1, :cond_2d

    :goto_7
    iget v0, v6, Lk5/b;->k:I

    iget v1, v6, Lk5/b;->l:I

    if-ge v0, v1, :cond_27

    iget-object v1, v6, Ln5/f;->P:[B

    add-int/lit8 v9, v0, 0x1

    iput v9, v6, Lk5/b;->k:I

    aget-byte v0, v1, v0

    and-int/lit16 v0, v0, 0xff

    if-le v0, v10, :cond_22

    if-eq v0, v7, :cond_21

    if-ne v0, v14, :cond_28

    :cond_21
    add-int/2addr v9, v12

    iput v9, v6, Lk5/b;->k:I

    invoke-virtual/range {p0 .. p0}, Ln5/f;->h1()I

    move-result v0

    goto :goto_9

    :cond_22
    if-eq v0, v10, :cond_26

    if-ne v0, v15, :cond_23

    iget v0, v6, Lk5/b;->n:I

    add-int/2addr v0, v8

    iput v0, v6, Lk5/b;->n:I

    iput v9, v6, Lk5/b;->o:I

    goto :goto_8

    :cond_23
    if-ne v0, v11, :cond_24

    invoke-virtual/range {p0 .. p0}, Ln5/f;->a1()V

    goto :goto_8

    :cond_24
    if-ne v0, v13, :cond_25

    goto :goto_8

    :cond_25
    invoke-virtual {v6, v0}, Lk5/b;->q0(I)V

    throw v2

    :cond_26
    :goto_8
    const/16 v9, 0x22

    goto :goto_7

    :cond_27
    invoke-virtual/range {p0 .. p0}, Ln5/f;->h1()I

    move-result v0

    :cond_28
    :goto_9
    sget v1, Ln5/f;->R:I

    and-int/2addr v1, v4

    if-eqz v1, :cond_2e

    if-eq v0, v5, :cond_29

    if-ne v0, v3, :cond_2e

    :cond_29
    if-ne v0, v3, :cond_2b

    iget v0, v6, Lk5/b;->n:I

    iput v0, v6, Lk5/b;->p:I

    iget v0, v6, Lk5/b;->k:I

    iget v1, v6, Lk5/b;->o:I

    sub-int/2addr v0, v1

    iput v0, v6, Lk5/b;->q:I

    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0}, Lj5/k;->c()Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    iget-object v0, v0, Ln5/b;->c:Ln5/b;

    iput-object v0, v6, Lk5/b;->r:Ln5/b;

    sget-object v0, Lj5/l;->o:Lj5/l;

    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    goto :goto_a

    :cond_2a
    invoke-virtual {v6, v5, v3}, Lk5/b;->o0(CI)V

    throw v2

    :cond_2b
    iget v0, v6, Lk5/b;->n:I

    iput v0, v6, Lk5/b;->p:I

    iget v0, v6, Lk5/b;->k:I

    iget v1, v6, Lk5/b;->o:I

    sub-int/2addr v0, v1

    iput v0, v6, Lk5/b;->q:I

    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0}, Lj5/k;->b()Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    iget-object v0, v0, Ln5/b;->c:Ln5/b;

    iput-object v0, v6, Lk5/b;->r:Ln5/b;

    sget-object v0, Lj5/l;->q:Lj5/l;

    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    :goto_a
    return-object v0

    :cond_2c
    invoke-virtual {v6, v3, v5}, Lk5/b;->o0(CI)V

    throw v2

    :cond_2d
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "was expecting comma to separate "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v3}, Lj5/k;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " entries"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v2

    :cond_2e
    iget-object v1, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v1}, Lj5/k;->c()Z

    move-result v1

    const/16 v9, 0x7b

    const/16 v11, 0x74

    const/16 v12, 0x6e

    const/16 v15, 0x66

    const/16 v5, 0x5b

    const/16 v3, 0x2d

    if-nez v1, :cond_36

    iget v1, v6, Lk5/b;->n:I

    iput v1, v6, Lk5/b;->p:I

    iget v2, v6, Lk5/b;->k:I

    iget v4, v6, Lk5/b;->o:I

    sub-int/2addr v2, v4

    iput v2, v6, Lk5/b;->q:I

    const/16 v4, 0x22

    if-ne v0, v4, :cond_2f

    iput-boolean v8, v6, Ln5/f;->N:Z

    sget-object v0, Lj5/l;->s:Lj5/l;

    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    goto :goto_b

    :cond_2f
    if-eq v0, v3, :cond_35

    if-eq v0, v5, :cond_34

    if-eq v0, v15, :cond_33

    if-eq v0, v12, :cond_32

    if-eq v0, v11, :cond_31

    if-eq v0, v9, :cond_30

    packed-switch v0, :pswitch_data_0

    invoke-virtual {v6, v0}, Ln5/f;->I0(I)Lj5/l;

    move-result-object v0

    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    goto :goto_b

    :pswitch_0
    invoke-virtual {v6, v0}, Ln5/f;->U0(I)Lj5/l;

    move-result-object v0

    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    goto :goto_b

    :cond_30
    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0, v1, v2}, Ln5/b;->g(II)Ln5/b;

    move-result-object v0

    iput-object v0, v6, Lk5/b;->r:Ln5/b;

    sget-object v0, Lj5/l;->n:Lj5/l;

    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    goto :goto_b

    :cond_31
    invoke-virtual/range {p0 .. p0}, Ln5/f;->P0()V

    sget-object v0, Lj5/l;->v:Lj5/l;

    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    goto :goto_b

    :cond_32
    invoke-virtual/range {p0 .. p0}, Ln5/f;->M0()V

    sget-object v0, Lj5/l;->x:Lj5/l;

    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    goto :goto_b

    :cond_33
    invoke-virtual/range {p0 .. p0}, Ln5/f;->L0()V

    sget-object v0, Lj5/l;->w:Lj5/l;

    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    goto :goto_b

    :cond_34
    iget-object v0, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0, v1, v2}, Ln5/b;->f(II)Ln5/b;

    move-result-object v0

    iput-object v0, v6, Lk5/b;->r:Ln5/b;

    sget-object v0, Lj5/l;->p:Lj5/l;

    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    goto :goto_b

    :cond_35
    invoke-virtual/range {p0 .. p0}, Ln5/f;->S0()Lj5/l;

    move-result-object v0

    iput-object v0, v6, Lk5/b;->h:Lj5/l;

    :goto_b
    return-object v0

    :cond_36
    iget v1, v6, Lk5/b;->k:I

    sget-object v17, Ln5/f;->a0:[I

    const/16 v3, 0x22

    if-eq v0, v3, :cond_53

    const/16 v3, 0x27

    const-string v5, " in field name"

    iget-object v9, v6, Ln5/f;->L:Lo5/b;

    if-ne v0, v3, :cond_49

    sget v16, Ln5/f;->V:I

    and-int v16, v16, v4

    if-eqz v16, :cond_49

    iget v0, v6, Lk5/b;->l:I

    if-lt v1, v0, :cond_38

    invoke-virtual/range {p0 .. p0}, Ln5/f;->J0()Z

    move-result v0

    if-eqz v0, :cond_37

    goto :goto_c

    :cond_37
    sget-object v0, Lj5/l;->m:Lj5/l;

    const-string v0, ": was expecting closing \'\'\' for field name"

    invoke-virtual {v6, v0}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v2

    :cond_38
    :goto_c
    iget-object v0, v6, Ln5/f;->P:[B

    iget v1, v6, Lk5/b;->k:I

    add-int/lit8 v4, v1, 0x1

    iput v4, v6, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    if-ne v0, v3, :cond_39

    goto/16 :goto_18

    :cond_39
    iget-object v1, v6, Ln5/f;->M:[I

    const/4 v4, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_d
    if-ne v0, v3, :cond_3d

    if-lez v4, :cond_3b

    array-length v0, v1

    if-lt v11, v0, :cond_3a

    array-length v0, v1

    invoke-static {v1, v0}, Lk5/b;->u0([II)[I

    move-result-object v0

    iput-object v0, v6, Ln5/f;->M:[I

    move-object v1, v0

    :cond_3a
    add-int/lit8 v0, v11, 0x1

    invoke-static {v12, v4}, Ln5/f;->Q0(II)I

    move-result v2

    aput v2, v1, v11

    move v11, v0

    :cond_3b
    invoke-virtual {v9, v1, v11}, Lo5/b;->j([II)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3c

    invoke-virtual {v6, v11, v4, v1}, Ln5/f;->l1(II[I)Ljava/lang/String;

    move-result-object v0

    :goto_e
    move-object v1, v0

    const/4 v0, 0x0

    const/16 v9, 0x2d

    const/16 v11, 0x5b

    goto/16 :goto_1d

    :cond_3c
    const/16 v9, 0x2d

    const/16 v11, 0x5b

    goto/16 :goto_1b

    :cond_3d
    aget v16, v17, v0

    if-eqz v16, :cond_44

    const/16 v3, 0x22

    if-eq v0, v3, :cond_44

    const/16 v3, 0x5c

    if-eq v0, v3, :cond_3e

    const-string v3, "name"

    invoke-virtual {v6, v0, v3}, Lk5/b;->r0(ILjava/lang/String;)V

    goto :goto_f

    :cond_3e
    invoke-virtual/range {p0 .. p0}, Ln5/f;->C0()C

    move-result v0

    :goto_f
    const/16 v3, 0x7f

    if-le v0, v3, :cond_44

    const/4 v3, 0x4

    if-lt v4, v3, :cond_40

    array-length v3, v1

    if-lt v11, v3, :cond_3f

    array-length v3, v1

    invoke-static {v1, v3}, Lk5/b;->u0([II)[I

    move-result-object v1

    iput-object v1, v6, Ln5/f;->M:[I

    :cond_3f
    add-int/lit8 v3, v11, 0x1

    aput v12, v1, v11

    move v11, v3

    const/4 v4, 0x0

    const/4 v12, 0x0

    :cond_40
    shl-int/lit8 v3, v12, 0x8

    const/16 v12, 0x800

    if-ge v0, v12, :cond_41

    shr-int/lit8 v12, v0, 0x6

    or-int/lit16 v12, v12, 0xc0

    or-int/2addr v3, v12

    add-int/lit8 v4, v4, 0x1

    :goto_10
    move v12, v3

    goto :goto_11

    :cond_41
    shr-int/lit8 v12, v0, 0xc

    or-int/lit16 v12, v12, 0xe0

    or-int/2addr v3, v12

    add-int/lit8 v4, v4, 0x1

    const/4 v12, 0x4

    if-lt v4, v12, :cond_43

    array-length v4, v1

    if-lt v11, v4, :cond_42

    array-length v4, v1

    invoke-static {v1, v4}, Lk5/b;->u0([II)[I

    move-result-object v1

    iput-object v1, v6, Ln5/f;->M:[I

    :cond_42
    add-int/lit8 v4, v11, 0x1

    aput v3, v1, v11

    move v11, v4

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_43
    shl-int/lit8 v3, v3, 0x8

    shr-int/lit8 v12, v0, 0x6

    and-int/lit8 v12, v12, 0x3f

    or-int/lit16 v12, v12, 0x80

    or-int/2addr v3, v12

    add-int/2addr v4, v8

    goto :goto_10

    :goto_11
    and-int/lit8 v0, v0, 0x3f

    or-int/lit16 v0, v0, 0x80

    :cond_44
    const/4 v3, 0x4

    if-ge v4, v3, :cond_45

    add-int/lit8 v4, v4, 0x1

    shl-int/lit8 v3, v12, 0x8

    or-int/2addr v0, v3

    move v12, v0

    goto :goto_12

    :cond_45
    array-length v3, v1

    if-lt v11, v3, :cond_46

    array-length v3, v1

    invoke-static {v1, v3}, Lk5/b;->u0([II)[I

    move-result-object v1

    iput-object v1, v6, Ln5/f;->M:[I

    :cond_46
    add-int/lit8 v3, v11, 0x1

    aput v12, v1, v11

    move v12, v0

    move v11, v3

    move v4, v8

    :goto_12
    iget v0, v6, Lk5/b;->k:I

    iget v3, v6, Lk5/b;->l:I

    if-lt v0, v3, :cond_48

    invoke-virtual/range {p0 .. p0}, Ln5/f;->J0()Z

    move-result v0

    if-eqz v0, :cond_47

    goto :goto_13

    :cond_47
    sget-object v0, Lj5/l;->m:Lj5/l;

    invoke-virtual {v6, v5}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v2

    :cond_48
    :goto_13
    iget-object v0, v6, Ln5/f;->P:[B

    iget v3, v6, Lk5/b;->k:I

    add-int/lit8 v15, v3, 0x1

    iput v15, v6, Lk5/b;->k:I

    aget-byte v0, v0, v3

    and-int/lit16 v0, v0, 0xff

    const/16 v3, 0x27

    const/16 v15, 0x66

    goto/16 :goto_d

    :cond_49
    sget v1, Ln5/f;->W:I

    and-int/2addr v1, v4

    if-eqz v1, :cond_52

    sget-object v1, Lm5/b;->f:[I

    aget v3, v1, v0

    if-nez v3, :cond_51

    iget-object v3, v6, Ln5/f;->M:[I

    const/4 v4, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_14
    const/4 v15, 0x4

    if-ge v4, v15, :cond_4a

    add-int/lit8 v4, v4, 0x1

    shl-int/lit8 v12, v12, 0x8

    or-int/2addr v0, v12

    move v12, v0

    goto :goto_15

    :cond_4a
    array-length v4, v3

    if-lt v11, v4, :cond_4b

    array-length v4, v3

    invoke-static {v3, v4}, Lk5/b;->u0([II)[I

    move-result-object v3

    iput-object v3, v6, Ln5/f;->M:[I

    :cond_4b
    add-int/lit8 v4, v11, 0x1

    aput v12, v3, v11

    move v12, v0

    move v11, v4

    move v4, v8

    :goto_15
    iget v0, v6, Lk5/b;->k:I

    iget v15, v6, Lk5/b;->l:I

    if-lt v0, v15, :cond_4d

    invoke-virtual/range {p0 .. p0}, Ln5/f;->J0()Z

    move-result v0

    if-eqz v0, :cond_4c

    goto :goto_16

    :cond_4c
    sget-object v0, Lj5/l;->m:Lj5/l;

    invoke-virtual {v6, v5}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v2

    :cond_4d
    :goto_16
    iget-object v0, v6, Ln5/f;->P:[B

    iget v15, v6, Lk5/b;->k:I

    aget-byte v0, v0, v15

    and-int/lit16 v0, v0, 0xff

    aget v16, v1, v0

    if-eqz v16, :cond_50

    if-lez v4, :cond_4f

    array-length v0, v3

    if-lt v11, v0, :cond_4e

    array-length v0, v3

    invoke-static {v3, v0}, Lk5/b;->u0([II)[I

    move-result-object v0

    iput-object v0, v6, Ln5/f;->M:[I

    move-object v3, v0

    :cond_4e
    add-int/lit8 v0, v11, 0x1

    aput v12, v3, v11

    move v11, v0

    :cond_4f
    invoke-virtual {v9, v3, v11}, Lo5/b;->j([II)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3c

    invoke-virtual {v6, v11, v4, v3}, Ln5/f;->l1(II[I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_e

    :cond_50
    add-int/lit8 v15, v15, 0x1

    iput v15, v6, Lk5/b;->k:I

    goto :goto_14

    :cond_51
    const-string v1, "was expecting either valid name character (for unquoted name) or double-quote (for quoted) to start field name"

    invoke-virtual {v6, v0, v1}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v2

    :cond_52
    invoke-virtual {v6, v0}, Ln5/f;->B0(I)I

    move-result v0

    int-to-char v0, v0

    const-string v1, "was expecting double-quote to start field name"

    invoke-virtual {v6, v0, v1}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v2

    :cond_53
    add-int/lit8 v0, v1, 0xd

    iget v3, v6, Lk5/b;->l:I

    if-le v0, v3, :cond_57

    if-lt v1, v3, :cond_55

    invoke-virtual/range {p0 .. p0}, Ln5/f;->J0()Z

    move-result v0

    if-eqz v0, :cond_54

    goto :goto_17

    :cond_54
    sget-object v0, Lj5/l;->m:Lj5/l;

    const-string v0, ": was expecting closing \'\"\' for name"

    invoke-virtual {v6, v0}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v2

    :cond_55
    :goto_17
    iget-object v0, v6, Ln5/f;->P:[B

    iget v1, v6, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, v6, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v3, v0, 0xff

    const/16 v0, 0x22

    if-ne v3, v0, :cond_56

    :goto_18
    const/16 v9, 0x2d

    const/16 v11, 0x5b

    goto/16 :goto_1a

    :cond_56
    iget-object v5, v6, Ln5/f;->M:[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    const/16 v9, 0x2d

    const/16 v11, 0x5b

    invoke-virtual/range {v0 .. v5}, Ln5/f;->r1(IIII[I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_57
    const/16 v9, 0x2d

    const/16 v11, 0x5b

    iget-object v0, v6, Ln5/f;->P:[B

    add-int/lit8 v2, v1, 0x1

    iput v2, v6, Lk5/b;->k:I

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    aget v3, v17, v1

    if-nez v3, :cond_7a

    add-int/lit8 v3, v2, 0x1

    iput v3, v6, Lk5/b;->k:I

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    aget v4, v17, v2

    if-nez v4, :cond_78

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v2

    add-int/lit8 v2, v3, 0x1

    iput v2, v6, Lk5/b;->k:I

    aget-byte v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    aget v4, v17, v3

    if-nez v4, :cond_76

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v3

    add-int/lit8 v3, v2, 0x1

    iput v3, v6, Lk5/b;->k:I

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    aget v4, v17, v2

    if-nez v4, :cond_74

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v2

    add-int/lit8 v2, v3, 0x1

    iput v2, v6, Lk5/b;->k:I

    aget-byte v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    aget v4, v17, v3

    if-nez v4, :cond_72

    add-int/lit8 v4, v2, 0x1

    iput v4, v6, Lk5/b;->k:I

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    aget v5, v17, v2

    if-eqz v5, :cond_59

    const/16 v5, 0x22

    if-ne v2, v5, :cond_58

    invoke-virtual {v6, v1, v3, v8}, Ln5/f;->n1(III)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_58
    invoke-virtual {v6, v1, v3, v2, v8}, Ln5/f;->t1(IIII)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_59
    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v4, 0x1

    iput v3, v6, Lk5/b;->k:I

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    aget v5, v17, v4

    if-eqz v5, :cond_5b

    const/16 v5, 0x22

    if-ne v4, v5, :cond_5a

    const/4 v0, 0x2

    invoke-virtual {v6, v1, v2, v0}, Ln5/f;->n1(III)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_5a
    const/4 v0, 0x2

    invoke-virtual {v6, v1, v2, v4, v0}, Ln5/f;->t1(IIII)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_5b
    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v4

    add-int/lit8 v4, v3, 0x1

    iput v4, v6, Lk5/b;->k:I

    aget-byte v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    aget v5, v17, v3

    if-eqz v5, :cond_5d

    const/16 v5, 0x22

    if-ne v3, v5, :cond_5c

    const/4 v0, 0x3

    invoke-virtual {v6, v1, v2, v0}, Ln5/f;->n1(III)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_5c
    const/4 v0, 0x3

    invoke-virtual {v6, v1, v2, v3, v0}, Ln5/f;->t1(IIII)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_5d
    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v4, 0x1

    iput v3, v6, Lk5/b;->k:I

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    aget v5, v17, v4

    if-eqz v5, :cond_5f

    const/16 v5, 0x22

    if-ne v4, v5, :cond_5e

    const/4 v0, 0x4

    invoke-virtual {v6, v1, v2, v0}, Ln5/f;->n1(III)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_5e
    const/4 v0, 0x4

    invoke-virtual {v6, v1, v2, v4, v0}, Ln5/f;->t1(IIII)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_5f
    add-int/lit8 v5, v3, 0x1

    iput v5, v6, Lk5/b;->k:I

    aget-byte v3, v0, v3

    and-int/lit16 v12, v3, 0xff

    aget v3, v17, v12

    if-eqz v3, :cond_61

    const/16 v3, 0x22

    if-ne v12, v3, :cond_60

    invoke-virtual {v6, v1, v2, v4, v8}, Ln5/f;->o1(IIII)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_60
    const/4 v5, 0x1

    move-object/from16 v0, p0

    move v3, v4

    move v4, v12

    invoke-virtual/range {v0 .. v5}, Ln5/f;->u1(IIIII)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_61
    shl-int/lit8 v3, v4, 0x8

    or-int/2addr v3, v12

    add-int/lit8 v4, v5, 0x1

    iput v4, v6, Lk5/b;->k:I

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    aget v12, v17, v5

    if-eqz v12, :cond_63

    const/16 v12, 0x22

    if-ne v5, v12, :cond_62

    const/4 v0, 0x2

    invoke-virtual {v6, v1, v2, v3, v0}, Ln5/f;->o1(IIII)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_62
    const/4 v12, 0x2

    move-object/from16 v0, p0

    move v4, v5

    move v5, v12

    invoke-virtual/range {v0 .. v5}, Ln5/f;->u1(IIIII)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_63
    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v3, v5

    add-int/lit8 v5, v4, 0x1

    iput v5, v6, Lk5/b;->k:I

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    aget v12, v17, v4

    if-eqz v12, :cond_65

    const/16 v12, 0x22

    if-ne v4, v12, :cond_64

    const/4 v0, 0x3

    invoke-virtual {v6, v1, v2, v3, v0}, Ln5/f;->o1(IIII)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_64
    const/4 v5, 0x3

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Ln5/f;->u1(IIIII)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_65
    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v3, v4

    add-int/lit8 v4, v5, 0x1

    iput v4, v6, Lk5/b;->k:I

    aget-byte v4, v0, v5

    and-int/lit16 v4, v4, 0xff

    aget v5, v17, v4

    if-eqz v5, :cond_67

    const/16 v5, 0x22

    if-ne v4, v5, :cond_66

    const/4 v0, 0x4

    invoke-virtual {v6, v1, v2, v3, v0}, Ln5/f;->o1(IIII)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_66
    const/4 v5, 0x4

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Ln5/f;->u1(IIIII)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_67
    iget-object v5, v6, Ln5/f;->M:[I

    const/4 v12, 0x0

    aput v1, v5, v12

    aput v2, v5, v8

    const/4 v1, 0x2

    aput v3, v5, v1

    move v3, v4

    const/4 v1, 0x3

    :goto_19
    iget v2, v6, Lk5/b;->k:I

    add-int/lit8 v4, v2, 0x4

    iget v5, v6, Lk5/b;->l:I

    if-gt v4, v5, :cond_71

    add-int/lit8 v4, v2, 0x1

    iput v4, v6, Lk5/b;->k:I

    aget-byte v2, v0, v2

    and-int/lit16 v5, v2, 0xff

    aget v2, v17, v5

    if-eqz v2, :cond_69

    const/16 v2, 0x22

    if-ne v5, v2, :cond_68

    iget-object v0, v6, Ln5/f;->M:[I

    invoke-virtual {v6, v1, v3, v8, v0}, Ln5/f;->p1(III[I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_68
    iget-object v12, v6, Ln5/f;->M:[I

    const/4 v4, 0x1

    move-object/from16 v0, p0

    move v2, v3

    move v3, v5

    move-object v5, v12

    invoke-virtual/range {v0 .. v5}, Ln5/f;->r1(IIII[I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_69
    shl-int/lit8 v2, v3, 0x8

    or-int/2addr v2, v5

    add-int/lit8 v3, v4, 0x1

    iput v3, v6, Lk5/b;->k:I

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    aget v5, v17, v4

    if-eqz v5, :cond_6b

    const/16 v5, 0x22

    if-ne v4, v5, :cond_6a

    iget-object v0, v6, Ln5/f;->M:[I

    const/4 v3, 0x2

    invoke-virtual {v6, v1, v2, v3, v0}, Ln5/f;->p1(III[I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_6a
    iget-object v5, v6, Ln5/f;->M:[I

    const/4 v12, 0x2

    move-object/from16 v0, p0

    move v3, v4

    move v4, v12

    invoke-virtual/range {v0 .. v5}, Ln5/f;->r1(IIII[I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_6b
    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v4

    add-int/lit8 v4, v3, 0x1

    iput v4, v6, Lk5/b;->k:I

    aget-byte v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    aget v5, v17, v3

    if-eqz v5, :cond_6d

    const/16 v5, 0x22

    if-ne v3, v5, :cond_6c

    iget-object v0, v6, Ln5/f;->M:[I

    const/4 v3, 0x3

    invoke-virtual {v6, v1, v2, v3, v0}, Ln5/f;->p1(III[I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_6c
    iget-object v5, v6, Ln5/f;->M:[I

    const/4 v4, 0x3

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Ln5/f;->r1(IIII[I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_6d
    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v4, 0x1

    iput v3, v6, Lk5/b;->k:I

    aget-byte v3, v0, v4

    and-int/lit16 v3, v3, 0xff

    aget v4, v17, v3

    if-eqz v4, :cond_6f

    const/16 v4, 0x22

    if-ne v3, v4, :cond_6e

    iget-object v0, v6, Ln5/f;->M:[I

    const/4 v3, 0x4

    invoke-virtual {v6, v1, v2, v3, v0}, Ln5/f;->p1(III[I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_6e
    iget-object v5, v6, Ln5/f;->M:[I

    const/4 v4, 0x4

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Ln5/f;->r1(IIII[I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1b

    :cond_6f
    iget-object v4, v6, Ln5/f;->M:[I

    array-length v5, v4

    if-lt v1, v5, :cond_70

    invoke-static {v4, v1}, Lk5/b;->u0([II)[I

    move-result-object v4

    iput-object v4, v6, Ln5/f;->M:[I

    :cond_70
    iget-object v4, v6, Ln5/f;->M:[I

    add-int/lit8 v5, v1, 0x1

    aput v2, v4, v1

    move v1, v5

    goto/16 :goto_19

    :cond_71
    iget-object v5, v6, Ln5/f;->M:[I

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Ln5/f;->r1(IIII[I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1b

    :cond_72
    const/16 v0, 0x22

    if-ne v3, v0, :cond_73

    const/4 v2, 0x4

    invoke-virtual {v6, v1, v2}, Ln5/f;->m1(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    :cond_73
    const/4 v2, 0x4

    invoke-virtual {v6, v1, v3, v2}, Ln5/f;->s1(III)Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    :cond_74
    const/16 v0, 0x22

    if-ne v2, v0, :cond_75

    const/4 v3, 0x3

    invoke-virtual {v6, v1, v3}, Ln5/f;->m1(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    :cond_75
    const/4 v3, 0x3

    invoke-virtual {v6, v1, v2, v3}, Ln5/f;->s1(III)Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    :cond_76
    const/16 v0, 0x22

    if-ne v3, v0, :cond_77

    const/4 v2, 0x2

    invoke-virtual {v6, v1, v2}, Ln5/f;->m1(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    :cond_77
    const/4 v2, 0x2

    invoke-virtual {v6, v1, v3, v2}, Ln5/f;->s1(III)Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    :cond_78
    const/16 v0, 0x22

    if-ne v2, v0, :cond_79

    invoke-virtual {v6, v1, v8}, Ln5/f;->m1(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    :cond_79
    invoke-virtual {v6, v1, v2, v8}, Ln5/f;->s1(III)Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    :cond_7a
    const/16 v0, 0x22

    if-ne v1, v0, :cond_7b

    :goto_1a
    const-string v0, ""

    :goto_1b
    move-object v1, v0

    :goto_1c
    const/4 v0, 0x0

    goto :goto_1d

    :cond_7b
    const/4 v0, 0x0

    invoke-virtual {v6, v0, v1, v0}, Ln5/f;->s1(III)Ljava/lang/String;

    move-result-object v1

    :goto_1d
    iget-object v2, v6, Lk5/b;->r:Ln5/b;

    invoke-virtual {v2, v1}, Ln5/b;->h(Ljava/lang/String;)V

    sget-object v1, Lj5/l;->r:Lj5/l;

    iput-object v1, v6, Lk5/b;->h:Lj5/l;

    iget v1, v6, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x4

    iget v3, v6, Lk5/b;->l:I

    if-lt v2, v3, :cond_7c

    invoke-virtual {v6, v0}, Ln5/f;->b1(Z)I

    move-result v0

    goto/16 :goto_23

    :cond_7c
    iget-object v0, v6, Ln5/f;->P:[B

    aget-byte v2, v0, v1

    const/16 v3, 0x3a

    if-ne v2, v3, :cond_84

    add-int/2addr v1, v8

    iput v1, v6, Lk5/b;->k:I

    aget-byte v2, v0, v1

    if-le v2, v10, :cond_7f

    if-eq v2, v7, :cond_7e

    if-ne v2, v14, :cond_7d

    goto :goto_1f

    :cond_7d
    add-int/2addr v1, v8

    iput v1, v6, Lk5/b;->k:I

    :goto_1e
    move v0, v2

    goto/16 :goto_23

    :cond_7e
    :goto_1f
    invoke-virtual {v6, v8}, Ln5/f;->b1(Z)I

    move-result v0

    goto/16 :goto_23

    :cond_7f
    if-eq v2, v10, :cond_80

    if-ne v2, v13, :cond_83

    :cond_80
    add-int/2addr v1, v8

    iput v1, v6, Lk5/b;->k:I

    aget-byte v0, v0, v1

    if-le v0, v10, :cond_83

    if-eq v0, v7, :cond_82

    if-ne v0, v14, :cond_81

    goto :goto_20

    :cond_81
    add-int/2addr v1, v8

    iput v1, v6, Lk5/b;->k:I

    goto :goto_23

    :cond_82
    :goto_20
    invoke-virtual {v6, v8}, Ln5/f;->b1(Z)I

    move-result v0

    goto :goto_23

    :cond_83
    invoke-virtual {v6, v8}, Ln5/f;->b1(Z)I

    move-result v0

    goto :goto_23

    :cond_84
    if-eq v2, v10, :cond_85

    if-ne v2, v13, :cond_86

    :cond_85
    add-int/2addr v1, v8

    iput v1, v6, Lk5/b;->k:I

    aget-byte v2, v0, v1

    :cond_86
    if-ne v2, v3, :cond_8e

    iget v1, v6, Lk5/b;->k:I

    add-int/2addr v1, v8

    iput v1, v6, Lk5/b;->k:I

    aget-byte v2, v0, v1

    if-le v2, v10, :cond_89

    if-eq v2, v7, :cond_88

    if-ne v2, v14, :cond_87

    goto :goto_21

    :cond_87
    add-int/2addr v1, v8

    iput v1, v6, Lk5/b;->k:I

    goto :goto_1e

    :cond_88
    :goto_21
    invoke-virtual {v6, v8}, Ln5/f;->b1(Z)I

    move-result v0

    goto :goto_23

    :cond_89
    if-eq v2, v10, :cond_8a

    if-ne v2, v13, :cond_8d

    :cond_8a
    add-int/2addr v1, v8

    iput v1, v6, Lk5/b;->k:I

    aget-byte v0, v0, v1

    if-le v0, v10, :cond_8d

    if-eq v0, v7, :cond_8c

    if-ne v0, v14, :cond_8b

    goto :goto_22

    :cond_8b
    add-int/2addr v1, v8

    iput v1, v6, Lk5/b;->k:I

    goto :goto_23

    :cond_8c
    :goto_22
    invoke-virtual {v6, v8}, Ln5/f;->b1(Z)I

    move-result v0

    goto :goto_23

    :cond_8d
    invoke-virtual {v6, v8}, Ln5/f;->b1(Z)I

    move-result v0

    goto :goto_23

    :cond_8e
    const/4 v0, 0x0

    invoke-virtual {v6, v0}, Ln5/f;->b1(Z)I

    move-result v0

    :goto_23
    iget v1, v6, Lk5/b;->n:I

    iput v1, v6, Lk5/b;->p:I

    iget v1, v6, Lk5/b;->k:I

    iget v2, v6, Lk5/b;->o:I

    sub-int/2addr v1, v2

    iput v1, v6, Lk5/b;->q:I

    const/16 v1, 0x22

    if-ne v0, v1, :cond_8f

    iput-boolean v8, v6, Ln5/f;->N:Z

    sget-object v0, Lj5/l;->s:Lj5/l;

    iput-object v0, v6, Lk5/b;->s:Lj5/l;

    iget-object v0, v6, Lk5/b;->h:Lj5/l;

    return-object v0

    :cond_8f
    if-eq v0, v9, :cond_95

    if-eq v0, v11, :cond_94

    const/16 v1, 0x66

    if-eq v0, v1, :cond_93

    const/16 v1, 0x6e

    if-eq v0, v1, :cond_92

    const/16 v1, 0x74

    if-eq v0, v1, :cond_91

    const/16 v1, 0x7b

    if-eq v0, v1, :cond_90

    packed-switch v0, :pswitch_data_1

    invoke-virtual {v6, v0}, Ln5/f;->I0(I)Lj5/l;

    move-result-object v0

    goto :goto_24

    :pswitch_1
    invoke-virtual {v6, v0}, Ln5/f;->U0(I)Lj5/l;

    move-result-object v0

    goto :goto_24

    :cond_90
    sget-object v0, Lj5/l;->n:Lj5/l;

    goto :goto_24

    :cond_91
    invoke-virtual/range {p0 .. p0}, Ln5/f;->P0()V

    sget-object v0, Lj5/l;->v:Lj5/l;

    goto :goto_24

    :cond_92
    invoke-virtual/range {p0 .. p0}, Ln5/f;->M0()V

    sget-object v0, Lj5/l;->x:Lj5/l;

    goto :goto_24

    :cond_93
    invoke-virtual/range {p0 .. p0}, Ln5/f;->L0()V

    sget-object v0, Lj5/l;->w:Lj5/l;

    goto :goto_24

    :cond_94
    sget-object v0, Lj5/l;->p:Lj5/l;

    goto :goto_24

    :cond_95
    invoke-virtual/range {p0 .. p0}, Ln5/f;->S0()Lj5/l;

    move-result-object v0

    :goto_24
    iput-object v0, v6, Lk5/b;->s:Lj5/l;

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

    :pswitch_data_1
    .packed-switch 0x30
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public final b1(Z)I
    .locals 5

    :cond_0
    :goto_0
    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2

    invoke-virtual {p0}, Ln5/f;->J0()Z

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
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    const/16 v4, 0x20

    if-le v0, v4, :cond_8

    const/16 v3, 0x2f

    if-ne v0, v3, :cond_3

    invoke-virtual {p0}, Ln5/f;->c1()V

    goto :goto_0

    :cond_3
    const/16 v3, 0x23

    if-ne v0, v3, :cond_5

    iget v3, p0, Lj5/i;->e:I

    sget v4, Ln5/f;->Y:I

    and-int/2addr v3, v4

    if-nez v3, :cond_4

    const/4 v3, 0x0

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Ln5/f;->d1()V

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
    if-eq v0, v4, :cond_0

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

    invoke-virtual {p0}, Ln5/f;->a1()V

    goto :goto_0

    :cond_a
    const/16 v1, 0x9

    if-ne v0, v1, :cond_b

    goto/16 :goto_0

    :cond_b
    invoke-virtual {p0, v0}, Lk5/b;->q0(I)V

    throw v2
.end method

.method public final c0()V
    .locals 1

    iget-object v0, p0, Ln5/f;->O:Ljava/io/InputStream;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lk5/b;->i:Lm5/c;

    iget-boolean v0, v0, Lm5/c;->c:Z

    if-nez v0, :cond_0

    sget-object v0, Lj5/h;->i:Lj5/h;

    invoke-virtual {p0, v0}, Lj5/i;->a0(Lj5/h;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Ln5/f;->O:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Ln5/f;->O:Ljava/io/InputStream;

    :cond_2
    return-void
.end method

.method public final c1()V
    .locals 9

    iget v0, p0, Lj5/i;->e:I

    sget v1, Ln5/f;->X:I

    and-int/2addr v0, v1

    const/4 v1, 0x0

    const/16 v2, 0x2f

    if-eqz v0, :cond_e

    iget v0, p0, Lk5/b;->k:I

    iget v3, p0, Lk5/b;->l:I

    const-string v4, " in a comment"

    if-lt v0, v3, :cond_1

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v4}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    iget-object v0, p0, Ln5/f;->P:[B

    iget v3, p0, Lk5/b;->k:I

    add-int/lit8 v5, v3, 0x1

    iput v5, p0, Lk5/b;->k:I

    aget-byte v0, v0, v3

    and-int/lit16 v0, v0, 0xff

    if-ne v0, v2, :cond_2

    invoke-virtual {p0}, Ln5/f;->d1()V

    goto :goto_3

    :cond_2
    const/16 v3, 0x2a

    if-ne v0, v3, :cond_d

    sget-object v5, Lm5/b;->g:[I

    :cond_3
    :goto_1
    iget v0, p0, Lk5/b;->k:I

    iget v6, p0, Lk5/b;->l:I

    if-lt v0, v6, :cond_4

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    iget-object v0, p0, Ln5/f;->P:[B

    iget v6, p0, Lk5/b;->k:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lk5/b;->k:I

    aget-byte v0, v0, v6

    and-int/lit16 v0, v0, 0xff

    aget v6, v5, v0

    if-eqz v6, :cond_3

    const/4 v8, 0x2

    if-eq v6, v8, :cond_c

    const/4 v8, 0x3

    if-eq v6, v8, :cond_b

    const/4 v8, 0x4

    if-eq v6, v8, :cond_a

    const/16 v8, 0xa

    if-eq v6, v8, :cond_9

    const/16 v8, 0xd

    if-eq v6, v8, :cond_8

    if-ne v6, v3, :cond_7

    iget v0, p0, Lk5/b;->l:I

    if-lt v7, v0, :cond_6

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {p0, v4}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v1

    :cond_6
    :goto_2
    iget-object v0, p0, Ln5/f;->P:[B

    iget v6, p0, Lk5/b;->k:I

    aget-byte v0, v0, v6

    if-ne v0, v2, :cond_3

    add-int/lit8 v6, v6, 0x1

    iput v6, p0, Lk5/b;->k:I

    :goto_3
    return-void

    :cond_7
    invoke-virtual {p0, v0}, Ln5/f;->V0(I)V

    throw v1

    :cond_8
    invoke-virtual {p0}, Ln5/f;->a1()V

    goto :goto_1

    :cond_9
    iget v0, p0, Lk5/b;->n:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lk5/b;->n:I

    iput v7, p0, Lk5/b;->o:I

    goto :goto_1

    :cond_a
    invoke-virtual {p0}, Ln5/f;->g1()V

    goto :goto_1

    :cond_b
    invoke-virtual {p0}, Ln5/f;->f1()V

    goto :goto_1

    :cond_c
    invoke-virtual {p0}, Ln5/f;->e1()V

    goto :goto_1

    :cond_d
    const-string v2, "was expecting either \'*\' or \'/\' for a comment"

    invoke-virtual {p0, v0, v2}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v1

    :cond_e
    const-string v0, "maybe a (non-standard) comment? (not recognized as one since Feature \'ALLOW_COMMENTS\' not enabled for parser)"

    invoke-virtual {p0, v2, v0}, Lk5/b;->p0(ILjava/lang/String;)V

    throw v1
.end method

.method public final d1()V
    .locals 5

    sget-object v0, Lm5/b;->g:[I

    :cond_0
    :goto_0
    iget v1, p0, Lk5/b;->k:I

    iget v2, p0, Lk5/b;->l:I

    if-lt v1, v2, :cond_2

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    return-void

    :cond_2
    :goto_1
    iget-object v1, p0, Ln5/f;->P:[B

    iget v2, p0, Lk5/b;->k:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lk5/b;->k:I

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    aget v2, v0, v1

    if-eqz v2, :cond_0

    const/4 v4, 0x2

    if-eq v2, v4, :cond_8

    const/4 v4, 0x3

    if-eq v2, v4, :cond_7

    const/4 v4, 0x4

    if-eq v2, v4, :cond_6

    const/16 v4, 0xa

    if-eq v2, v4, :cond_5

    const/16 v3, 0xd

    if-eq v2, v3, :cond_4

    const/16 v3, 0x2a

    if-eq v2, v3, :cond_0

    if-ltz v2, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p0, v1}, Ln5/f;->V0(I)V

    const/4 p0, 0x0

    throw p0

    :cond_4
    invoke-virtual {p0}, Ln5/f;->a1()V

    return-void

    :cond_5
    iget v0, p0, Lk5/b;->n:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lk5/b;->n:I

    iput v3, p0, Lk5/b;->o:I

    return-void

    :cond_6
    invoke-virtual {p0}, Ln5/f;->g1()V

    goto :goto_0

    :cond_7
    invoke-virtual {p0}, Ln5/f;->f1()V

    goto :goto_0

    :cond_8
    invoke-virtual {p0}, Ln5/f;->e1()V

    goto :goto_0
.end method

.method public final e1()V
    .locals 4

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_0
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v1, v0, 0xc0

    const/16 v3, 0x80

    if-ne v1, v3, :cond_1

    return-void

    :cond_1
    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0, v2}, Ln5/f;->Y0(II)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final f1()V
    .locals 5

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_0
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v1, v0, 0xc0

    const/4 v3, 0x0

    const/16 v4, 0x80

    if-ne v1, v4, :cond_3

    iget v0, p0, Lk5/b;->l:I

    if-lt v2, v0, :cond_1

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_1
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v1, v0, 0xc0

    if-ne v1, v4, :cond_2

    return-void

    :cond_2
    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0, v2}, Ln5/f;->Y0(II)V

    throw v3

    :cond_3
    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0, v2}, Ln5/f;->Y0(II)V

    throw v3
.end method

.method public final g1()V
    .locals 5

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_0
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v1, v0, 0xc0

    const/4 v3, 0x0

    const/16 v4, 0x80

    if-ne v1, v4, :cond_5

    iget v0, p0, Lk5/b;->l:I

    if-lt v2, v0, :cond_1

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_1
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v1, v0, 0xc0

    if-ne v1, v4, :cond_4

    iget v0, p0, Lk5/b;->l:I

    if-lt v2, v0, :cond_2

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_2
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v1, v0, 0xc0

    if-ne v1, v4, :cond_3

    return-void

    :cond_3
    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0, v2}, Ln5/f;->Y0(II)V

    throw v3

    :cond_4
    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0, v2}, Ln5/f;->Y0(II)V

    throw v3

    :cond_5
    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0, v2}, Ln5/f;->Y0(II)V

    throw v3
.end method

.method public final h1()I
    .locals 4

    :cond_0
    :goto_0
    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_2

    invoke-virtual {p0}, Ln5/f;->J0()Z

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
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    const/16 v3, 0x20

    if-le v0, v3, :cond_6

    const/16 v2, 0x2f

    if-ne v0, v2, :cond_3

    invoke-virtual {p0}, Ln5/f;->c1()V

    goto :goto_0

    :cond_3
    const/16 v2, 0x23

    if-ne v0, v2, :cond_5

    iget v2, p0, Lj5/i;->e:I

    sget v3, Ln5/f;->Y:I

    and-int/2addr v2, v3

    if-nez v2, :cond_4

    const/4 v1, 0x0

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Ln5/f;->d1()V

    :goto_2
    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    return v0

    :cond_6
    if-eq v0, v3, :cond_0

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

    invoke-virtual {p0}, Ln5/f;->a1()V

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

.method public final i1()I
    .locals 4

    :cond_0
    :goto_0
    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_2

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lk5/b;->f0()V

    const/4 p0, -0x1

    return p0

    :cond_2
    :goto_1
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    const/16 v3, 0x20

    if-le v0, v3, :cond_6

    const/16 v2, 0x2f

    if-ne v0, v2, :cond_3

    invoke-virtual {p0}, Ln5/f;->c1()V

    goto :goto_0

    :cond_3
    const/16 v2, 0x23

    if-ne v0, v2, :cond_5

    iget v2, p0, Lj5/i;->e:I

    sget v3, Ln5/f;->Y:I

    and-int/2addr v2, v3

    if-nez v2, :cond_4

    const/4 v1, 0x0

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Ln5/f;->d1()V

    :goto_2
    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    return v0

    :cond_6
    if-eq v0, v3, :cond_0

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

    invoke-virtual {p0}, Ln5/f;->a1()V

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

.method public final j1()I
    .locals 6

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    const/16 v2, 0x30

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v0

    if-nez v0, :cond_0

    return v2

    :cond_0
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    if-lt v0, v2, :cond_8

    const/16 v3, 0x39

    if-le v0, v3, :cond_1

    goto :goto_2

    :cond_1
    iget v4, p0, Lj5/i;->e:I

    sget v5, Ln5/f;->S:I

    and-int/2addr v4, v5

    if-eqz v4, :cond_7

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lk5/b;->k:I

    if-ne v0, v2, :cond_6

    :cond_2
    iget v1, p0, Lk5/b;->k:I

    iget v4, p0, Lk5/b;->l:I

    if-lt v1, v4, :cond_3

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result v1

    if-eqz v1, :cond_6

    :cond_3
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    if-lt v0, v2, :cond_5

    if-le v0, v3, :cond_4

    goto :goto_0

    :cond_4
    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lk5/b;->k:I

    if-eq v0, v2, :cond_2

    goto :goto_1

    :cond_5
    :goto_0
    return v2

    :cond_6
    :goto_1
    return v0

    :cond_7
    const-string v0, "Invalid numeric value: Leading zeroes not allowed"

    invoke-virtual {p0, v0}, Lk5/b;->l0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_8
    :goto_2
    return v2
.end method

.method public final k0()V
    .locals 14

    invoke-super {p0}, Lk5/b;->k0()V

    iget-object v0, p0, Ln5/f;->L:Lo5/b;

    iget-object v1, v0, Lo5/b;->a:Lo5/b;

    if-eqz v1, :cond_2

    iget-boolean v2, v0, Lo5/b;->o:Z

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    if-eqz v2, :cond_2

    new-instance v2, Lo5/a;

    invoke-direct {v2, v0}, Lo5/a;-><init>(Lo5/b;)V

    iget-object v1, v1, Lo5/b;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo5/a;

    iget v5, v4, Lo5/a;->b:I

    iget v6, v2, Lo5/a;->b:I

    if-ne v6, v5, :cond_0

    goto :goto_0

    :cond_0
    const/16 v5, 0x1770

    if-le v6, v5, :cond_1

    const/16 v13, 0x200

    const/4 v9, 0x4

    new-instance v2, Lo5/a;

    new-array v10, v13, [I

    const/16 v5, 0x80

    new-array v11, v5, [Ljava/lang/String;

    const/16 v12, 0x1c0

    const/16 v8, 0x40

    move-object v7, v2

    invoke-direct/range {v7 .. v13}, Lo5/a;-><init>(II[I[Ljava/lang/String;II)V

    :cond_1
    invoke-virtual {v1, v4, v2}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    :goto_0
    iput-boolean v3, v0, Lo5/b;->o:Z

    :cond_2
    iget-boolean v0, p0, Ln5/f;->Q:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Ln5/f;->P:[B

    if-eqz v0, :cond_3

    sget-object v1, Lk5/b;->C:[B

    iput-object v1, p0, Ln5/f;->P:[B

    iget-object p0, p0, Lk5/b;->i:Lm5/c;

    invoke-virtual {p0, v0}, Lm5/c;->b([B)V

    :cond_3
    return-void
.end method

.method public final k1(I)V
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
    invoke-virtual {p0}, Ln5/f;->a1()V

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

.method public final l1(II[I)Ljava/lang/String;
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    shl-int/lit8 v4, v1, 0x2

    const/4 v5, 0x4

    sub-int/2addr v4, v5

    add-int/2addr v4, v2

    const/4 v7, 0x3

    if-ge v2, v5, :cond_0

    add-int/lit8 v8, v1, -0x1

    aget v9, v3, v8

    rsub-int/lit8 v10, v2, 0x4

    shl-int/2addr v10, v7

    shl-int v10, v9, v10

    aput v10, v3, v8

    goto :goto_0

    :cond_0
    const/4 v9, 0x0

    :goto_0
    iget-object v8, v0, Lk5/b;->t:Lp5/g;

    invoke-virtual {v8}, Lp5/g;->f()[C

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_1
    if-ge v11, v4, :cond_10

    shr-int/lit8 v13, v11, 0x2

    aget v13, v3, v13

    and-int/lit8 v14, v11, 0x3

    rsub-int/lit8 v14, v14, 0x3

    shl-int/2addr v14, v7

    shr-int/2addr v13, v14

    and-int/lit16 v13, v13, 0xff

    add-int/lit8 v11, v11, 0x1

    const/16 v14, 0x7f

    if-le v13, v14, :cond_d

    and-int/lit16 v14, v13, 0xe0

    const/16 v5, 0xc0

    const/16 v16, 0x0

    const/4 v6, 0x1

    if-ne v14, v5, :cond_1

    and-int/lit8 v5, v13, 0x1f

    move v13, v6

    goto :goto_2

    :cond_1
    and-int/lit16 v5, v13, 0xf0

    const/16 v14, 0xe0

    if-ne v5, v14, :cond_2

    and-int/lit8 v5, v13, 0xf

    const/4 v13, 0x2

    goto :goto_2

    :cond_2
    and-int/lit16 v5, v13, 0xf8

    const/16 v14, 0xf0

    if-ne v5, v14, :cond_c

    and-int/lit8 v5, v13, 0x7

    move v13, v7

    :goto_2
    add-int v14, v11, v13

    if-gt v14, v4, :cond_b

    shr-int/lit8 v14, v11, 0x2

    aget v14, v3, v14

    and-int/lit8 v17, v11, 0x3

    rsub-int/lit8 v17, v17, 0x3

    shl-int/lit8 v17, v17, 0x3

    shr-int v14, v14, v17

    add-int/lit8 v11, v11, 0x1

    and-int/lit16 v15, v14, 0xc0

    const/16 v7, 0x80

    if-ne v15, v7, :cond_a

    shl-int/lit8 v5, v5, 0x6

    and-int/lit8 v14, v14, 0x3f

    or-int/2addr v5, v14

    if-le v13, v6, :cond_6

    shr-int/lit8 v6, v11, 0x2

    aget v6, v3, v6

    and-int/lit8 v14, v11, 0x3

    const/4 v15, 0x3

    rsub-int/lit8 v14, v14, 0x3

    shl-int/2addr v14, v15

    shr-int/2addr v6, v14

    add-int/lit8 v11, v11, 0x1

    and-int/lit16 v14, v6, 0xc0

    if-ne v14, v7, :cond_5

    shl-int/lit8 v5, v5, 0x6

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v5, v6

    const/4 v6, 0x2

    if-le v13, v6, :cond_4

    shr-int/lit8 v6, v11, 0x2

    aget v6, v3, v6

    and-int/lit8 v14, v11, 0x3

    const/4 v15, 0x3

    rsub-int/lit8 v14, v14, 0x3

    shl-int/2addr v14, v15

    shr-int/2addr v6, v14

    add-int/lit8 v11, v11, 0x1

    and-int/lit16 v14, v6, 0xc0

    if-ne v14, v7, :cond_3

    shl-int/lit8 v5, v5, 0x6

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v5, v6

    goto :goto_3

    :cond_3
    and-int/lit16 v1, v6, 0xff

    invoke-virtual {v0, v1}, Ln5/f;->X0(I)V

    throw v16

    :cond_4
    const/4 v15, 0x3

    goto :goto_4

    :cond_5
    invoke-virtual {v0, v6}, Ln5/f;->X0(I)V

    throw v16

    :cond_6
    const/4 v15, 0x3

    :goto_3
    const/4 v6, 0x2

    :goto_4
    if-le v13, v6, :cond_9

    const/high16 v6, 0x10000

    sub-int/2addr v5, v6

    array-length v7, v10

    if-lt v12, v7, :cond_8

    iget-object v7, v8, Lp5/g;->h:[C

    array-length v10, v7

    shr-int/lit8 v13, v10, 0x1

    add-int/2addr v13, v10

    if-le v13, v6, :cond_7

    shr-int/lit8 v6, v10, 0x2

    add-int v13, v6, v10

    :cond_7
    invoke-static {v7, v13}, Ljava/util/Arrays;->copyOf([CI)[C

    move-result-object v6

    iput-object v6, v8, Lp5/g;->h:[C

    move-object v10, v6

    :cond_8
    add-int/lit8 v6, v12, 0x1

    shr-int/lit8 v7, v5, 0xa

    const v13, 0xd800

    add-int/2addr v7, v13

    int-to-char v7, v7

    aput-char v7, v10, v12

    and-int/lit16 v5, v5, 0x3ff

    const v7, 0xdc00

    or-int v13, v5, v7

    move v12, v6

    goto :goto_5

    :cond_9
    move v13, v5

    goto :goto_5

    :cond_a
    invoke-virtual {v0, v14}, Ln5/f;->X0(I)V

    throw v16

    :cond_b
    sget-object v1, Lj5/l;->m:Lj5/l;

    const-string v1, " in field name"

    invoke-virtual {v0, v1}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v16

    :cond_c
    invoke-virtual {v0, v13}, Ln5/f;->W0(I)V

    throw v16

    :cond_d
    move v15, v7

    :goto_5
    array-length v5, v10

    if-lt v12, v5, :cond_f

    iget-object v5, v8, Lp5/g;->h:[C

    array-length v6, v5

    shr-int/lit8 v7, v6, 0x1

    add-int/2addr v7, v6

    const/high16 v10, 0x10000

    if-le v7, v10, :cond_e

    shr-int/lit8 v7, v6, 0x2

    add-int/2addr v7, v6

    :cond_e
    invoke-static {v5, v7}, Ljava/util/Arrays;->copyOf([CI)[C

    move-result-object v5

    iput-object v5, v8, Lp5/g;->h:[C

    move-object v10, v5

    :cond_f
    add-int/lit8 v5, v12, 0x1

    int-to-char v6, v13

    aput-char v6, v10, v12

    move v12, v5

    move v7, v15

    const/4 v5, 0x4

    goto/16 :goto_1

    :cond_10
    new-instance v4, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {v4, v10, v5, v12}, Ljava/lang/String;-><init>([CII)V

    const/4 v5, 0x4

    if-ge v2, v5, :cond_11

    add-int/lit8 v2, v1, -0x1

    aput v9, v3, v2

    :cond_11
    iget-object v0, v0, Ln5/f;->L:Lo5/b;

    invoke-virtual {v0, v4, v3, v1}, Lo5/b;->e(Ljava/lang/String;[II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final m1(II)Ljava/lang/String;
    .locals 2

    invoke-static {p1, p2}, Ln5/f;->Q0(II)I

    move-result p1

    iget-object v0, p0, Ln5/f;->L:Lo5/b;

    invoke-virtual {v0, p1}, Lo5/b;->g(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Ln5/f;->M:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    invoke-virtual {p0, p1, p2, v0}, Ln5/f;->l1(II[I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final n1(III)Ljava/lang/String;
    .locals 2

    invoke-static {p2, p3}, Ln5/f;->Q0(II)I

    move-result p2

    iget-object v0, p0, Ln5/f;->L:Lo5/b;

    invoke-virtual {v0, p1, p2}, Lo5/b;->h(II)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Ln5/f;->M:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    const/4 p1, 0x2

    invoke-virtual {p0, p1, p3, v0}, Ln5/f;->l1(II[I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final o1(IIII)Ljava/lang/String;
    .locals 2

    invoke-static {p3, p4}, Ln5/f;->Q0(II)I

    move-result p3

    iget-object v0, p0, Ln5/f;->L:Lo5/b;

    invoke-virtual {v0, p1, p2, p3}, Lo5/b;->i(III)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Ln5/f;->M:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    const/4 p1, 0x2

    invoke-static {p3, p4}, Ln5/f;->Q0(II)I

    move-result p2

    aput p2, v0, p1

    const/4 p1, 0x3

    invoke-virtual {p0, p1, p4, v0}, Ln5/f;->l1(II[I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final p1(III[I)Ljava/lang/String;
    .locals 1

    array-length v0, p4

    if-lt p1, v0, :cond_0

    array-length v0, p4

    invoke-static {p4, v0}, Lk5/b;->u0([II)[I

    move-result-object p4

    iput-object p4, p0, Ln5/f;->M:[I

    :cond_0
    add-int/lit8 v0, p1, 0x1

    invoke-static {p2, p3}, Ln5/f;->Q0(II)I

    move-result p2

    aput p2, p4, p1

    iget-object p1, p0, Ln5/f;->L:Lo5/b;

    invoke-virtual {p1, p4, v0}, Lo5/b;->j([II)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    invoke-virtual {p0, v0, p3, p4}, Ln5/f;->l1(II[I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p1
.end method

.method public final q1()I
    .locals 3

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Ln5/f;->K0()V

    :cond_0
    iget-object v0, p0, Ln5/f;->P:[B

    iget v1, p0, Lk5/b;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lk5/b;->k:I

    aget-byte p0, v0, v1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public final r1(IIII[I)Ljava/lang/String;
    .locals 4

    :goto_0
    sget-object v0, Ln5/f;->a0:[I

    aget v0, v0, p3

    const/4 v1, 0x1

    const/4 v2, 0x4

    if-eqz v0, :cond_a

    const/16 v0, 0x22

    if-ne p3, v0, :cond_3

    if-lez p4, :cond_1

    array-length p3, p5

    if-lt p1, p3, :cond_0

    array-length p3, p5

    invoke-static {p5, p3}, Lk5/b;->u0([II)[I

    move-result-object p3

    iput-object p3, p0, Ln5/f;->M:[I

    move-object p5, p3

    :cond_0
    add-int/lit8 p3, p1, 0x1

    invoke-static {p2, p4}, Ln5/f;->Q0(II)I

    move-result p2

    aput p2, p5, p1

    move p1, p3

    :cond_1
    iget-object p2, p0, Ln5/f;->L:Lo5/b;

    invoke-virtual {p2, p5, p1}, Lo5/b;->j([II)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_2

    invoke-virtual {p0, p1, p4, p5}, Ln5/f;->l1(II[I)Ljava/lang/String;

    move-result-object p2

    :cond_2
    return-object p2

    :cond_3
    const/16 v0, 0x5c

    if-eq p3, v0, :cond_4

    const-string v0, "name"

    invoke-virtual {p0, p3, v0}, Lk5/b;->r0(ILjava/lang/String;)V

    goto :goto_1

    :cond_4
    invoke-virtual {p0}, Ln5/f;->C0()C

    move-result p3

    :goto_1
    const/16 v0, 0x7f

    if-le p3, v0, :cond_a

    const/4 v0, 0x0

    if-lt p4, v2, :cond_6

    array-length p4, p5

    if-lt p1, p4, :cond_5

    array-length p4, p5

    invoke-static {p5, p4}, Lk5/b;->u0([II)[I

    move-result-object p4

    iput-object p4, p0, Ln5/f;->M:[I

    move-object p5, p4

    :cond_5
    add-int/lit8 p4, p1, 0x1

    aput p2, p5, p1

    move p1, p4

    move p2, v0

    move p4, p2

    :cond_6
    const/16 v3, 0x800

    shl-int/lit8 p2, p2, 0x8

    if-ge p3, v3, :cond_7

    shr-int/lit8 v0, p3, 0x6

    or-int/lit16 v0, v0, 0xc0

    or-int/2addr p2, v0

    add-int/lit8 p4, p4, 0x1

    goto :goto_3

    :cond_7
    shr-int/lit8 v3, p3, 0xc

    or-int/lit16 v3, v3, 0xe0

    or-int/2addr p2, v3

    add-int/lit8 p4, p4, 0x1

    if-lt p4, v2, :cond_9

    array-length p4, p5

    if-lt p1, p4, :cond_8

    array-length p4, p5

    invoke-static {p5, p4}, Lk5/b;->u0([II)[I

    move-result-object p4

    iput-object p4, p0, Ln5/f;->M:[I

    move-object p5, p4

    :cond_8
    add-int/lit8 p4, p1, 0x1

    aput p2, p5, p1

    move p1, p4

    move p4, v0

    goto :goto_2

    :cond_9
    move v0, p2

    :goto_2
    shl-int/lit8 p2, v0, 0x8

    shr-int/lit8 v0, p3, 0x6

    and-int/lit8 v0, v0, 0x3f

    or-int/lit16 v0, v0, 0x80

    or-int/2addr p2, v0

    add-int/2addr p4, v1

    :goto_3
    and-int/lit8 p3, p3, 0x3f

    or-int/lit16 p3, p3, 0x80

    :cond_a
    if-ge p4, v2, :cond_b

    add-int/lit8 p4, p4, 0x1

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p2, p3

    goto :goto_4

    :cond_b
    array-length p4, p5

    if-lt p1, p4, :cond_c

    array-length p4, p5

    invoke-static {p5, p4}, Lk5/b;->u0([II)[I

    move-result-object p5

    iput-object p5, p0, Ln5/f;->M:[I

    :cond_c
    add-int/lit8 p4, p1, 0x1

    aput p2, p5, p1

    move p2, p3

    move p1, p4

    move p4, v1

    :goto_4
    iget p3, p0, Lk5/b;->k:I

    iget v0, p0, Lk5/b;->l:I

    if-lt p3, v0, :cond_e

    invoke-virtual {p0}, Ln5/f;->J0()Z

    move-result p3

    if-eqz p3, :cond_d

    goto :goto_5

    :cond_d
    sget-object p1, Lj5/l;->m:Lj5/l;

    const-string p1, " in field name"

    invoke-virtual {p0, p1}, Lk5/b;->m0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_e
    :goto_5
    iget-object p3, p0, Ln5/f;->P:[B

    iget v0, p0, Lk5/b;->k:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lk5/b;->k:I

    aget-byte p3, p3, v0

    and-int/lit16 p3, p3, 0xff

    goto/16 :goto_0
.end method

.method public final s1(III)Ljava/lang/String;
    .locals 6

    iget-object v5, p0, Ln5/f;->M:[I

    const/4 v1, 0x0

    move-object v0, p0

    move v2, p1

    move v3, p2

    move v4, p3

    invoke-virtual/range {v0 .. v5}, Ln5/f;->r1(IIII[I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final t1(IIII)Ljava/lang/String;
    .locals 6

    iget-object v5, p0, Ln5/f;->M:[I

    const/4 v0, 0x0

    aput p1, v5, v0

    const/4 v1, 0x1

    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Ln5/f;->r1(IIII[I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final u1(IIIII)Ljava/lang/String;
    .locals 6

    iget-object v5, p0, Ln5/f;->M:[I

    const/4 v0, 0x0

    aput p1, v5, v0

    const/4 p1, 0x1

    aput p2, v5, p1

    const/4 v1, 0x2

    move-object v0, p0

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-virtual/range {v0 .. v5}, Ln5/f;->r1(IIII[I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
