.class public final Lq7/h0;
.super Lq7/o;
.source "SourceFile"


# instance fields
.field public final transient i:[Ljava/lang/Object;

.field public final transient j:I

.field public final transient k:I


# direct methods
.method public constructor <init>([Ljava/lang/Object;II)V
    .locals 0

    invoke-direct {p0}, Lq7/o;-><init>()V

    iput-object p1, p0, Lq7/h0;->i:[Ljava/lang/Object;

    iput p2, p0, Lq7/h0;->j:I

    iput p3, p0, Lq7/h0;->k:I

    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lq7/h0;->k:I

    invoke-static {p1, v0}, Lxn/s;->g(II)V

    mul-int/lit8 p1, p1, 0x2

    iget v0, p0, Lq7/h0;->j:I

    add-int/2addr p1, v0

    iget-object p0, p0, Lq7/h0;->i:[Ljava/lang/Object;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public final size()I
    .locals 0

    iget p0, p0, Lq7/h0;->k:I

    return p0
.end method
