.class public final Ld8/d;
.super Lzn/a;
.source "SourceFile"


# static fields
.field public static final y:[I

.field public static final z:Lmm/j;


# instance fields
.field public final x:Le8/b;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x2b

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Ld8/d;->y:[I

    sget-object v0, Lq/a;->E:Lq/a;

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    sput-object v0, Ld8/d;->z:Lmm/j;

    return-void

    :array_0
    .array-data 4
        0x4e00
        0x4ff4
        0x51e8
        0x53dc
        0x55d0
        0x57c4
        0x59b8
        0x5bac
        0x5da0
        0x5f94
        0x6188
        0x637c
        0x6570
        0x6764
        0x6958
        0x6b4c
        0x6d40
        0x6f34
        0x7128
        0x731c
        0x7510
        0x7704
        0x78f8
        0x7aec
        0x7ce0
        0x7ed4
        0x80c8
        0x82bc
        0x84b0
        0x86a4
        0x8898    # 4.9E-41f
        0x8a8c
        0x8c80
        0x8e74
        0x9068
        0x925c
        0x9450
        0x9644
        0x9838
        0x9a2c
        0x9c20
        0x9e14
        0x9fa5
    .end array-data
.end method

.method public constructor <init>(Le8/b;)V
    .locals 0

    invoke-direct {p0}, Lzn/a;-><init>()V

    iput-object p1, p0, Ld8/d;->x:Le8/b;

    return-void
.end method


# virtual methods
.method public final C(C)Ld8/f;
    .locals 7

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ld8/f;

    const/4 v2, 0x3

    const-string v3, ""

    invoke-direct {v1, v0, v2, v3}, Ld8/f;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    const/16 v2, 0x100

    if-ge p1, v2, :cond_0

    const/4 p0, 0x1

    iput p0, v1, Ld8/f;->a:I

    iput-object v0, v1, Ld8/f;->c:Ljava/lang/String;

    return-object v1

    :cond_0
    const/16 v2, 0x4e00

    const/4 v3, 0x4

    if-lt p1, v2, :cond_4

    const v2, 0x9fa5

    if-le p1, v2, :cond_1

    goto :goto_1

    :cond_1
    sget-object v2, Ld8/d;->y:[I

    new-instance v4, Lan/c;

    const/16 v5, 0x2a

    const/4 v6, 0x0

    invoke-direct {v4, v6, v5}, Lan/c;-><init>(II)V

    invoke-virtual {v4}, Lan/a;->u()Lan/b;

    move-result-object v4

    :cond_2
    iget-boolean v5, v4, Lan/b;->i:Z

    if-eqz v5, :cond_3

    invoke-virtual {v4}, Lnm/t;->a()I

    move-result v5

    aget v6, v2, v5

    if-lt p1, v6, :cond_2

    add-int/lit8 v5, v5, 0x1

    aget v6, v2, v5

    if-ge p1, v6, :cond_2

    goto :goto_0

    :cond_3
    const/4 v5, -0x1

    :goto_0
    iget-object p0, p0, Ld8/d;->x:Le8/b;

    invoke-virtual {p0, v5}, Lf/i0;->e(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    iput v3, v1, Ld8/f;->a:I

    iput-object v0, v1, Ld8/f;->c:Ljava/lang/String;

    return-object v1

    :cond_4
    :goto_1
    iput v3, v1, Ld8/f;->a:I

    iput-object v0, v1, Ld8/f;->c:Ljava/lang/String;

    return-object v1
.end method
