.class public abstract Lk5/b;
.super Lj5/i;
.source "SourceFile"


# static fields
.field public static final C:[B

.field public static final D:Ljava/math/BigInteger;

.field public static final E:Ljava/math/BigInteger;

.field public static final F:Ljava/math/BigInteger;

.field public static final G:Ljava/math/BigInteger;

.field public static final H:Ljava/math/BigDecimal;

.field public static final I:Ljava/math/BigDecimal;

.field public static final J:Ljava/math/BigDecimal;

.field public static final K:Ljava/math/BigDecimal;


# instance fields
.field public A:Z

.field public B:I

.field public h:Lj5/l;

.field public final i:Lm5/c;

.field public j:Z

.field public k:I

.field public l:I

.field public m:J

.field public n:I

.field public o:I

.field public p:I

.field public q:I

.field public r:Ln5/b;

.field public s:Lj5/l;

.field public final t:Lp5/g;

.field public u:I

.field public v:I

.field public w:J

.field public x:D

.field public y:Ljava/math/BigInteger;

.field public z:Ljava/math/BigDecimal;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lk5/b;->C:[B

    const-wide/32 v0, -0x80000000

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    sput-object v0, Lk5/b;->D:Ljava/math/BigInteger;

    const-wide/32 v1, 0x7fffffff

    invoke-static {v1, v2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v1

    sput-object v1, Lk5/b;->E:Ljava/math/BigInteger;

    const-wide/high16 v2, -0x8000000000000000L

    invoke-static {v2, v3}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v2

    sput-object v2, Lk5/b;->F:Ljava/math/BigInteger;

    const-wide v3, 0x7fffffffffffffffL

    invoke-static {v3, v4}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v3

    sput-object v3, Lk5/b;->G:Ljava/math/BigInteger;

    new-instance v4, Ljava/math/BigDecimal;

    invoke-direct {v4, v2}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    sput-object v4, Lk5/b;->H:Ljava/math/BigDecimal;

    new-instance v2, Ljava/math/BigDecimal;

    invoke-direct {v2, v3}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    sput-object v2, Lk5/b;->I:Ljava/math/BigDecimal;

    new-instance v2, Ljava/math/BigDecimal;

    invoke-direct {v2, v0}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    sput-object v2, Lk5/b;->J:Ljava/math/BigDecimal;

    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, v1}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    sput-object v0, Lk5/b;->K:Ljava/math/BigDecimal;

    return-void
.end method

.method public constructor <init>(Lm5/c;I)V
    .locals 6

    invoke-direct {p0, p2}, Lj5/i;-><init>(I)V

    const/4 v0, 0x1

    iput v0, p0, Lk5/b;->n:I

    iput v0, p0, Lk5/b;->p:I

    const/4 v1, 0x0

    iput v1, p0, Lk5/b;->u:I

    iput-object p1, p0, Lk5/b;->i:Lm5/c;

    new-instance v2, Lp5/g;

    iget-object p1, p1, Lm5/c;->d:Lp5/a;

    invoke-direct {v2, p1}, Lp5/g;-><init>(Lp5/a;)V

    iput-object v2, p0, Lk5/b;->t:Lp5/g;

    sget-object p1, Lj5/h;->t:Lj5/h;

    iget p1, p1, Lj5/h;->h:I

    and-int/2addr p1, p2

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    new-instance p1, Lw8/h0;

    invoke-direct {p1, p0}, Lw8/h0;-><init>(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    move-object v2, p1

    new-instance p1, Ln5/b;

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Ln5/b;-><init>(Ln5/b;Lw8/h0;III)V

    iput-object p1, p0, Lk5/b;->r:Ln5/b;

    return-void
.end method

.method public static final d0(I)Ljava/lang/String;
    .locals 5

    int-to-char v0, p0

    invoke-static {v0}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v1

    const-string v2, ")"

    if-eqz v1, :cond_0

    const-string v0, "(CTRL-CHAR, code "

    invoke-static {v0, p0, v2}, Landroidx/appcompat/widget/b3;->d(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v1, 0xff

    const-string v3, "\' (code "

    const-string v4, "\'"

    if-le p0, v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " / 0x"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static h0(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "-"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    add-int/lit8 v0, v0, -0x1

    :cond_1
    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p0, v1

    const-string v0, "[Integer with %d digits]"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static i0(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "-"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    add-int/lit8 v0, v0, -0x1

    :cond_1
    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p0, v1

    const-string v0, "[number with %d characters]"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static u0([II)[I
    .locals 1

    if-nez p0, :cond_0

    new-array p0, p1, [I

    return-object p0

    :cond_0
    array-length v0, p0

    add-int/2addr v0, p1

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final A0(IZ)Lj5/l;
    .locals 0

    iput-boolean p2, p0, Lk5/b;->A:Z

    iput p1, p0, Lk5/b;->B:I

    const/4 p1, 0x0

    iput p1, p0, Lk5/b;->u:I

    sget-object p0, Lj5/l;->t:Lj5/l;

    return-object p0
.end method

.method public final U()D
    .locals 4

    iget v0, p0, Lk5/b;->u:I

    and-int/lit8 v1, v0, 0x8

    if-nez v1, :cond_5

    const/16 v1, 0x8

    if-nez v0, :cond_0

    invoke-virtual {p0, v1}, Lk5/b;->j0(I)V

    :cond_0
    iget v0, p0, Lk5/b;->u:I

    and-int/lit8 v2, v0, 0x8

    if-nez v2, :cond_5

    and-int/lit8 v2, v0, 0x10

    if-eqz v2, :cond_1

    iget-object v0, p0, Lk5/b;->z:Ljava/math/BigDecimal;

    invoke-virtual {v0}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v2

    iput-wide v2, p0, Lk5/b;->x:D

    goto :goto_0

    :cond_1
    and-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_2

    iget-object v0, p0, Lk5/b;->y:Ljava/math/BigInteger;

    invoke-virtual {v0}, Ljava/math/BigInteger;->doubleValue()D

    move-result-wide v2

    iput-wide v2, p0, Lk5/b;->x:D

    goto :goto_0

    :cond_2
    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_3

    iget-wide v2, p0, Lk5/b;->w:J

    long-to-double v2, v2

    iput-wide v2, p0, Lk5/b;->x:D

    goto :goto_0

    :cond_3
    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_4

    iget v0, p0, Lk5/b;->v:I

    int-to-double v2, v0

    iput-wide v2, p0, Lk5/b;->x:D

    :goto_0
    iget v0, p0, Lk5/b;->u:I

    or-int/2addr v0, v1

    iput v0, p0, Lk5/b;->u:I

    goto :goto_1

    :cond_4
    invoke-static {}, Lp5/i;->a()V

    const/4 p0, 0x0

    throw p0

    :cond_5
    :goto_1
    iget-wide v0, p0, Lk5/b;->x:D

    return-wide v0
.end method

.method public final Y()I
    .locals 3

    iget v0, p0, Lk5/b;->u:I

    and-int/lit8 v1, v0, 0x1

    if-nez v1, :cond_3

    const/4 v1, 0x1

    if-nez v0, :cond_2

    iget-object v0, p0, Lk5/b;->h:Lj5/l;

    sget-object v2, Lj5/l;->t:Lj5/l;

    if-ne v0, v2, :cond_0

    iget v0, p0, Lk5/b;->B:I

    const/16 v2, 0x9

    if-gt v0, v2, :cond_0

    iget-object v0, p0, Lk5/b;->t:Lp5/g;

    iget-boolean v2, p0, Lk5/b;->A:Z

    invoke-virtual {v0, v2}, Lp5/g;->d(Z)I

    move-result v0

    iput v0, p0, Lk5/b;->v:I

    iput v1, p0, Lk5/b;->u:I

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Lk5/b;->j0(I)V

    iget v0, p0, Lk5/b;->u:I

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lk5/b;->t0()V

    :cond_1
    iget v0, p0, Lk5/b;->v:I

    :goto_0
    return v0

    :cond_2
    and-int/2addr v0, v1

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lk5/b;->t0()V

    :cond_3
    iget p0, p0, Lk5/b;->v:I

    return p0
.end method

.method public abstract c0()V
.end method

.method public final close()V
    .locals 2

    iget-boolean v0, p0, Lk5/b;->j:Z

    if-nez v0, :cond_0

    iget v0, p0, Lk5/b;->k:I

    iget v1, p0, Lk5/b;->l:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lk5/b;->k:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lk5/b;->j:Z

    :try_start_0
    invoke-virtual {p0}, Lk5/b;->c0()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Lk5/b;->k0()V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lk5/b;->k0()V

    throw v0

    :cond_0
    :goto_0
    return-void
.end method

.method public final e0()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lj5/h;->u:Lj5/h;

    iget v0, v0, Lj5/h;->h:I

    iget v1, p0, Lj5/i;->e:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object p0, p0, Lk5/b;->i:Lm5/c;

    iget-object p0, p0, Lm5/c;->a:Ljava/lang/Object;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public final f0()V
    .locals 11

    iget-object v0, p0, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0}, Lj5/k;->d()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lk5/b;->r:Ln5/b;

    invoke-virtual {v0}, Lj5/k;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Array"

    goto :goto_0

    :cond_0
    const-string v0, "Object"

    :goto_0
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    iget-object v0, p0, Lk5/b;->r:Ln5/b;

    invoke-virtual {p0}, Lk5/b;->e0()Ljava/lang/Object;

    move-result-object v3

    const-wide/16 v6, -0x1

    new-instance v10, Lj5/f;

    iget v8, v0, Ln5/b;->g:I

    iget v9, v0, Ln5/b;->h:I

    const-wide/16 v4, -0x1

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lj5/f;-><init>(Ljava/lang/Object;JJII)V

    const/4 v0, 0x1

    aput-object v10, v1, v0

    const-string v0, ": expected close marker for %s (start marker at %s)"

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lk5/b;->m0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    return-void
.end method

.method public final g0(C)V
    .locals 2

    sget-object v0, Lj5/h;->o:Lj5/h;

    invoke-virtual {p0, v0}, Lj5/i;->a0(Lj5/h;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x27

    if-ne p1, v0, :cond_1

    sget-object v0, Lj5/h;->m:Lj5/h;

    invoke-virtual {p0, v0}, Lj5/i;->a0(Lj5/h;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unrecognized character escape "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lk5/b;->d0(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lk5/b;->l0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final j0(I)V
    .locals 17

    move-object/from16 v1, p0

    move/from16 v0, p1

    iget-object v2, v1, Lk5/b;->h:Lj5/l;

    sget-object v3, Lj5/l;->t:Lj5/l;

    const-string v6, "2.2250738585072012e-308"

    const/4 v7, 0x1

    const/16 v8, 0x8

    const-string v9, ")"

    const-string v10, "Malformed numeric value ("

    const/4 v11, 0x0

    iget-object v12, v1, Lk5/b;->t:Lp5/g;

    if-ne v2, v3, :cond_16

    iget v2, v1, Lk5/b;->B:I

    const/16 v3, 0x9

    if-gt v2, v3, :cond_0

    iget-boolean v0, v1, Lk5/b;->A:Z

    invoke-virtual {v12, v0}, Lp5/g;->d(Z)I

    move-result v0

    iput v0, v1, Lk5/b;->v:I

    iput v7, v1, Lk5/b;->u:I

    return-void

    :cond_0
    const/16 v3, 0x12

    const/4 v13, 0x2

    if-gt v2, v3, :cond_6

    iget-boolean v0, v1, Lk5/b;->A:Z

    iget v3, v12, Lp5/g;->c:I

    if-ltz v3, :cond_2

    iget-object v4, v12, Lp5/g;->b:[C

    if-eqz v4, :cond_2

    if-eqz v0, :cond_1

    add-int/2addr v3, v7

    iget v0, v12, Lp5/g;->d:I

    sub-int/2addr v0, v7

    invoke-static {v4, v3, v0}, Lm5/g;->b([CII)J

    move-result-wide v3

    goto :goto_0

    :cond_1
    iget v0, v12, Lp5/g;->d:I

    invoke-static {v4, v3, v0}, Lm5/g;->b([CII)J

    move-result-wide v3

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    iget-object v0, v12, Lp5/g;->h:[C

    iget v3, v12, Lp5/g;->i:I

    sub-int/2addr v3, v7

    invoke-static {v0, v7, v3}, Lm5/g;->b([CII)J

    move-result-wide v3

    :goto_0
    neg-long v3, v3

    goto :goto_1

    :cond_3
    iget-object v0, v12, Lp5/g;->h:[C

    iget v3, v12, Lp5/g;->i:I

    invoke-static {v0, v11, v3}, Lm5/g;->b([CII)J

    move-result-wide v3

    :goto_1
    const/16 v0, 0xa

    if-ne v2, v0, :cond_5

    iget-boolean v0, v1, Lk5/b;->A:Z

    if-eqz v0, :cond_4

    const-wide/32 v5, -0x80000000

    cmp-long v0, v3, v5

    if-ltz v0, :cond_5

    long-to-int v0, v3

    iput v0, v1, Lk5/b;->v:I

    iput v7, v1, Lk5/b;->u:I

    return-void

    :cond_4
    const-wide/32 v5, 0x7fffffff

    cmp-long v0, v3, v5

    if-gtz v0, :cond_5

    long-to-int v0, v3

    iput v0, v1, Lk5/b;->v:I

    iput v7, v1, Lk5/b;->u:I

    return-void

    :cond_5
    iput-wide v3, v1, Lk5/b;->w:J

    iput v13, v1, Lk5/b;->u:I

    return-void

    :cond_6
    invoke-virtual {v12}, Lp5/g;->e()Ljava/lang/String;

    move-result-object v2

    :try_start_0
    iget v3, v1, Lk5/b;->B:I

    invoke-virtual {v12}, Lp5/g;->j()[C

    move-result-object v14

    iget v12, v12, Lp5/g;->c:I

    if-ltz v12, :cond_7

    goto :goto_2

    :cond_7
    move v12, v11

    :goto_2
    iget-boolean v15, v1, Lk5/b;->A:Z

    if-eqz v15, :cond_8

    add-int/lit8 v12, v12, 0x1

    :cond_8
    if-eqz v15, :cond_9

    sget-object v15, Lm5/g;->a:Ljava/lang/String;

    goto :goto_3

    :cond_9
    sget-object v15, Lm5/g;->b:Ljava/lang/String;

    :goto_3
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_a

    goto :goto_5

    :cond_a
    if-le v3, v4, :cond_b

    goto :goto_6

    :cond_b
    move v3, v11

    :goto_4
    if-ge v3, v4, :cond_d

    add-int v5, v12, v3

    aget-char v5, v14, v5

    invoke-virtual {v15, v3}, Ljava/lang/String;->charAt(I)C

    move-result v16

    sub-int v5, v5, v16

    if-eqz v5, :cond_c

    if-gez v5, :cond_e

    goto :goto_5

    :cond_c
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_d
    :goto_5
    move v11, v7

    :cond_e
    :goto_6
    if-eqz v11, :cond_f

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, v1, Lk5/b;->w:J

    iput v13, v1, Lk5/b;->u:I

    goto :goto_9

    :cond_f
    if-eq v0, v7, :cond_14

    if-ne v0, v13, :cond_10

    goto :goto_a

    :cond_10
    if-eq v0, v8, :cond_12

    const/16 v3, 0x20

    if-ne v0, v3, :cond_11

    goto :goto_7

    :cond_11
    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    iput-object v0, v1, Lk5/b;->y:Ljava/math/BigInteger;

    const/4 v0, 0x4

    iput v0, v1, Lk5/b;->u:I

    goto :goto_9

    :cond_12
    :goto_7
    sget-object v0, Lm5/g;->a:Ljava/lang/String;

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-wide/16 v4, 0x1

    goto :goto_8

    :cond_13
    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    :goto_8
    iput-wide v4, v1, Lk5/b;->x:D

    iput v8, v1, Lk5/b;->u:I

    :goto_9
    return-void

    :cond_14
    :goto_a
    const/4 v3, 0x0

    if-ne v0, v7, :cond_15

    sget-object v0, Lj5/l;->m:Lj5/l;

    invoke-virtual {v1, v2}, Lk5/b;->v0(Ljava/lang/String;)V

    throw v3

    :cond_15
    invoke-virtual {v1, v2}, Lk5/b;->w0(Ljava/lang/String;)V

    throw v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lk5/b;->i0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lj5/g;

    invoke-direct {v3, v1, v2, v0}, Lj5/g;-><init>(Lj5/i;Ljava/lang/String;Ljava/lang/NumberFormatException;)V

    throw v3

    :cond_16
    sget-object v3, Lj5/l;->u:Lj5/l;

    if-ne v2, v3, :cond_1c

    const/16 v2, 0x10

    if-ne v0, v2, :cond_1a

    :try_start_1
    iget-object v0, v12, Lp5/g;->k:[C
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_5

    const-string v3, "\" can not be represented as BigDecimal"

    const-string v4, "Value \""

    if-eqz v0, :cond_17

    :try_start_2
    sget-object v5, Lm5/g;->a:Ljava/lang/String;

    array-length v5, v0
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_5

    :try_start_3
    new-instance v6, Ljava/math/BigDecimal;

    invoke-direct {v6, v0, v11, v5}, Ljava/math/BigDecimal;-><init>([CII)V
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_1

    goto/16 :goto_b

    :catch_1
    :try_start_4
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0, v11, v5}, Ljava/lang/String;-><init>([CII)V

    new-instance v0, Ljava/lang/NumberFormatException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_17
    iget v0, v12, Lp5/g;->c:I

    if-ltz v0, :cond_18

    iget-object v5, v12, Lp5/g;->b:[C

    if-eqz v5, :cond_18

    iget v6, v12, Lp5/g;->d:I

    sget-object v7, Lm5/g;->a:Ljava/lang/String;
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_5

    :try_start_5
    new-instance v7, Ljava/math/BigDecimal;

    invoke-direct {v7, v5, v0, v6}, Ljava/math/BigDecimal;-><init>([CII)V
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_2

    move-object v6, v7

    goto :goto_b

    :catch_2
    :try_start_6
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v5, v0, v6}, Ljava/lang/String;-><init>([CII)V

    new-instance v0, Ljava/lang/NumberFormatException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_18
    iget v0, v12, Lp5/g;->g:I

    if-nez v0, :cond_19

    iget-object v0, v12, Lp5/g;->h:[C

    if-eqz v0, :cond_19

    iget v5, v12, Lp5/g;->i:I

    sget-object v6, Lm5/g;->a:Ljava/lang/String;
    :try_end_6
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_6} :catch_5

    :try_start_7
    new-instance v6, Ljava/math/BigDecimal;

    invoke-direct {v6, v0, v11, v5}, Ljava/math/BigDecimal;-><init>([CII)V
    :try_end_7
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_b

    :catch_3
    :try_start_8
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0, v11, v5}, Ljava/lang/String;-><init>([CII)V

    new-instance v0, Ljava/lang/NumberFormatException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_19
    invoke-virtual {v12}, Lp5/g;->c()[C

    move-result-object v0

    sget-object v5, Lm5/g;->a:Ljava/lang/String;

    array-length v5, v0
    :try_end_8
    .catch Ljava/lang/NumberFormatException; {:try_start_8 .. :try_end_8} :catch_5

    :try_start_9
    new-instance v6, Ljava/math/BigDecimal;

    invoke-direct {v6, v0, v11, v5}, Ljava/math/BigDecimal;-><init>([CII)V
    :try_end_9
    .catch Ljava/lang/NumberFormatException; {:try_start_9 .. :try_end_9} :catch_4

    :goto_b
    :try_start_a
    iput-object v6, v1, Lk5/b;->z:Ljava/math/BigDecimal;

    iput v2, v1, Lk5/b;->u:I

    goto :goto_d

    :catch_4
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0, v11, v5}, Ljava/lang/String;-><init>([CII)V

    new-instance v0, Ljava/lang/NumberFormatException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1a
    invoke-virtual {v12}, Lp5/g;->e()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lm5/g;->a:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const-wide/16 v4, 0x1

    goto :goto_c

    :cond_1b
    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    :goto_c
    iput-wide v4, v1, Lk5/b;->x:D

    iput v8, v1, Lk5/b;->u:I
    :try_end_a
    .catch Ljava/lang/NumberFormatException; {:try_start_a .. :try_end_a} :catch_5

    :goto_d
    return-void

    :catch_5
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Lp5/g;->e()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lk5/b;->i0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lj5/g;

    invoke-direct {v3, v1, v2, v0}, Lj5/g;-><init>(Lj5/i;Ljava/lang/String;Ljava/lang/NumberFormatException;)V

    throw v3

    :cond_1c
    new-array v0, v7, [Ljava/lang/Object;

    aput-object v2, v0, v11

    const-string v2, "Current token (%s) not numeric, can not use numeric value accessors"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lj5/g;

    invoke-direct {v2, v1, v0}, Lj5/g;-><init>(Lj5/i;Ljava/lang/String;)V

    throw v2
.end method

.method public k0()V
    .locals 5

    iget-object p0, p0, Lk5/b;->t:Lp5/g;

    iget-object v0, p0, Lp5/g;->a:Lp5/a;

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-nez v0, :cond_0

    iput v2, p0, Lp5/g;->c:I

    iput v1, p0, Lp5/g;->i:I

    iput v1, p0, Lp5/g;->d:I

    iput-object v3, p0, Lp5/g;->b:[C

    iput-object v3, p0, Lp5/g;->j:Ljava/lang/String;

    iput-object v3, p0, Lp5/g;->k:[C

    iget-boolean v0, p0, Lp5/g;->f:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lp5/g;->b()V

    goto :goto_0

    :cond_0
    iget-object v4, p0, Lp5/g;->h:[C

    if-eqz v4, :cond_2

    iput v2, p0, Lp5/g;->c:I

    iput v1, p0, Lp5/g;->i:I

    iput v1, p0, Lp5/g;->d:I

    iput-object v3, p0, Lp5/g;->b:[C

    iput-object v3, p0, Lp5/g;->j:Ljava/lang/String;

    iput-object v3, p0, Lp5/g;->k:[C

    iget-boolean v1, p0, Lp5/g;->f:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lp5/g;->b()V

    :cond_1
    iget-object v1, p0, Lp5/g;->h:[C

    iput-object v3, p0, Lp5/g;->h:[C

    iget-object p0, v0, Lp5/a;->b:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const/4 v0, 0x2

    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->set(ILjava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final l0(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lj5/g;

    invoke-direct {v0, p0, p1}, Lj5/g;-><init>(Lj5/i;Ljava/lang/String;)V

    throw v0
.end method

.method public final m0(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Lm5/d;

    const-string v1, "Unexpected end-of-input"

    invoke-static {v1, p1}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lm5/d;-><init>(Lj5/i;Ljava/lang/String;)V

    throw v0
.end method

.method public final n0(Lj5/l;)V
    .locals 1

    sget-object v0, Lj5/l;->s:Lj5/l;

    if-eq p1, v0, :cond_2

    sget-object v0, Lj5/l;->t:Lj5/l;

    if-eq p1, v0, :cond_1

    sget-object v0, Lj5/l;->u:Lj5/l;

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, " in a value"

    goto :goto_1

    :cond_1
    :goto_0
    const-string p1, " in a Number value"

    goto :goto_1

    :cond_2
    const-string p1, " in a String value"

    :goto_1
    invoke-virtual {p0, p1}, Lk5/b;->m0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final o0(CI)V
    .locals 10

    iget-object v0, p0, Lk5/b;->r:Ln5/b;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    int-to-char p2, p2

    invoke-static {p2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p2

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 p2, 0x1

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    aput-object p1, v1, p2

    invoke-virtual {v0}, Lj5/k;->e()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0}, Lk5/b;->e0()Ljava/lang/Object;

    move-result-object v3

    const-wide/16 v6, -0x1

    new-instance p1, Lj5/f;

    iget v8, v0, Ln5/b;->g:I

    iget v9, v0, Ln5/b;->h:I

    const-wide/16 v4, -0x1

    move-object v2, p1

    invoke-direct/range {v2 .. v9}, Lj5/f;-><init>(Ljava/lang/Object;JJII)V

    const/4 p2, 0x3

    aput-object p1, v1, p2

    const-string p1, "Unexpected close marker \'%s\': expected \'%c\' (for %s starting at %s)"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lk5/b;->l0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final p0(ILjava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    if-ltz p1, :cond_1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1}, Lk5/b;->d0(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    const-string p1, "Unexpected character (%s)"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_0

    const-string v1, ": "

    invoke-static {p1, v1, p2}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    invoke-virtual {p0, p1}, Lk5/b;->l0(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, " in "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lk5/b;->h:Lj5/l;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lk5/b;->m0(Ljava/lang/String;)V

    throw v0
.end method

.method public final q0(I)V
    .locals 2

    int-to-char p1, p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Illegal character ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lk5/b;->d0(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "): only regular white space (\\r, \\n, \\t) is allowed between tokens"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lk5/b;->l0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final r0(ILjava/lang/String;)V
    .locals 2

    sget-object v0, Lj5/h;->n:Lj5/h;

    invoke-virtual {p0, v0}, Lj5/i;->a0(Lj5/h;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    if-gt p1, v0, :cond_0

    return-void

    :cond_0
    int-to-char p1, p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Illegal unquoted character ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lk5/b;->d0(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "): has to be escaped using backslash to be included in "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lk5/b;->l0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final s0()Ljava/lang/String;
    .locals 1

    sget-object v0, Lj5/h;->q:Lj5/h;

    invoke-virtual {p0, v0}, Lj5/i;->a0(Lj5/h;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "(JSON String, Number (or \'NaN\'/\'INF\'/\'+INF\'), Array, Object or token \'null\', \'true\' or \'false\')"

    return-object p0

    :cond_0
    const-string p0, "(JSON String, Number, Array, Object or token \'null\', \'true\' or \'false\')"

    return-object p0
.end method

.method public final t0()V
    .locals 6

    iget v0, p0, Lk5/b;->u:I

    and-int/lit8 v1, v0, 0x2

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-wide v0, p0, Lk5/b;->w:J

    long-to-int v3, v0

    int-to-long v4, v3

    cmp-long v0, v4, v0

    if-nez v0, :cond_0

    iput v3, p0, Lk5/b;->v:I

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p0}, Lj5/i;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lk5/b;->v0(Ljava/lang/String;)V

    throw v2

    :cond_1
    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_3

    sget-object v0, Lk5/b;->D:Ljava/math/BigInteger;

    iget-object v1, p0, Lk5/b;->y:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v0

    if-gtz v0, :cond_2

    sget-object v0, Lk5/b;->E:Ljava/math/BigInteger;

    iget-object v1, p0, Lk5/b;->y:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v0

    if-ltz v0, :cond_2

    iget-object v0, p0, Lk5/b;->y:Ljava/math/BigInteger;

    invoke-virtual {v0}, Ljava/math/BigInteger;->intValue()I

    move-result v0

    iput v0, p0, Lk5/b;->v:I

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lj5/i;->Z()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lj5/l;->m:Lj5/l;

    invoke-virtual {p0, v0}, Lk5/b;->v0(Ljava/lang/String;)V

    throw v2

    :cond_3
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_5

    iget-wide v0, p0, Lk5/b;->x:D

    const-wide/high16 v3, -0x3e20000000000000L    # -2.147483648E9

    cmpg-double v3, v0, v3

    if-ltz v3, :cond_4

    const-wide v3, 0x41dfffffffc00000L    # 2.147483647E9

    cmpl-double v3, v0, v3

    if-gtz v3, :cond_4

    double-to-int v0, v0

    iput v0, p0, Lk5/b;->v:I

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lj5/i;->Z()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lj5/l;->m:Lj5/l;

    invoke-virtual {p0, v0}, Lk5/b;->v0(Ljava/lang/String;)V

    throw v2

    :cond_5
    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_7

    sget-object v0, Lk5/b;->J:Ljava/math/BigDecimal;

    iget-object v1, p0, Lk5/b;->z:Ljava/math/BigDecimal;

    invoke-virtual {v0, v1}, Ljava/math/BigDecimal;->compareTo(Ljava/math/BigDecimal;)I

    move-result v0

    if-gtz v0, :cond_6

    sget-object v0, Lk5/b;->K:Ljava/math/BigDecimal;

    iget-object v1, p0, Lk5/b;->z:Ljava/math/BigDecimal;

    invoke-virtual {v0, v1}, Ljava/math/BigDecimal;->compareTo(Ljava/math/BigDecimal;)I

    move-result v0

    if-ltz v0, :cond_6

    iget-object v0, p0, Lk5/b;->z:Ljava/math/BigDecimal;

    invoke-virtual {v0}, Ljava/math/BigDecimal;->intValue()I

    move-result v0

    iput v0, p0, Lk5/b;->v:I

    :goto_0
    iget v0, p0, Lk5/b;->u:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lk5/b;->u:I

    return-void

    :cond_6
    invoke-virtual {p0}, Lj5/i;->Z()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lj5/l;->m:Lj5/l;

    invoke-virtual {p0, v0}, Lk5/b;->v0(Ljava/lang/String;)V

    throw v2

    :cond_7
    invoke-static {}, Lp5/i;->a()V

    throw v2
.end method

.method public final v0(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1}, Lk5/b;->h0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const/high16 p1, -0x80000000

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const p1, 0x7fffffff

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x2

    aput-object p1, v0, v1

    const-string p1, "Numeric value (%s) out of range of int (%d - %s)"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ll5/a;

    invoke-direct {v0, p0, p1}, Ll5/a;-><init>(Lj5/i;Ljava/lang/String;)V

    throw v0
.end method

.method public final w0(Ljava/lang/String;)V
    .locals 3

    sget-object v0, Lj5/l;->m:Lj5/l;

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1}, Lk5/b;->h0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-wide/high16 v1, -0x8000000000000000L

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-wide v1, 0x7fffffffffffffffL

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v1, 0x2

    aput-object p1, v0, v1

    const-string p1, "Numeric value (%s) out of range of long (%d - %s)"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ll5/a;

    invoke-direct {v0, p0, p1}, Ll5/a;-><init>(Lj5/i;Ljava/lang/String;)V

    throw v0
.end method

.method public final x0()V
    .locals 1

    invoke-virtual {p0}, Lj5/i;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lk5/b;->w0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final y0(ILjava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1}, Lk5/b;->d0(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "Unexpected character (%s) in numeric value"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lk5/b;->l0(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final z0(Ljava/lang/String;D)Lj5/l;
    .locals 3

    iget-object v0, p0, Lk5/b;->t:Lp5/g;

    const/4 v1, 0x0

    iput-object v1, v0, Lp5/g;->b:[C

    const/4 v2, -0x1

    iput v2, v0, Lp5/g;->c:I

    const/4 v2, 0x0

    iput v2, v0, Lp5/g;->d:I

    iput-object p1, v0, Lp5/g;->j:Ljava/lang/String;

    iput-object v1, v0, Lp5/g;->k:[C

    iget-boolean p1, v0, Lp5/g;->f:Z

    if-eqz p1, :cond_0

    invoke-virtual {v0}, Lp5/g;->b()V

    :cond_0
    iput v2, v0, Lp5/g;->i:I

    iput-wide p2, p0, Lk5/b;->x:D

    const/16 p1, 0x8

    iput p1, p0, Lk5/b;->u:I

    sget-object p0, Lj5/l;->u:Lj5/l;

    return-object p0
.end method
