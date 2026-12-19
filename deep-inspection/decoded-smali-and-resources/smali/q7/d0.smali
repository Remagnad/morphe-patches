.class public final Lq7/d0;
.super Lq7/o;
.source "SourceFile"


# static fields
.field public static final k:Lq7/d0;


# instance fields
.field public final transient i:[Ljava/lang/Object;

.field public final transient j:I


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lq7/d0;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-direct {v0, v1, v2}, Lq7/d0;-><init>(I[Ljava/lang/Object;)V

    sput-object v0, Lq7/d0;->k:Lq7/d0;

    return-void
.end method

.method public constructor <init>(I[Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Lq7/o;-><init>()V

    iput-object p2, p0, Lq7/d0;->i:[Ljava/lang/Object;

    iput p1, p0, Lq7/d0;->j:I

    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lq7/d0;->j:I

    invoke-static {p1, v0}, Lxn/s;->g(II)V

    iget-object p0, p0, Lq7/d0;->i:[Ljava/lang/Object;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public final s([Ljava/lang/Object;)I
    .locals 2

    iget-object v0, p0, Lq7/d0;->i:[Ljava/lang/Object;

    const/4 v1, 0x0

    iget p0, p0, Lq7/d0;->j:I

    invoke-static {v0, v1, p1, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v1, p0

    return v1
.end method

.method public final size()I
    .locals 0

    iget p0, p0, Lq7/d0;->j:I

    return p0
.end method

.method public final t()[Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lq7/d0;->i:[Ljava/lang/Object;

    return-object p0
.end method

.method public final u()I
    .locals 0

    iget p0, p0, Lq7/d0;->j:I

    return p0
.end method

.method public final v()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
