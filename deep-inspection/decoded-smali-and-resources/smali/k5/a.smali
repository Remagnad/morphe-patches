.class public abstract Lk5/a;
.super Lj5/e;
.source "SourceFile"


# instance fields
.field public final h:I

.field public final i:Z

.field public j:Ln5/c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lj5/d;->o:Lj5/d;

    iget v0, v0, Lj5/d;->h:I

    sget-object v0, Lj5/d;->n:Lj5/d;

    iget v0, v0, Lj5/d;->h:I

    sget-object v0, Lj5/d;->q:Lj5/d;

    iget v0, v0, Lj5/d;->h:I

    return-void
.end method

.method public constructor <init>(I)V
    .locals 4

    invoke-direct {p0}, Lj5/e;-><init>()V

    iput p1, p0, Lk5/a;->h:I

    sget-object v0, Lj5/d;->q:Lj5/d;

    invoke-virtual {v0, p1}, Lj5/d;->a(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-instance v0, Lw8/h0;

    invoke-direct {v0, p0}, Lw8/h0;-><init>(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    new-instance v2, Ln5/c;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v1, v0}, Ln5/c;-><init>(ILn5/c;Lw8/h0;)V

    iput-object v2, p0, Lk5/a;->j:Ln5/c;

    sget-object v0, Lj5/d;->o:Lj5/d;

    invoke-virtual {v0, p1}, Lj5/d;->a(I)Z

    move-result p1

    iput-boolean p1, p0, Lk5/a;->i:Z

    return-void
.end method


# virtual methods
.method public final q0(Ljava/math/BigDecimal;)Ljava/lang/String;
    .locals 2

    sget-object v0, Lj5/d;->p:Lj5/d;

    iget p0, p0, Lk5/a;->h:I

    invoke-virtual {v0, p0}, Lj5/d;->a(I)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Ljava/math/BigDecimal;->scale()I

    move-result p0

    const/16 v0, -0x270f

    const/16 v1, 0x270f

    if-lt p0, v0, :cond_0

    if-gt p0, v1, :cond_0

    invoke-virtual {p1}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p1, 0x3

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, p1, v0

    const/4 p0, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p1, p0

    const/4 p0, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p1, p0

    const-string p0, "Attempt to write plain `java.math.BigDecimal` (see JsonGenerator.Feature.WRITE_BIGDECIMAL_AS_PLAIN) with illegal scale (%d): needs to be between [-%d, %d]"

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lj5/e;->N(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    invoke-virtual {p1}, Ljava/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final r0(Lj5/d;)Z
    .locals 0

    iget p1, p1, Lj5/d;->h:I

    iget p0, p0, Lk5/a;->h:I

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
