.class public final Lq7/e0;
.super Lq7/o;
.source "SourceFile"


# instance fields
.field public final synthetic i:Lq7/f0;


# direct methods
.method public constructor <init>(Lq7/f0;)V
    .locals 0

    iput-object p1, p0, Lq7/e0;->i:Lq7/f0;

    invoke-direct {p0}, Lq7/o;-><init>()V

    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .locals 2

    iget-object p0, p0, Lq7/e0;->i:Lq7/f0;

    iget v0, p0, Lq7/f0;->m:I

    invoke-static {p1, v0}, Lxn/s;->g(II)V

    mul-int/lit8 p1, p1, 0x2

    iget v0, p0, Lq7/f0;->l:I

    add-int v1, p1, v0

    iget-object p0, p0, Lq7/f0;->k:[Ljava/lang/Object;

    aget-object v1, p0, v1

    xor-int/lit8 v0, v0, 0x1

    add-int/2addr p1, v0

    aget-object p0, p0, p1

    new-instance p1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    invoke-direct {p1, v1, p0}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method public final size()I
    .locals 0

    iget-object p0, p0, Lq7/e0;->i:Lq7/f0;

    iget p0, p0, Lq7/f0;->m:I

    return p0
.end method
