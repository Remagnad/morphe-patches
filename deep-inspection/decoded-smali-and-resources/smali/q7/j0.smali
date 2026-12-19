.class public final Lq7/j0;
.super Lq7/q;
.source "SourceFile"


# static fields
.field public static final o:Lq7/j0;


# instance fields
.field public final transient j:[Ljava/lang/Object;

.field public final transient k:[Ljava/lang/Object;

.field public final transient l:I

.field public final transient m:I

.field public final transient n:I


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    new-instance v6, Lq7/j0;

    const/4 v0, 0x0

    new-array v4, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lq7/j0;-><init>(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    sput-object v6, Lq7/j0;->o:Lq7/j0;

    return-void
.end method

.method public constructor <init>(III[Ljava/lang/Object;[Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Lq7/q;-><init>()V

    iput-object p4, p0, Lq7/j0;->j:[Ljava/lang/Object;

    iput-object p5, p0, Lq7/j0;->k:[Ljava/lang/Object;

    iput p2, p0, Lq7/j0;->l:I

    iput p1, p0, Lq7/j0;->m:I

    iput p3, p0, Lq7/j0;->n:I

    return-void
.end method


# virtual methods
.method public final contains(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    iget-object v1, p0, Lq7/j0;->k:[Ljava/lang/Object;

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Lk9/c;->R0(I)I

    move-result v2

    :goto_0
    iget v3, p0, Lq7/j0;->l:I

    and-int/2addr v2, v3

    aget-object v3, v1, v2

    if-nez v3, :cond_1

    return v0

    :cond_1
    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return v0
.end method

.method public final hashCode()I
    .locals 0

    iget p0, p0, Lq7/j0;->m:I

    return p0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    iget-object v0, p0, Lq7/q;->h:Lq7/o;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lq7/j0;->z()Lq7/o;

    move-result-object v0

    iput-object v0, p0, Lq7/q;->h:Lq7/o;

    :cond_0
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lq7/o;->w(I)Lq7/m;

    move-result-object p0

    return-object p0
.end method

.method public final s([Ljava/lang/Object;)I
    .locals 2

    iget-object v0, p0, Lq7/j0;->j:[Ljava/lang/Object;

    const/4 v1, 0x0

    iget p0, p0, Lq7/j0;->n:I

    invoke-static {v0, v1, p1, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v1, p0

    return v1
.end method

.method public final size()I
    .locals 0

    iget p0, p0, Lq7/j0;->n:I

    return p0
.end method

.method public final t()[Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lq7/j0;->j:[Ljava/lang/Object;

    return-object p0
.end method

.method public final u()I
    .locals 0

    iget p0, p0, Lq7/j0;->n:I

    return p0
.end method

.method public final v()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final z()Lq7/o;
    .locals 2

    sget-object v0, Lq7/o;->h:Lq7/m;

    iget v0, p0, Lq7/j0;->n:I

    if-nez v0, :cond_0

    sget-object p0, Lq7/d0;->k:Lq7/d0;

    goto :goto_0

    :cond_0
    new-instance v1, Lq7/d0;

    iget-object p0, p0, Lq7/j0;->j:[Ljava/lang/Object;

    invoke-direct {v1, v0, p0}, Lq7/d0;-><init>(I[Ljava/lang/Object;)V

    move-object p0, v1

    :goto_0
    return-object p0
.end method
