.class public Lx0/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;
.implements Lvm/a;


# instance fields
.field public final synthetic e:I

.field public h:I

.field public final i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lx0/f;->e:I

    iput-object p2, p0, Lx0/f;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lnm/i;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lx0/f;->e:I

    .line 2
    iput-object p1, p0, Lx0/f;->i:Ljava/lang/Object;

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iget-object p1, p1, Lnm/i;->h:Ljava/lang/Object;

    check-cast p1, Lhn/g;

    invoke-interface {p1}, Lhn/g;->f()I

    move-result p1

    iput p1, p0, Lx0/f;->h:I

    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Lx0/f;->e:I

    const-string v0, "array"

    .line 5
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx0/f;->i:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .locals 4

    iget v0, p0, Lx0/f;->e:I

    iget-object v1, p0, Lx0/f;->i:Ljava/lang/Object;

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    iget p0, p0, Lx0/f;->h:I

    check-cast v1, [Ljava/lang/Object;

    array-length v0, v1

    if-ge p0, v0, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    return v2

    :pswitch_1
    iget p0, p0, Lx0/f;->h:I

    check-cast v1, Lnm/d;

    invoke-virtual {v1}, Lnm/a;->s()I

    move-result v0

    if-ge p0, v0, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    return v2

    :pswitch_2
    iget p0, p0, Lx0/f;->h:I

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge p0, v0, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    return v2

    :pswitch_3
    iget p0, p0, Lx0/f;->h:I

    check-cast v1, Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge p0, v0, :cond_3

    goto :goto_3

    :cond_3
    move v2, v3

    :goto_3
    return v2

    :goto_4
    iget p0, p0, Lx0/f;->h:I

    if-lez p0, :cond_4

    goto :goto_5

    :cond_4
    move v2, v3

    :goto_5
    return v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final next()Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lx0/f;->e:I

    iget-object v1, p0, Lx0/f;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    :try_start_0
    check-cast v1, [Ljava/lang/Object;

    iget v0, p0, Lx0/f;->h:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lx0/f;->h:I

    aget-object p0, v1, v0
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    iget v1, p0, Lx0/f;->h:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lx0/f;->h:I

    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_1
    invoke-virtual {p0}, Lx0/f;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast v1, Lnm/d;

    iget v0, p0, Lx0/f;->h:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lx0/f;->h:I

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :pswitch_2
    check-cast v1, Landroid/view/ViewGroup;

    iget v0, p0, Lx0/f;->h:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lx0/f;->h:I

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0

    :pswitch_3
    check-cast v1, Landroid/util/SparseArray;

    iget v0, p0, Lx0/f;->h:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lx0/f;->h:I

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :goto_0
    check-cast v1, Lnm/i;

    iget-object v0, v1, Lnm/i;->h:Ljava/lang/Object;

    check-cast v0, Lhn/g;

    invoke-interface {v0}, Lhn/g;->f()I

    move-result v1

    iget v2, p0, Lx0/f;->h:I

    add-int/lit8 v3, v2, -0x1

    iput v3, p0, Lx0/f;->h:I

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Lhn/g;->h(I)Lhn/g;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final remove()V
    .locals 2

    iget v0, p0, Lx0/f;->e:I

    const-string v1, "Operation is not supported for read-only collection"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_2
    iget-object v0, p0, Lx0/f;->i:Ljava/lang/Object;

    check-cast v0, Landroid/view/ViewGroup;

    iget v1, p0, Lx0/f;->h:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lx0/f;->h:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeViewAt(I)V

    return-void

    :pswitch_3
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :goto_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
