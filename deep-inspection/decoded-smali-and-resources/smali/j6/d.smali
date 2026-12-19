.class public final Lj6/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public b:Z

.field public final c:Landroidx/activity/e;

.field public d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    mul-int/lit8 p1, p1, 0x2

    .line 2
    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, Lj6/d;->d:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 3
    iput p1, p0, Lj6/d;->a:I

    .line 4
    iput-boolean p1, p0, Lj6/d;->b:Z

    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;)V
    .locals 1

    .line 5
    iput-object p1, p0, Lj6/d;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance p1, Landroidx/activity/e;

    const/16 v0, 0x15

    invoke-direct {p1, v0, p0}, Landroidx/activity/e;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lj6/d;->c:Landroidx/activity/e;

    return-void
.end method


# virtual methods
.method public final a()Lq7/i0;
    .locals 9

    iget-object v0, p0, Lj6/d;->c:Landroidx/activity/e;

    check-cast v0, Ljava/util/Comparator;

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    iget-boolean v2, p0, Lj6/d;->b:Z

    if-eqz v2, :cond_0

    iget-object v2, p0, Lj6/d;->d:Ljava/lang/Object;

    check-cast v2, [Ljava/lang/Object;

    iget v3, p0, Lj6/d;->a:I

    mul-int/lit8 v3, v3, 0x2

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lj6/d;->d:Ljava/lang/Object;

    :cond_0
    iget v2, p0, Lj6/d;->a:I

    new-array v2, v2, [Ljava/util/Map$Entry;

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    iget v5, p0, Lj6/d;->a:I

    if-ge v4, v5, :cond_1

    new-instance v5, Ljava/util/AbstractMap$SimpleImmutableEntry;

    iget-object v6, p0, Lj6/d;->d:Ljava/lang/Object;

    check-cast v6, [Ljava/lang/Object;

    mul-int/lit8 v7, v4, 0x2

    aget-object v8, v6, v7

    add-int/2addr v7, v1

    aget-object v6, v6, v7

    invoke-direct {v5, v8, v6}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    instance-of v4, v0, Lq7/c0;

    if-eqz v4, :cond_2

    check-cast v0, Lq7/c0;

    goto :goto_1

    :cond_2
    new-instance v4, Lq7/h;

    invoke-direct {v4, v0}, Lq7/h;-><init>(Ljava/util/Comparator;)V

    move-object v0, v4

    :goto_1
    new-instance v4, Lq7/g;

    invoke-direct {v4, v0}, Lq7/g;-><init>(Lq7/c0;)V

    invoke-static {v2, v3, v5, v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    :goto_2
    iget v0, p0, Lj6/d;->a:I

    if-ge v3, v0, :cond_3

    iget-object v0, p0, Lj6/d;->d:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    mul-int/lit8 v4, v3, 0x2

    aget-object v5, v2, v3

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v0, v4

    iget-object v0, p0, Lj6/d;->d:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    add-int/2addr v4, v1

    aget-object v5, v2, v3

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    iput-boolean v1, p0, Lj6/d;->b:Z

    iget v0, p0, Lj6/d;->a:I

    iget-object p0, p0, Lj6/d;->d:Ljava/lang/Object;

    check-cast p0, [Ljava/lang/Object;

    invoke-static {v0, p0}, Lq7/i0;->b(I[Ljava/lang/Object;)Lq7/i0;

    move-result-object p0

    return-object p0
.end method

.method public final b(I)V
    .locals 1

    iget-object v0, p0, Lj6/d;->d:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    iget-object v0, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->S:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iput p1, p0, Lj6/d;->a:I

    iget-boolean p1, p0, Lj6/d;->b:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lj6/d;->d:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    iget-object p1, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->S:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    iget-object v0, p0, Lj6/d;->c:Landroidx/activity/e;

    invoke-static {p1, v0}, Ly0/k0;->m(Landroid/view/View;Ljava/lang/Runnable;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lj6/d;->b:Z

    :cond_1
    :goto_0
    return-void
.end method

.method public final c(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4

    iget v0, p0, Lj6/d;->a:I

    add-int/lit8 v0, v0, 0x1

    mul-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lj6/d;->d:Ljava/lang/Object;

    check-cast v1, [Ljava/lang/Object;

    array-length v2, v1

    if-le v0, v2, :cond_3

    array-length v2, v1

    if-ltz v0, :cond_2

    shr-int/lit8 v3, v2, 0x1

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x1

    if-ge v2, v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v0

    shl-int/lit8 v2, v0, 0x1

    :cond_0
    if-gez v2, :cond_1

    const v2, 0x7fffffff

    :cond_1
    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lj6/d;->d:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lj6/d;->b:Z

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "cannot store more than MAX_VALUE elements"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0

    :cond_3
    :goto_0
    invoke-static {p1, p2}, Lk9/c;->h(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v0, p0, Lj6/d;->d:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    iget v1, p0, Lj6/d;->a:I

    mul-int/lit8 v2, v1, 0x2

    aput-object p1, v0, v2

    add-int/lit8 v2, v2, 0x1

    aput-object p2, v0, v2

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lj6/d;->a:I

    return-void
.end method
