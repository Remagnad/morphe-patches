.class public final Lx0/g;
.super Lnm/t;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public h:I

.field public final i:Ljava/lang/Cloneable;


# direct methods
.method public constructor <init>(Landroid/util/SparseIntArray;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lx0/g;->e:I

    .line 1
    iput-object p1, p0, Lx0/g;->i:Ljava/lang/Cloneable;

    .line 2
    invoke-direct {p0}, Lnm/t;-><init>()V

    return-void
.end method

.method public constructor <init>([I)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lx0/g;->e:I

    .line 3
    invoke-direct {p0}, Lnm/t;-><init>()V

    iput-object p1, p0, Lx0/g;->i:Ljava/lang/Cloneable;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 3

    iget v0, p0, Lx0/g;->e:I

    iget-object v1, p0, Lx0/g;->i:Ljava/lang/Cloneable;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v1, Landroid/util/SparseIntArray;

    iget v0, p0, Lx0/g;->h:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lx0/g;->h:I

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result p0

    return p0

    :goto_0
    :try_start_0
    check-cast v1, [I

    iget v0, p0, Lx0/g;->h:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lx0/g;->h:I

    aget p0, v1, v0
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception v0

    iget v1, p0, Lx0/g;->h:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lx0/g;->h:I

    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final hasNext()Z
    .locals 4

    iget v0, p0, Lx0/g;->e:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, Lx0/g;->i:Ljava/lang/Cloneable;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget p0, p0, Lx0/g;->h:I

    check-cast v3, Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ge p0, v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    :goto_1
    iget p0, p0, Lx0/g;->h:I

    check-cast v3, [I

    array-length v0, v3

    if-ge p0, v0, :cond_1

    goto :goto_2

    :cond_1
    move v1, v2

    :goto_2
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
