.class public final Landroidx/activity/result/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ly0/x;


# instance fields
.field public e:I

.field public h:I

.field public final i:Ljava/lang/Object;

.field public j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(ILnn/r;[B)V
    .locals 0

    .line 1
    iput-object p2, p0, Landroidx/activity/result/j;->i:Ljava/lang/Object;

    iput p1, p0, Landroidx/activity/result/j;->e:I

    iput-object p3, p0, Landroidx/activity/result/j;->j:Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, p0, Landroidx/activity/result/j;->h:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(La7/l;Landroidx/appcompat/widget/x2;)V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroidx/activity/result/j;->i:Ljava/lang/Object;

    .line 6
    iput-object p1, p0, Landroidx/activity/result/j;->j:Ljava/lang/Object;

    const/16 p1, 0x1a

    const/4 v0, 0x0

    .line 7
    invoke-virtual {p2, p1, v0}, Landroidx/appcompat/widget/x2;->i(II)I

    move-result p1

    iput p1, p0, Landroidx/activity/result/j;->e:I

    const/16 p1, 0x2f

    .line 8
    invoke-virtual {p2, p1, v0}, Landroidx/appcompat/widget/x2;->i(II)I

    move-result p1

    iput p1, p0, Landroidx/activity/result/j;->h:I

    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/datepicker/MaterialDatePicker;ILandroid/view/View;I)V
    .locals 0

    .line 3
    iput-object p1, p0, Landroidx/activity/result/j;->j:Ljava/lang/Object;

    iput p2, p0, Landroidx/activity/result/j;->e:I

    iput-object p3, p0, Landroidx/activity/result/j;->i:Ljava/lang/Object;

    iput p4, p0, Landroidx/activity/result/j;->h:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lnn/r;Ljava/lang/String;)Landroidx/activity/result/j;
    .locals 11

    sget-object v0, Lon/c;->i:Ljava/nio/charset/Charset;

    if-eqz p0, :cond_2

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lnn/r;->b:Ljava/lang/String;

    if-eqz v2, :cond_0

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_0
    move-object v2, v1

    :goto_0
    if-nez v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "; charset=utf-8"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :try_start_1
    invoke-static {p0}, Lnn/r;->a(Ljava/lang/String;)Lnn/r;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-object p0, v1

    goto :goto_1

    :cond_1
    move-object v0, v2

    :cond_2
    :goto_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    array-length v0, p1

    array-length v1, p1

    int-to-long v1, v1

    const/4 v3, 0x0

    int-to-long v3, v3

    int-to-long v5, v0

    sget-object v7, Lon/c;->a:[B

    or-long v7, v3, v5

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-ltz v7, :cond_3

    cmp-long v7, v3, v1

    if-gtz v7, :cond_3

    sub-long/2addr v1, v3

    cmp-long v1, v1, v5

    if-ltz v1, :cond_3

    new-instance v1, Landroidx/activity/result/j;

    invoke-direct {v1, v0, p0, p1}, Landroidx/activity/result/j;-><init>(ILnn/r;[B)V

    return-object v1

    :cond_3
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>()V

    throw p0
.end method


# virtual methods
.method public final f(Landroid/view/View;Ly0/y1;)Ly0/y1;
    .locals 4

    iget-object p1, p2, Ly0/y1;->a:Ly0/w1;

    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Ly0/w1;->f(I)Lr0/c;

    move-result-object p1

    iget p1, p1, Lr0/c;->b:I

    iget v0, p0, Landroidx/activity/result/j;->e:I

    iget-object v1, p0, Landroidx/activity/result/j;->i:Ljava/lang/Object;

    if-ltz v0, :cond_0

    move-object v0, v1

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v3, p0, Landroidx/activity/result/j;->e:I

    add-int/2addr v3, p1

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    iget p0, p0, Landroidx/activity/result/j;->h:I

    add-int/2addr p0, p1

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result p1

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    invoke-virtual {v1, v0, p0, p1, v2}, Landroid/view/View;->setPadding(IIII)V

    return-object p2
.end method
