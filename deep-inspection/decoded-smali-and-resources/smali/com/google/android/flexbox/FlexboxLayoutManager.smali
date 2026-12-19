.class public Lcom/google/android/flexbox/FlexboxLayoutManager;
.super Landroidx/recyclerview/widget/x1;
.source "SourceFile"

# interfaces
.implements Lr5/a;
.implements Landroidx/recyclerview/widget/o2;


# static fields
.field public static final U:Landroid/graphics/Rect;


# instance fields
.field public A:Z

.field public B:Z

.field public C:Ljava/util/List;

.field public final D:Lr5/e;

.field public E:Landroidx/recyclerview/widget/f2;

.field public F:Landroidx/recyclerview/widget/p2;

.field public G:Lr5/h;

.field public final H:Lr5/f;

.field public I:Landroidx/recyclerview/widget/z0;

.field public J:Landroidx/recyclerview/widget/z0;

.field public K:Lr5/i;

.field public L:I

.field public M:I

.field public N:I

.field public O:I

.field public final P:Landroid/util/SparseArray;

.field public final Q:Landroid/content/Context;

.field public R:Landroid/view/View;

.field public S:I

.field public final T:Lr5/d;

.field public v:I

.field public w:I

.field public x:I

.field public y:I

.field public final z:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->U:Landroid/graphics/Rect;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroidx/recyclerview/widget/x1;-><init>()V

    const/4 v0, -0x1

    .line 2
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->z:I

    .line 3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    .line 4
    new-instance v1, Lr5/e;

    invoke-direct {v1, p0}, Lr5/e;-><init>(Lr5/a;)V

    iput-object v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    .line 5
    new-instance v1, Lr5/f;

    invoke-direct {v1, p0}, Lr5/f;-><init>(Lcom/google/android/flexbox/FlexboxLayoutManager;)V

    iput-object v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->H:Lr5/f;

    .line 6
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->L:I

    const/high16 v1, -0x80000000

    .line 7
    iput v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->M:I

    .line 8
    iput v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->N:I

    .line 9
    iput v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->O:I

    .line 10
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->P:Landroid/util/SparseArray;

    .line 11
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->S:I

    .line 12
    new-instance v0, Lr5/d;

    invoke-direct {v0}, Lr5/d;-><init>()V

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->T:Lr5/d;

    const/4 v0, 0x0

    .line 13
    invoke-virtual {p0, v0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->h1(I)V

    .line 14
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->i1()V

    const/4 v0, 0x4

    .line 15
    invoke-virtual {p0, v0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->g1(I)V

    .line 16
    iput-object p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->Q:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 2

    .line 17
    invoke-direct {p0}, Landroidx/recyclerview/widget/x1;-><init>()V

    const/4 v0, -0x1

    .line 18
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->z:I

    .line 19
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    .line 20
    new-instance v1, Lr5/e;

    invoke-direct {v1, p0}, Lr5/e;-><init>(Lr5/a;)V

    iput-object v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    .line 21
    new-instance v1, Lr5/f;

    invoke-direct {v1, p0}, Lr5/f;-><init>(Lcom/google/android/flexbox/FlexboxLayoutManager;)V

    iput-object v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->H:Lr5/f;

    .line 22
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->L:I

    const/high16 v1, -0x80000000

    .line 23
    iput v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->M:I

    .line 24
    iput v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->N:I

    .line 25
    iput v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->O:I

    .line 26
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->P:Landroid/util/SparseArray;

    .line 27
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->S:I

    .line 28
    new-instance v0, Lr5/d;

    invoke-direct {v0}, Lr5/d;-><init>()V

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->T:Lr5/d;

    .line 29
    invoke-static {p1, p2, p3, p4}, Landroidx/recyclerview/widget/x1;->L(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroidx/recyclerview/widget/w1;

    move-result-object p2

    .line 30
    iget p3, p2, Landroidx/recyclerview/widget/w1;->a:I

    const/4 p4, 0x1

    if-eqz p3, :cond_2

    if-eq p3, p4, :cond_0

    goto :goto_0

    .line 31
    :cond_0
    iget-boolean p2, p2, Landroidx/recyclerview/widget/w1;->c:Z

    if-eqz p2, :cond_1

    const/4 p2, 0x3

    .line 32
    invoke-virtual {p0, p2}, Lcom/google/android/flexbox/FlexboxLayoutManager;->h1(I)V

    goto :goto_0

    :cond_1
    const/4 p2, 0x2

    .line 33
    invoke-virtual {p0, p2}, Lcom/google/android/flexbox/FlexboxLayoutManager;->h1(I)V

    goto :goto_0

    .line 34
    :cond_2
    iget-boolean p2, p2, Landroidx/recyclerview/widget/w1;->c:Z

    if-eqz p2, :cond_3

    .line 35
    invoke-virtual {p0, p4}, Lcom/google/android/flexbox/FlexboxLayoutManager;->h1(I)V

    goto :goto_0

    :cond_3
    const/4 p2, 0x0

    .line 36
    invoke-virtual {p0, p2}, Lcom/google/android/flexbox/FlexboxLayoutManager;->h1(I)V

    .line 37
    :goto_0
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->i1()V

    const/4 p2, 0x4

    .line 38
    invoke-virtual {p0, p2}, Lcom/google/android/flexbox/FlexboxLayoutManager;->g1(I)V

    .line 39
    iput-object p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->Q:Landroid/content/Context;

    return-void
.end method

.method public static R(III)Z
    .locals 3

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/4 v1, 0x0

    if-lez p2, :cond_0

    if-eq p0, p2, :cond_0

    return v1

    :cond_0
    const/high16 p2, -0x80000000

    const/4 v2, 0x1

    if-eq v0, p2, :cond_4

    if-eqz v0, :cond_3

    const/high16 p2, 0x40000000    # 2.0f

    if-eq v0, p2, :cond_1

    return v1

    :cond_1
    if-ne p1, p0, :cond_2

    move v1, v2

    :cond_2
    return v1

    :cond_3
    return v2

    :cond_4
    if-lt p1, p0, :cond_5

    move v1, v2

    :cond_5
    return v1
.end method

.method private k1(Landroid/view/View;IILr5/g;)Z
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->isLayoutRequested()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean p0, p0, Landroidx/recyclerview/widget/x1;->n:Z

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p0

    iget v0, p4, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-static {p0, p2, v0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->R(III)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p0

    iget p1, p4, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {p0, p3, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->R(III)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method


# virtual methods
.method public final G0(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/p2;I)V
    .locals 0

    new-instance p2, Landroidx/recyclerview/widget/u0;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p2, p1}, Landroidx/recyclerview/widget/u0;-><init>(Landroid/content/Context;)V

    iput p3, p2, Landroidx/recyclerview/widget/u0;->a:I

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/x1;->H0(Landroidx/recyclerview/widget/u0;)V

    return-void
.end method

.method public final J0(Landroidx/recyclerview/widget/p2;)I
    .locals 3

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v0

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->M0()V

    invoke-virtual {p0, v0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->O0(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->Q0(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p1

    if-eqz p1, :cond_2

    if-eqz v2, :cond_2

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result p1

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v0

    sub-int/2addr p1, v0

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/z0;->k()I

    move-result p0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v1
.end method

.method public final K0(Landroidx/recyclerview/widget/p2;)I
    .locals 6

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->O0(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->Q0(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p1

    if-eqz p1, :cond_3

    if-eqz v2, :cond_3

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v2}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result p1

    invoke-static {v0}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v3

    iget-object v4, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v4, v0}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v0

    iget-object v4, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v4, v2}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v4

    sub-int/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget-object v4, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    iget-object v4, v4, Lr5/e;->c:[I

    aget p1, v4, p1

    if-eqz p1, :cond_3

    const/4 v5, -0x1

    if-ne p1, v5, :cond_2

    goto :goto_0

    :cond_2
    aget v1, v4, v3

    sub-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x1

    int-to-float v0, v0

    int-to-float v1, v1

    div-float/2addr v0, v1

    int-to-float p1, p1

    mul-float/2addr p1, v0

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v0

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result p0

    sub-int/2addr v0, p0

    int-to-float p0, v0

    add-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    :cond_3
    :goto_0
    return v1
.end method

.method public final L0(Landroidx/recyclerview/widget/p2;)I
    .locals 5

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->O0(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->Q0(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v3

    if-eqz v3, :cond_4

    if-eqz v2, :cond_4

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v3

    invoke-virtual {p0, v1, v3}, Lcom/google/android/flexbox/FlexboxLayoutManager;->S0(II)Landroid/view/View;

    move-result-object v1

    const/4 v3, -0x1

    if-nez v1, :cond_2

    move v1, v3

    goto :goto_0

    :cond_2
    invoke-static {v1}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v1

    :goto_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {p0, v4, v3}, Lcom/google/android/flexbox/FlexboxLayoutManager;->S0(II)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {v4}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v3

    :goto_1
    iget-object v4, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v4, v0}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v0

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result p0

    sub-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    sub-int/2addr v3, v1

    add-int/lit8 v3, v3, 0x1

    int-to-float p0, p0

    int-to-float v0, v3

    div-float/2addr p0, v0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p0, p1

    float-to-int p0, p0

    return p0

    :cond_4
    :goto_2
    return v1
.end method

.method public final M0()V
    .locals 1

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->w:I

    if-nez v0, :cond_1

    invoke-static {p0}, Landroidx/recyclerview/widget/a1;->a(Landroidx/recyclerview/widget/x1;)Landroidx/recyclerview/widget/z0;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-static {p0}, Landroidx/recyclerview/widget/a1;->c(Landroidx/recyclerview/widget/x1;)Landroidx/recyclerview/widget/z0;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->J:Landroidx/recyclerview/widget/z0;

    goto :goto_0

    :cond_1
    invoke-static {p0}, Landroidx/recyclerview/widget/a1;->c(Landroidx/recyclerview/widget/x1;)Landroidx/recyclerview/widget/z0;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-static {p0}, Landroidx/recyclerview/widget/a1;->a(Landroidx/recyclerview/widget/x1;)Landroidx/recyclerview/widget/z0;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->J:Landroidx/recyclerview/widget/z0;

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->w:I

    if-nez v0, :cond_3

    invoke-static {p0}, Landroidx/recyclerview/widget/a1;->c(Landroidx/recyclerview/widget/x1;)Landroidx/recyclerview/widget/z0;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-static {p0}, Landroidx/recyclerview/widget/a1;->a(Landroidx/recyclerview/widget/x1;)Landroidx/recyclerview/widget/z0;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->J:Landroidx/recyclerview/widget/z0;

    goto :goto_0

    :cond_3
    invoke-static {p0}, Landroidx/recyclerview/widget/a1;->a(Landroidx/recyclerview/widget/x1;)Landroidx/recyclerview/widget/z0;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-static {p0}, Landroidx/recyclerview/widget/a1;->c(Landroidx/recyclerview/widget/x1;)Landroidx/recyclerview/widget/z0;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->J:Landroidx/recyclerview/widget/z0;

    :goto_0
    return-void
.end method

.method public final N0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Lr5/h;)I
    .locals 31

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    iget v3, v2, Lr5/h;->f:I

    const/high16 v4, -0x80000000

    if-eq v3, v4, :cond_1

    iget v5, v2, Lr5/h;->a:I

    if-gez v5, :cond_0

    add-int/2addr v3, v5

    iput v3, v2, Lr5/h;->f:I

    :cond_0
    invoke-virtual {v0, v1, v2}, Lcom/google/android/flexbox/FlexboxLayoutManager;->f1(Landroidx/recyclerview/widget/f2;Lr5/h;)V

    :cond_1
    iget v3, v2, Lr5/h;->a:I

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v5

    move v7, v3

    const/4 v8, 0x0

    :goto_0
    if-gtz v7, :cond_3

    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget-boolean v9, v9, Lr5/h;->b:Z

    if-eqz v9, :cond_2

    goto :goto_1

    :cond_2
    move/from16 v26, v3

    move/from16 v22, v8

    goto/16 :goto_18

    :cond_3
    :goto_1
    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    iget v10, v2, Lr5/h;->d:I

    if-ltz v10, :cond_4

    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v12

    if-ge v10, v12, :cond_4

    iget v10, v2, Lr5/h;->c:I

    if-ltz v10, :cond_4

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    if-ge v10, v9, :cond_4

    const/4 v9, 0x1

    goto :goto_2

    :cond_4
    const/4 v9, 0x0

    :goto_2
    if-eqz v9, :cond_2

    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    iget v10, v2, Lr5/h;->c:I

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lr5/c;

    iget v10, v9, Lr5/c;->k:I

    iput v10, v2, Lr5/h;->d:I

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v10

    const/4 v4, -0x1

    const/high16 v17, 0x40000000    # 2.0f

    const/16 v20, 0x20

    sget-object v6, Lcom/google/android/flexbox/FlexboxLayoutManager;->U:Landroid/graphics/Rect;

    const-string v12, "Invalid justifyContent is set: "

    iget-object v14, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    iget-object v15, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->H:Lr5/f;

    if-eqz v10, :cond_14

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->H()I

    move-result v10

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->I()I

    move-result v23

    iget v13, v0, Landroidx/recyclerview/widget/x1;->t:I

    iget v11, v2, Lr5/h;->e:I

    move/from16 v26, v3

    iget v3, v2, Lr5/h;->i:I

    if-ne v3, v4, :cond_5

    iget v3, v9, Lr5/c;->c:I

    sub-int/2addr v11, v3

    :cond_5
    iget v3, v2, Lr5/h;->d:I

    iget v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->x:I

    if-eqz v4, :cond_e

    const/4 v1, 0x1

    if-eq v4, v1, :cond_d

    const/4 v1, 0x2

    if-eq v4, v1, :cond_c

    const/4 v1, 0x3

    if-eq v4, v1, :cond_a

    const/4 v1, 0x4

    if-eq v4, v1, :cond_8

    const/4 v1, 0x5

    if-ne v4, v1, :cond_7

    iget v1, v9, Lr5/c;->d:I

    if-eqz v1, :cond_6

    iget v4, v9, Lr5/c;->a:I

    sub-int v4, v13, v4

    int-to-float v4, v4

    add-int/lit8 v1, v1, 0x1

    int-to-float v1, v1

    div-float/2addr v4, v1

    goto :goto_3

    :cond_6
    const/4 v4, 0x0

    :goto_3
    int-to-float v1, v10

    add-float/2addr v1, v4

    sub-int v13, v13, v23

    int-to-float v10, v13

    sub-float/2addr v10, v4

    goto :goto_7

    :cond_7
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->x:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_8
    iget v1, v9, Lr5/c;->d:I

    if-eqz v1, :cond_9

    iget v4, v9, Lr5/c;->a:I

    sub-int v4, v13, v4

    int-to-float v4, v4

    int-to-float v1, v1

    div-float/2addr v4, v1

    goto :goto_4

    :cond_9
    const/4 v4, 0x0

    :goto_4
    int-to-float v1, v10

    div-float v10, v4, v17

    add-float/2addr v1, v10

    sub-int v13, v13, v23

    int-to-float v12, v13

    sub-float v10, v12, v10

    goto :goto_7

    :cond_a
    int-to-float v1, v10

    iget v4, v9, Lr5/c;->d:I

    const/4 v10, 0x1

    if-eq v4, v10, :cond_b

    add-int/lit8 v4, v4, -0x1

    int-to-float v4, v4

    move/from16 v16, v4

    goto :goto_5

    :cond_b
    const/high16 v16, 0x3f800000    # 1.0f

    :goto_5
    iget v4, v9, Lr5/c;->a:I

    sub-int v4, v13, v4

    int-to-float v4, v4

    div-float v4, v4, v16

    sub-int v13, v13, v23

    int-to-float v10, v13

    goto :goto_7

    :cond_c
    int-to-float v1, v10

    iget v4, v9, Lr5/c;->a:I

    sub-int v4, v13, v4

    int-to-float v4, v4

    div-float v4, v4, v17

    add-float/2addr v1, v4

    sub-int v13, v13, v23

    int-to-float v10, v13

    sub-float/2addr v10, v4

    goto :goto_6

    :cond_d
    iget v1, v9, Lr5/c;->a:I

    sub-int/2addr v13, v1

    add-int v13, v13, v23

    int-to-float v4, v13

    sub-int/2addr v1, v10

    int-to-float v1, v1

    move v10, v1

    move v1, v4

    goto :goto_6

    :cond_e
    int-to-float v1, v10

    sub-int v13, v13, v23

    int-to-float v4, v13

    move v10, v4

    :goto_6
    const/4 v4, 0x0

    :goto_7
    iget v12, v15, Lr5/f;->d:I

    int-to-float v12, v12

    sub-float/2addr v1, v12

    sub-float/2addr v10, v12

    const/4 v12, 0x0

    invoke-static {v4, v12}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget v15, v9, Lr5/c;->d:I

    move v13, v3

    move/from16 v23, v7

    const/4 v12, 0x0

    :goto_8
    add-int v7, v3, v15

    if-ge v13, v7, :cond_13

    invoke-virtual {v0, v13}, Lcom/google/android/flexbox/FlexboxLayoutManager;->Z0(I)Landroid/view/View;

    move-result-object v7

    if-nez v7, :cond_f

    move/from16 v19, v3

    move/from16 v30, v11

    move/from16 v27, v13

    move-object v3, v14

    move/from16 v29, v15

    goto/16 :goto_b

    :cond_f
    move/from16 v19, v3

    iget v3, v2, Lr5/h;->i:I

    move/from16 v16, v15

    const/4 v15, 0x1

    if-ne v3, v15, :cond_10

    invoke-virtual {v0, v6, v7}, Landroidx/recyclerview/widget/x1;->g(Landroid/graphics/Rect;Landroid/view/View;)V

    invoke-virtual {v0, v7}, Landroidx/recyclerview/widget/x1;->d(Landroid/view/View;)V

    goto :goto_9

    :cond_10
    invoke-virtual {v0, v6, v7}, Landroidx/recyclerview/widget/x1;->g(Landroid/graphics/Rect;Landroid/view/View;)V

    const/4 v3, 0x0

    invoke-virtual {v0, v7, v12, v3}, Landroidx/recyclerview/widget/x1;->e(Landroid/view/View;IZ)V

    add-int/lit8 v12, v12, 0x1

    :goto_9
    move v3, v12

    iget-object v12, v14, Lr5/e;->d:[J

    move-object/from16 v18, v14

    aget-wide v14, v12, v13

    long-to-int v12, v14

    shr-long v14, v14, v20

    long-to-int v14, v14

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    check-cast v15, Lr5/g;

    invoke-direct {v0, v7, v12, v14, v15}, Lcom/google/android/flexbox/FlexboxLayoutManager;->k1(Landroid/view/View;IILr5/g;)Z

    move-result v17

    if-eqz v17, :cond_11

    invoke-virtual {v7, v12, v14}, Landroid/view/View;->measure(II)V

    :cond_11
    iget v12, v15, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-static {v7}, Landroidx/recyclerview/widget/x1;->F(Landroid/view/View;)I

    move-result v14

    add-int/2addr v14, v12

    int-to-float v12, v14

    add-float/2addr v1, v12

    iget v12, v15, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-static {v7}, Landroidx/recyclerview/widget/x1;->M(Landroid/view/View;)I

    move-result v14

    add-int/2addr v14, v12

    int-to-float v12, v14

    sub-float/2addr v10, v12

    invoke-static {v7}, Landroidx/recyclerview/widget/x1;->O(Landroid/view/View;)I

    move-result v12

    add-int v17, v12, v11

    iget-boolean v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v12, :cond_12

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v21

    sub-int v21, v14, v21

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v22

    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    move-result v14

    add-int v24, v14, v17

    move/from16 v27, v13

    move-object v13, v7

    move/from16 v28, v3

    move-object/from16 v3, v18

    move-object v14, v9

    move/from16 v30, v11

    move-object v11, v15

    move/from16 v29, v16

    move/from16 v15, v21

    move/from16 v16, v17

    move/from16 v17, v22

    move/from16 v18, v24

    invoke-virtual/range {v12 .. v18}, Lr5/e;->l(Landroid/view/View;Lr5/c;IIII)V

    goto :goto_a

    :cond_12
    move/from16 v28, v3

    move/from16 v30, v11

    move/from16 v27, v13

    move-object v11, v15

    move/from16 v29, v16

    move-object/from16 v3, v18

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v15

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v14

    add-int v18, v14, v13

    invoke-virtual {v7}, Landroid/view/View;->getMeasuredHeight()I

    move-result v13

    add-int v21, v13, v17

    move-object v13, v7

    move-object v14, v9

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v21

    invoke-virtual/range {v12 .. v18}, Lr5/e;->l(Landroid/view/View;Lr5/c;IIII)V

    :goto_a
    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v12

    iget v13, v11, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v12, v13

    invoke-static {v7}, Landroidx/recyclerview/widget/x1;->M(Landroid/view/View;)I

    move-result v13

    add-int/2addr v13, v12

    int-to-float v12, v13

    add-float/2addr v12, v4

    add-float/2addr v12, v1

    invoke-virtual {v7}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    iget v11, v11, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v1, v11

    invoke-static {v7}, Landroidx/recyclerview/widget/x1;->F(Landroid/view/View;)I

    move-result v7

    add-int/2addr v7, v1

    int-to-float v1, v7

    add-float/2addr v1, v4

    sub-float/2addr v10, v1

    move v1, v12

    move/from16 v12, v28

    :goto_b
    add-int/lit8 v13, v27, 0x1

    move-object v14, v3

    move/from16 v3, v19

    move/from16 v15, v29

    move/from16 v11, v30

    goto/16 :goto_8

    :cond_13
    iget-object v1, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v1, v1, Lr5/h;->i:I

    iget v3, v2, Lr5/h;->c:I

    add-int/2addr v3, v1

    iput v3, v2, Lr5/h;->c:I

    iget v1, v9, Lr5/c;->c:I

    move/from16 v27, v5

    move/from16 v22, v8

    goto/16 :goto_16

    :cond_14
    move/from16 v26, v3

    move/from16 v23, v7

    move-object v3, v14

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->J()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->G()I

    move-result v7

    iget v10, v0, Landroidx/recyclerview/widget/x1;->u:I

    iget v11, v2, Lr5/h;->e:I

    iget v13, v2, Lr5/h;->i:I

    if-ne v13, v4, :cond_15

    iget v4, v9, Lr5/c;->c:I

    sub-int v13, v11, v4

    add-int/2addr v11, v4

    move v4, v11

    move v11, v13

    goto :goto_c

    :cond_15
    move v4, v11

    :goto_c
    iget v14, v2, Lr5/h;->d:I

    iget v13, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->x:I

    if-eqz v13, :cond_1e

    move/from16 v27, v5

    const/4 v5, 0x1

    if-eq v13, v5, :cond_1d

    const/4 v5, 0x2

    if-eq v13, v5, :cond_1c

    const/4 v5, 0x3

    if-eq v13, v5, :cond_1a

    const/4 v5, 0x4

    if-eq v13, v5, :cond_18

    const/4 v5, 0x5

    if-ne v13, v5, :cond_17

    iget v5, v9, Lr5/c;->d:I

    if-eqz v5, :cond_16

    iget v12, v9, Lr5/c;->a:I

    sub-int v12, v10, v12

    int-to-float v12, v12

    add-int/lit8 v5, v5, 0x1

    int-to-float v5, v5

    div-float/2addr v12, v5

    goto :goto_d

    :cond_16
    const/4 v12, 0x0

    :goto_d
    int-to-float v1, v1

    add-float/2addr v1, v12

    sub-int/2addr v10, v7

    int-to-float v5, v10

    sub-float/2addr v5, v12

    goto :goto_11

    :cond_17
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->x:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_18
    iget v5, v9, Lr5/c;->d:I

    if-eqz v5, :cond_19

    iget v12, v9, Lr5/c;->a:I

    sub-int v12, v10, v12

    int-to-float v12, v12

    int-to-float v5, v5

    div-float/2addr v12, v5

    goto :goto_e

    :cond_19
    const/4 v12, 0x0

    :goto_e
    int-to-float v1, v1

    div-float v5, v12, v17

    add-float/2addr v1, v5

    sub-int/2addr v10, v7

    int-to-float v7, v10

    sub-float v5, v7, v5

    goto :goto_11

    :cond_1a
    int-to-float v1, v1

    iget v5, v9, Lr5/c;->d:I

    const/4 v12, 0x1

    if-eq v5, v12, :cond_1b

    add-int/lit8 v5, v5, -0x1

    int-to-float v13, v5

    goto :goto_f

    :cond_1b
    const/high16 v13, 0x3f800000    # 1.0f

    :goto_f
    iget v5, v9, Lr5/c;->a:I

    sub-int v5, v10, v5

    int-to-float v5, v5

    div-float v12, v5, v13

    sub-int/2addr v10, v7

    int-to-float v5, v10

    goto :goto_11

    :cond_1c
    int-to-float v1, v1

    iget v5, v9, Lr5/c;->a:I

    sub-int v5, v10, v5

    int-to-float v5, v5

    div-float v5, v5, v17

    add-float/2addr v1, v5

    sub-int/2addr v10, v7

    int-to-float v7, v10

    sub-float/2addr v7, v5

    move v5, v7

    goto :goto_10

    :cond_1d
    iget v5, v9, Lr5/c;->a:I

    sub-int/2addr v10, v5

    add-int/2addr v10, v7

    int-to-float v7, v10

    sub-int/2addr v5, v1

    int-to-float v1, v5

    move v5, v1

    move v1, v7

    goto :goto_10

    :cond_1e
    move/from16 v27, v5

    int-to-float v1, v1

    sub-int/2addr v10, v7

    int-to-float v5, v10

    :goto_10
    const/4 v12, 0x0

    :goto_11
    iget v7, v15, Lr5/f;->d:I

    int-to-float v7, v7

    sub-float/2addr v1, v7

    sub-float/2addr v5, v7

    const/4 v7, 0x0

    invoke-static {v12, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    iget v10, v9, Lr5/c;->d:I

    move v12, v5

    move v15, v14

    const/4 v5, 0x0

    :goto_12
    add-int v13, v14, v10

    if-ge v15, v13, :cond_25

    invoke-virtual {v0, v15}, Lcom/google/android/flexbox/FlexboxLayoutManager;->Z0(I)Landroid/view/View;

    move-result-object v13

    if-nez v13, :cond_1f

    move/from16 v24, v7

    move/from16 v22, v8

    move/from16 v21, v10

    move/from16 v29, v14

    move/from16 v30, v15

    const/16 v25, 0x1

    goto/16 :goto_15

    :cond_1f
    move/from16 v21, v10

    iget-object v10, v3, Lr5/e;->d:[J

    move/from16 v24, v7

    move/from16 v22, v8

    aget-wide v7, v10, v15

    long-to-int v10, v7

    shr-long v7, v7, v20

    long-to-int v7, v7

    invoke-virtual {v13}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Lr5/g;

    invoke-direct {v0, v13, v10, v7, v8}, Lcom/google/android/flexbox/FlexboxLayoutManager;->k1(Landroid/view/View;IILr5/g;)Z

    move-result v16

    if-eqz v16, :cond_20

    invoke-virtual {v13, v10, v7}, Landroid/view/View;->measure(II)V

    :cond_20
    iget v7, v8, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-static {v13}, Landroidx/recyclerview/widget/x1;->O(Landroid/view/View;)I

    move-result v10

    add-int/2addr v10, v7

    int-to-float v7, v10

    add-float/2addr v1, v7

    iget v7, v8, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-static {v13}, Landroidx/recyclerview/widget/x1;->y(Landroid/view/View;)I

    move-result v10

    add-int/2addr v10, v7

    int-to-float v7, v10

    sub-float v7, v12, v7

    iget v10, v2, Lr5/h;->i:I

    const/4 v12, 0x1

    if-ne v10, v12, :cond_21

    invoke-virtual {v0, v6, v13}, Landroidx/recyclerview/widget/x1;->g(Landroid/graphics/Rect;Landroid/view/View;)V

    invoke-virtual {v0, v13}, Landroidx/recyclerview/widget/x1;->d(Landroid/view/View;)V

    const/4 v10, 0x0

    goto :goto_13

    :cond_21
    invoke-virtual {v0, v6, v13}, Landroidx/recyclerview/widget/x1;->g(Landroid/graphics/Rect;Landroid/view/View;)V

    const/4 v10, 0x0

    invoke-virtual {v0, v13, v5, v10}, Landroidx/recyclerview/widget/x1;->e(Landroid/view/View;IZ)V

    add-int/lit8 v5, v5, 0x1

    :goto_13
    invoke-static {v13}, Landroidx/recyclerview/widget/x1;->F(Landroid/view/View;)I

    move-result v16

    add-int v16, v16, v11

    invoke-static {v13}, Landroidx/recyclerview/widget/x1;->M(Landroid/view/View;)I

    move-result v17

    sub-int v18, v4, v17

    iget-boolean v10, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v10, :cond_23

    iget-boolean v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->B:Z

    if-eqz v12, :cond_22

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    invoke-virtual {v13}, Landroid/view/View;->getMeasuredWidth()I

    move-result v16

    sub-int v16, v18, v16

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v17

    invoke-virtual {v13}, Landroid/view/View;->getMeasuredHeight()I

    move-result v19

    sub-int v17, v17, v19

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v19

    const/16 v25, 0x1

    move-object/from16 v28, v13

    move/from16 v29, v14

    move-object v14, v9

    move/from16 v30, v15

    move v15, v10

    invoke-virtual/range {v12 .. v19}, Lr5/e;->m(Landroid/view/View;Lr5/c;ZIIII)V

    goto/16 :goto_14

    :cond_22
    move-object/from16 v28, v13

    move/from16 v29, v14

    move/from16 v30, v15

    const/16 v25, 0x1

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getMeasuredWidth()I

    move-result v13

    sub-int v16, v18, v13

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v17

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getMeasuredHeight()I

    move-result v14

    add-int v19, v14, v13

    move-object/from16 v13, v28

    move-object v14, v9

    move v15, v10

    invoke-virtual/range {v12 .. v19}, Lr5/e;->m(Landroid/view/View;Lr5/c;ZIIII)V

    goto :goto_14

    :cond_23
    move/from16 v25, v12

    move-object/from16 v28, v13

    move/from16 v29, v14

    move/from16 v30, v15

    iget-boolean v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->B:Z

    if-eqz v12, :cond_24

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getMeasuredHeight()I

    move-result v14

    sub-int v17, v13, v14

    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getMeasuredWidth()I

    move-result v13

    add-int v18, v13, v16

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v19

    move-object/from16 v13, v28

    move-object v14, v9

    move v15, v10

    invoke-virtual/range {v12 .. v19}, Lr5/e;->m(Landroid/view/View;Lr5/c;ZIIII)V

    goto :goto_14

    :cond_24
    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v17

    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getMeasuredWidth()I

    move-result v13

    add-int v18, v13, v16

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getMeasuredHeight()I

    move-result v14

    add-int v19, v14, v13

    move-object/from16 v13, v28

    move-object v14, v9

    move v15, v10

    invoke-virtual/range {v12 .. v19}, Lr5/e;->m(Landroid/view/View;Lr5/c;ZIIII)V

    :goto_14
    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getMeasuredHeight()I

    move-result v10

    iget v12, v8, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr v10, v12

    invoke-static/range {v28 .. v28}, Landroidx/recyclerview/widget/x1;->y(Landroid/view/View;)I

    move-result v12

    add-int/2addr v12, v10

    int-to-float v10, v12

    add-float v10, v10, v24

    add-float/2addr v10, v1

    invoke-virtual/range {v28 .. v28}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    iget v8, v8, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr v1, v8

    invoke-static/range {v28 .. v28}, Landroidx/recyclerview/widget/x1;->O(Landroid/view/View;)I

    move-result v8

    add-int/2addr v8, v1

    int-to-float v1, v8

    add-float v1, v1, v24

    sub-float/2addr v7, v1

    move v12, v7

    move v1, v10

    :goto_15
    add-int/lit8 v15, v30, 0x1

    move/from16 v10, v21

    move/from16 v8, v22

    move/from16 v7, v24

    move/from16 v14, v29

    goto/16 :goto_12

    :cond_25
    move/from16 v22, v8

    iget-object v1, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v1, v1, Lr5/h;->i:I

    iget v3, v2, Lr5/h;->c:I

    add-int/2addr v3, v1

    iput v3, v2, Lr5/h;->c:I

    iget v1, v9, Lr5/c;->c:I

    :goto_16
    add-int v8, v22, v1

    if-nez v27, :cond_26

    iget-boolean v1, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v1, :cond_26

    iget v1, v9, Lr5/c;->c:I

    iget v3, v2, Lr5/h;->i:I

    mul-int/2addr v1, v3

    iget v3, v2, Lr5/h;->e:I

    sub-int/2addr v3, v1

    iput v3, v2, Lr5/h;->e:I

    goto :goto_17

    :cond_26
    iget v1, v9, Lr5/c;->c:I

    iget v3, v2, Lr5/h;->i:I

    mul-int/2addr v1, v3

    iget v3, v2, Lr5/h;->e:I

    add-int/2addr v3, v1

    iput v3, v2, Lr5/h;->e:I

    :goto_17
    iget v1, v9, Lr5/c;->c:I

    sub-int v7, v23, v1

    move-object/from16 v1, p1

    move/from16 v3, v26

    move/from16 v5, v27

    const/high16 v4, -0x80000000

    goto/16 :goto_0

    :goto_18
    iget v1, v2, Lr5/h;->a:I

    sub-int v1, v1, v22

    iput v1, v2, Lr5/h;->a:I

    iget v3, v2, Lr5/h;->f:I

    const/high16 v4, -0x80000000

    if-eq v3, v4, :cond_28

    add-int v3, v3, v22

    iput v3, v2, Lr5/h;->f:I

    if-gez v1, :cond_27

    add-int/2addr v3, v1

    iput v3, v2, Lr5/h;->f:I

    :cond_27
    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v2}, Lcom/google/android/flexbox/FlexboxLayoutManager;->f1(Landroidx/recyclerview/widget/f2;Lr5/h;)V

    :cond_28
    iget v0, v2, Lr5/h;->a:I

    sub-int v3, v26, v0

    return v3
.end method

.method public final O0(I)Landroid/view/View;
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->T0(III)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    invoke-static {p1}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v1

    iget-object v2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    iget-object v2, v2, Lr5/e;->c:[I

    aget v1, v2, v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr5/c;

    invoke-virtual {p0, p1, v0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->P0(Landroid/view/View;Lr5/c;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final P0(Landroid/view/View;Lr5/c;)Landroid/view/View;
    .locals 5

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v0

    iget p2, p2, Lr5/c;->d:I

    const/4 v1, 0x1

    :goto_0
    if-ge v1, p2, :cond_3

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/16 v4, 0x8

    if-ne v3, v4, :cond_0

    goto :goto_2

    :cond_0
    iget-boolean v3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v3, :cond_1

    if-nez v0, :cond_1

    iget-object v3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3, p1}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v3

    iget-object v4, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v4, v2}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v4

    if-ge v3, v4, :cond_2

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3, p1}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v3

    iget-object v4, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v4, v2}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v4

    if-le v3, v4, :cond_2

    :goto_1
    move-object p1, v2

    :cond_2
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-object p1
.end method

.method public final Q()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final Q0(I)Landroid/view/View;
    .locals 2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v1, -0x1

    add-int/2addr v0, v1

    invoke-virtual {p0, v0, v1, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->T0(III)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-static {p1}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v0

    iget-object v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    iget-object v1, v1, Lr5/e;->c:[I

    aget v0, v1, v0

    iget-object v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr5/c;

    invoke-virtual {p0, p1, v0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->R0(Landroid/view/View;Lr5/c;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final R0(Landroid/view/View;Lr5/c;)Landroid/view/View;
    .locals 5

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v2

    iget p2, p2, Lr5/c;->d:I

    sub-int/2addr v2, p2

    add-int/lit8 v2, v2, -0x1

    :goto_0
    if-le v1, v2, :cond_3

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/16 v4, 0x8

    if-ne v3, v4, :cond_0

    goto :goto_2

    :cond_0
    iget-boolean v3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v3, :cond_1

    if-nez v0, :cond_1

    iget-object v3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3, p1}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v3

    iget-object v4, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v4, p2}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v4

    if-le v3, v4, :cond_2

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3, p1}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v3

    iget-object v4, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v4, p2}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v4

    if-ge v3, v4, :cond_2

    :goto_1
    move-object p1, p2

    :cond_2
    :goto_2
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_3
    return-object p1
.end method

.method public final S0(II)Landroid/view/View;
    .locals 13

    const/4 v0, 0x1

    if-le p2, p1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    if-eq p1, p2, :cond_7

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->H()I

    move-result v3

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->J()I

    move-result v4

    iget v5, p0, Landroidx/recyclerview/widget/x1;->t:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->I()I

    move-result v6

    sub-int/2addr v5, v6

    iget v6, p0, Landroidx/recyclerview/widget/x1;->u:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->G()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/y1;

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v8

    invoke-static {v2}, Landroidx/recyclerview/widget/x1;->F(Landroid/view/View;)I

    move-result v9

    sub-int/2addr v8, v9

    iget v7, v7, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    sub-int/2addr v8, v7

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/y1;

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v9

    invoke-static {v2}, Landroidx/recyclerview/widget/x1;->O(Landroid/view/View;)I

    move-result v10

    sub-int/2addr v9, v10

    iget v7, v7, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    sub-int/2addr v9, v7

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/y1;

    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v10

    invoke-static {v2}, Landroidx/recyclerview/widget/x1;->M(Landroid/view/View;)I

    move-result v11

    add-int/2addr v11, v10

    iget v7, v7, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v11, v7

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/y1;

    invoke-virtual {v2}, Landroid/view/View;->getBottom()I

    move-result v10

    invoke-static {v2}, Landroidx/recyclerview/widget/x1;->y(Landroid/view/View;)I

    move-result v12

    add-int/2addr v12, v10

    iget v7, v7, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr v12, v7

    const/4 v7, 0x0

    if-ge v8, v5, :cond_2

    if-lt v11, v3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v7

    goto :goto_2

    :cond_2
    :goto_1
    move v3, v0

    :goto_2
    if-ge v9, v6, :cond_4

    if-lt v12, v4, :cond_3

    goto :goto_3

    :cond_3
    move v4, v7

    goto :goto_4

    :cond_4
    :goto_3
    move v4, v0

    :goto_4
    if-eqz v3, :cond_5

    if-eqz v4, :cond_5

    move v7, v0

    :cond_5
    if-eqz v7, :cond_6

    return-object v2

    :cond_6
    add-int/2addr p1, v1

    goto :goto_0

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method public final T0(III)Landroid/view/View;
    .locals 7

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->M0()V

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    if-nez v0, :cond_0

    new-instance v0, Lr5/h;

    invoke-direct {v0}, Lr5/h;-><init>()V

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    :cond_0
    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v1

    if-le p2, p1, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    :goto_0
    const/4 v3, 0x0

    move-object v4, v3

    :goto_1
    if-eq p1, p2, :cond_7

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_2

    goto :goto_3

    :cond_2
    invoke-static {v5}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v6

    if-ltz v6, :cond_6

    if-ge v6, p3, :cond_6

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroidx/recyclerview/widget/y1;

    invoke-virtual {v6}, Landroidx/recyclerview/widget/y1;->c()Z

    move-result v6

    if-eqz v6, :cond_3

    if-nez v4, :cond_6

    move-object v4, v5

    goto :goto_3

    :cond_3
    iget-object v6, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v6, v5}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v6

    if-lt v6, v0, :cond_5

    iget-object v6, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v6, v5}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v6

    if-le v6, v1, :cond_4

    goto :goto_2

    :cond_4
    return-object v5

    :cond_5
    :goto_2
    if-nez v3, :cond_6

    move-object v3, v5

    :cond_6
    :goto_3
    add-int/2addr p1, v2

    goto :goto_1

    :cond_7
    if-eqz v3, :cond_8

    goto :goto_4

    :cond_8
    move-object v3, v4

    :goto_4
    return-object v3
.end method

.method public final U0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Z)I
    .locals 2

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v0

    sub-int v0, p1, v0

    if-lez v0, :cond_1

    invoke-virtual {p0, v0, p2, p3}, Lcom/google/android/flexbox/FlexboxLayoutManager;->c1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p2

    goto :goto_1

    :cond_1
    return v1

    :cond_2
    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v0

    sub-int/2addr v0, p1

    if-lez v0, :cond_4

    neg-int v0, v0

    invoke-virtual {p0, v0, p2, p3}, Lcom/google/android/flexbox/FlexboxLayoutManager;->c1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p2

    neg-int p2, p2

    :goto_1
    add-int/2addr p1, p2

    if-eqz p4, :cond_3

    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p3}, Landroidx/recyclerview/widget/z0;->h()I

    move-result p3

    sub-int/2addr p3, p1

    if-lez p3, :cond_3

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p0, p3}, Landroidx/recyclerview/widget/z0;->o(I)V

    add-int/2addr p3, p2

    return p3

    :cond_3
    return p2

    :cond_4
    return v1
.end method

.method public final V()V
    .locals 0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->p0()V

    return-void
.end method

.method public final V0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Z)I
    .locals 2

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v0

    sub-int/2addr v0, p1

    if-lez v0, :cond_0

    neg-int v0, v0

    invoke-virtual {p0, v0, p2, p3}, Lcom/google/android/flexbox/FlexboxLayoutManager;->c1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p2

    goto :goto_0

    :cond_0
    return v1

    :cond_1
    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v0

    sub-int v0, p1, v0

    if-lez v0, :cond_3

    invoke-virtual {p0, v0, p2, p3}, Lcom/google/android/flexbox/FlexboxLayoutManager;->c1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p2

    neg-int p2, p2

    :goto_0
    add-int/2addr p1, p2

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p3}, Landroidx/recyclerview/widget/z0;->j()I

    move-result p3

    sub-int/2addr p1, p3

    if-lez p1, :cond_2

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    neg-int p3, p1

    invoke-virtual {p0, p3}, Landroidx/recyclerview/widget/z0;->o(I)V

    sub-int/2addr p2, p1

    :cond_2
    return p2

    :cond_3
    return v1
.end method

.method public final W(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iput-object p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->R:Landroid/view/View;

    return-void
.end method

.method public final W0(II)I
    .locals 2

    iget v0, p0, Landroidx/recyclerview/widget/x1;->u:I

    iget v1, p0, Landroidx/recyclerview/widget/x1;->s:I

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->i()Z

    move-result p0

    invoke-static {v0, v1, p1, p2, p0}, Landroidx/recyclerview/widget/x1;->B(IIIIZ)I

    move-result p0

    return p0
.end method

.method public final X(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    return-void
.end method

.method public final X0(II)I
    .locals 2

    iget v0, p0, Landroidx/recyclerview/widget/x1;->t:I

    iget v1, p0, Landroidx/recyclerview/widget/x1;->r:I

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->h()Z

    move-result p0

    invoke-static {v0, v1, p1, p2, p0}, Landroidx/recyclerview/widget/x1;->B(IIIIZ)I

    move-result p0

    return p0
.end method

.method public final Y0(Landroid/view/View;)I
    .locals 0

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1}, Landroidx/recyclerview/widget/x1;->O(Landroid/view/View;)I

    move-result p0

    invoke-static {p1}, Landroidx/recyclerview/widget/x1;->y(Landroid/view/View;)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-static {p1}, Landroidx/recyclerview/widget/x1;->F(Landroid/view/View;)I

    move-result p0

    invoke-static {p1}, Landroidx/recyclerview/widget/x1;->M(Landroid/view/View;)I

    move-result p1

    :goto_0
    add-int/2addr p1, p0

    return p1
.end method

.method public final Z0(I)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->P:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->E:Landroidx/recyclerview/widget/f2;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/f2;->d(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final a(I)Landroid/graphics/PointF;
    .locals 2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    invoke-static {v0}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v0

    if-ge p1, v0, :cond_2

    const/4 p1, -0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    :goto_0
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    new-instance p0, Landroid/graphics/PointF;

    int-to-float p1, p1

    invoke-direct {p0, v0, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p0

    :cond_3
    new-instance p0, Landroid/graphics/PointF;

    int-to-float p1, p1

    invoke-direct {p0, p1, v0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p0
.end method

.method public final a1()I
    .locals 0

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->F:Landroidx/recyclerview/widget/p2;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p0

    return p0
.end method

.method public b()I
    .locals 0

    iget p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->z:I

    return p0
.end method

.method public final b1()I
    .locals 4

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/high16 v2, -0x80000000

    :goto_0
    if-ge v1, v0, :cond_1

    iget-object v3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr5/c;

    iget v3, v3, Lr5/c;->a:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public c()Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    return-object p0
.end method

.method public final c1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 18

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_14

    if-nez p1, :cond_0

    goto/16 :goto_c

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->M0()V

    iget-object v1, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    const/4 v3, 0x1

    iput-boolean v3, v1, Lr5/h;->j:Z

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v1

    if-nez v1, :cond_1

    iget-boolean v1, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v1, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    const/4 v4, -0x1

    if-eqz v1, :cond_2

    if-gez p1, :cond_3

    goto :goto_1

    :cond_2
    if-lez p1, :cond_3

    :goto_1
    move v5, v3

    goto :goto_2

    :cond_3
    move v5, v4

    :goto_2
    invoke-static/range {p1 .. p1}, Ljava/lang/Math;->abs(I)I

    move-result v6

    iget-object v7, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iput v5, v7, Lr5/h;->i:I

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v7

    iget v8, v0, Landroidx/recyclerview/widget/x1;->t:I

    iget v9, v0, Landroidx/recyclerview/widget/x1;->r:I

    invoke-static {v8, v9}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    iget v9, v0, Landroidx/recyclerview/widget/x1;->u:I

    iget v10, v0, Landroidx/recyclerview/widget/x1;->s:I

    invoke-static {v9, v10}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    if-nez v7, :cond_4

    iget-boolean v10, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v10, :cond_4

    move v10, v3

    goto :goto_3

    :cond_4
    move v10, v2

    :goto_3
    iget-object v15, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    if-ne v5, v3, :cond_a

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v11

    sub-int/2addr v11, v3

    invoke-virtual {v0, v11}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v11

    if-nez v11, :cond_5

    goto/16 :goto_a

    :cond_5
    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget-object v13, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v13, v11}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v13

    iput v13, v12, Lr5/h;->e:I

    invoke-static {v11}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v12

    iget-object v13, v15, Lr5/e;->c:[I

    aget v13, v13, v12

    iget-object v14, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v14, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lr5/c;

    invoke-virtual {v0, v11, v13}, Lcom/google/android/flexbox/FlexboxLayoutManager;->R0(Landroid/view/View;Lr5/c;)Landroid/view/View;

    move-result-object v11

    iget-object v13, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iput v3, v13, Lr5/h;->h:I

    add-int/2addr v12, v3

    iput v12, v13, Lr5/h;->d:I

    iget-object v14, v15, Lr5/e;->c:[I

    array-length v3, v14

    if-gt v3, v12, :cond_6

    iput v4, v13, Lr5/h;->c:I

    goto :goto_4

    :cond_6
    aget v3, v14, v12

    iput v3, v13, Lr5/h;->c:I

    :goto_4
    if-eqz v10, :cond_7

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3, v11}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v3

    iput v3, v13, Lr5/h;->e:I

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget-object v10, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v10, v11}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v10

    neg-int v10, v10

    iget-object v11, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v11}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v11

    add-int/2addr v11, v10

    iput v11, v3, Lr5/h;->f:I

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v10, v3, Lr5/h;->f:I

    invoke-static {v10, v2}, Ljava/lang/Math;->max(II)I

    move-result v10

    iput v10, v3, Lr5/h;->f:I

    goto :goto_5

    :cond_7
    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3, v11}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v3

    iput v3, v13, Lr5/h;->e:I

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget-object v10, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v10, v11}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v10

    iget-object v11, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v11}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v11

    sub-int/2addr v10, v11

    iput v10, v3, Lr5/h;->f:I

    :goto_5
    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v3, v3, Lr5/h;->c:I

    if-eq v3, v4, :cond_8

    iget-object v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v10, 0x1

    sub-int/2addr v4, v10

    if-le v3, v4, :cond_10

    :cond_8
    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v3, v3, Lr5/h;->d:I

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->a1()I

    move-result v4

    if-gt v3, v4, :cond_10

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v4, v3, Lr5/h;->f:I

    sub-int v14, v6, v4

    iget-object v11, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->T:Lr5/d;

    const/4 v4, 0x0

    iput-object v4, v11, Lr5/d;->a:Ljava/util/List;

    iput v2, v11, Lr5/d;->b:I

    if-lez v14, :cond_10

    if-eqz v7, :cond_9

    iget-object v10, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    iget v3, v3, Lr5/h;->d:I

    iget-object v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    const/16 v16, -0x1

    move v12, v8

    move v13, v9

    move-object v7, v15

    move v15, v3

    move-object/from16 v17, v4

    invoke-virtual/range {v10 .. v17}, Lr5/e;->b(Lr5/d;IIIIILjava/util/List;)V

    goto :goto_6

    :cond_9
    move-object v7, v15

    iget-object v10, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    iget v15, v3, Lr5/h;->d:I

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    const/16 v16, -0x1

    move v12, v9

    move v13, v8

    move-object/from16 v17, v3

    invoke-virtual/range {v10 .. v17}, Lr5/e;->b(Lr5/d;IIIIILjava/util/List;)V

    :goto_6
    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v3, v3, Lr5/h;->d:I

    invoke-virtual {v7, v8, v9, v3}, Lr5/e;->e(III)V

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v3, v3, Lr5/h;->d:I

    invoke-virtual {v7, v3}, Lr5/e;->q(I)V

    goto/16 :goto_9

    :cond_a
    move-object v7, v15

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_b

    goto/16 :goto_a

    :cond_b
    iget-object v8, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v3}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v9

    iput v9, v8, Lr5/h;->e:I

    invoke-static {v3}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v8

    iget-object v9, v7, Lr5/e;->c:[I

    aget v9, v9, v8

    iget-object v11, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v11, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lr5/c;

    invoke-virtual {v0, v3, v9}, Lcom/google/android/flexbox/FlexboxLayoutManager;->P0(Landroid/view/View;Lr5/c;)Landroid/view/View;

    move-result-object v3

    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    const/4 v11, 0x1

    iput v11, v9, Lr5/h;->h:I

    iget-object v7, v7, Lr5/e;->c:[I

    aget v7, v7, v8

    if-ne v7, v4, :cond_c

    move v7, v2

    :cond_c
    if-lez v7, :cond_d

    iget-object v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    add-int/lit8 v9, v7, -0x1

    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr5/c;

    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v4, v4, Lr5/c;->d:I

    sub-int/2addr v8, v4

    iput v8, v9, Lr5/h;->d:I

    goto :goto_7

    :cond_d
    iput v4, v9, Lr5/h;->d:I

    :goto_7
    iget-object v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    if-lez v7, :cond_e

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    goto :goto_8

    :cond_e
    move v7, v2

    :goto_8
    iput v7, v4, Lr5/h;->c:I

    if-eqz v10, :cond_f

    iget-object v7, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v7, v3}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v7

    iput v7, v4, Lr5/h;->e:I

    iget-object v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget-object v7, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v7, v3}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v3

    iget-object v7, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v7}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v7

    sub-int/2addr v3, v7

    iput v3, v4, Lr5/h;->f:I

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v4, v3, Lr5/h;->f:I

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v3, Lr5/h;->f:I

    goto :goto_9

    :cond_f
    iget-object v7, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v7, v3}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v7

    iput v7, v4, Lr5/h;->e:I

    iget-object v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget-object v7, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v7, v3}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v3

    neg-int v3, v3

    iget-object v7, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v7}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v7

    add-int/2addr v7, v3

    iput v7, v4, Lr5/h;->f:I

    :cond_10
    :goto_9
    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v4, v3, Lr5/h;->f:I

    sub-int v4, v6, v4

    iput v4, v3, Lr5/h;->a:I

    :goto_a
    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v4, v3, Lr5/h;->f:I

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    invoke-virtual {v0, v7, v8, v3}, Lcom/google/android/flexbox/FlexboxLayoutManager;->N0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Lr5/h;)I

    move-result v3

    add-int/2addr v3, v4

    if-gez v3, :cond_11

    return v2

    :cond_11
    if-eqz v1, :cond_12

    if-le v6, v3, :cond_13

    neg-int v1, v5

    mul-int/2addr v1, v3

    goto :goto_b

    :cond_12
    if-le v6, v3, :cond_13

    mul-int v1, v5, v3

    goto :goto_b

    :cond_13
    move/from16 v1, p1

    :goto_b
    iget-object v2, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    neg-int v3, v1

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/z0;->o(I)V

    iget-object v0, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iput v1, v0, Lr5/h;->g:I

    return v1

    :cond_14
    :goto_c
    return v2
.end method

.method public final d0(II)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->l1(I)V

    return-void
.end method

.method public final d1(I)I
    .locals 5

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    if-nez p1, :cond_0

    goto :goto_5

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->M0()V

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v0

    iget-object v2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->R:Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    :goto_0
    if-eqz v0, :cond_2

    iget v0, p0, Landroidx/recyclerview/widget/x1;->t:I

    goto :goto_1

    :cond_2
    iget v0, p0, Landroidx/recyclerview/widget/x1;->u:I

    :goto_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->E()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_3

    move v1, v4

    :cond_3
    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->H:Lr5/f;

    if-eqz v1, :cond_5

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-gez p1, :cond_4

    iget p0, p0, Lr5/f;->d:I

    add-int/2addr v0, p0

    sub-int/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    neg-int p0, p0

    goto :goto_4

    :cond_4
    iget p0, p0, Lr5/f;->d:I

    add-int v0, p0, p1

    if-lez v0, :cond_8

    goto :goto_2

    :cond_5
    if-lez p1, :cond_6

    iget p0, p0, Lr5/f;->d:I

    sub-int/2addr v0, p0

    sub-int/2addr v0, v2

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    goto :goto_4

    :cond_6
    iget p0, p0, Lr5/f;->d:I

    add-int v0, p0, p1

    if-ltz v0, :cond_7

    goto :goto_3

    :cond_7
    :goto_2
    neg-int p1, p0

    :cond_8
    :goto_3
    move p0, p1

    :goto_4
    return p0

    :cond_9
    :goto_5
    return v1
.end method

.method public final e1()Z
    .locals 1

    iget p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->v:I

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method public final f0(II)V
    .locals 0

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->l1(I)V

    return-void
.end method

.method public final f1(Landroidx/recyclerview/widget/f2;Lr5/h;)V
    .locals 11

    iget-boolean v0, p2, Lr5/h;->j:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p2, Lr5/h;->i:I

    const/4 v1, 0x1

    const/4 v2, -0x1

    iget-object v3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    const/4 v4, 0x0

    if-ne v0, v2, :cond_e

    iget v0, p2, Lr5/h;->f:I

    if-gez v0, :cond_1

    goto/16 :goto_c

    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_c

    :cond_2
    add-int/lit8 v5, v0, -0x1

    invoke-virtual {p0, v5}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v6

    if-nez v6, :cond_3

    goto/16 :goto_c

    :cond_3
    iget-object v3, v3, Lr5/e;->c:[I

    invoke-static {v6}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v6

    aget v3, v3, v6

    if-ne v3, v2, :cond_4

    goto/16 :goto_c

    :cond_4
    iget-object v2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr5/c;

    move v6, v5

    :goto_0
    if-ltz v6, :cond_a

    invoke-virtual {p0, v6}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v7

    if-nez v7, :cond_5

    goto :goto_3

    :cond_5
    iget v8, p2, Lr5/h;->f:I

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v9

    if-nez v9, :cond_6

    iget-boolean v9, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v9, :cond_6

    iget-object v9, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v7}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v9

    if-gt v9, v8, :cond_7

    goto :goto_1

    :cond_6
    iget-object v9, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v7}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v9

    iget-object v10, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v10}, Landroidx/recyclerview/widget/z0;->g()I

    move-result v10

    sub-int/2addr v10, v8

    if-lt v9, v10, :cond_7

    :goto_1
    move v8, v1

    goto :goto_2

    :cond_7
    move v8, v4

    :goto_2
    if-eqz v8, :cond_a

    iget v8, v2, Lr5/c;->k:I

    invoke-static {v7}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v7

    if-ne v8, v7, :cond_9

    if-gtz v3, :cond_8

    move v0, v6

    goto :goto_4

    :cond_8
    iget v0, p2, Lr5/h;->i:I

    add-int/2addr v3, v0

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr5/c;

    move-object v2, v0

    move v0, v6

    :cond_9
    :goto_3
    add-int/lit8 v6, v6, -0x1

    goto :goto_0

    :cond_a
    :goto_4
    if-lt v5, v0, :cond_1c

    invoke-virtual {p0, v5}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p0, v5}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_d

    iget-object v1, p0, Landroidx/recyclerview/widget/x1;->e:Landroidx/recyclerview/widget/j;

    invoke-virtual {v1, v5}, Landroidx/recyclerview/widget/j;->f(I)I

    move-result v2

    iget-object v3, v1, Landroidx/recyclerview/widget/j;->a:Landroidx/recyclerview/widget/c1;

    iget-object v4, v3, Landroidx/recyclerview/widget/c1;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_b

    goto :goto_5

    :cond_b
    iget-object v6, v1, Landroidx/recyclerview/widget/j;->b:Landroidx/recyclerview/widget/i;

    invoke-virtual {v6, v2}, Landroidx/recyclerview/widget/i;->f(I)Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/j;->k(Landroid/view/View;)V

    :cond_c
    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/c1;->c(I)V

    :cond_d
    :goto_5
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/f2;->j(Landroid/view/View;)V

    add-int/lit8 v5, v5, -0x1

    goto :goto_4

    :cond_e
    iget v0, p2, Lr5/h;->f:I

    if-gez v0, :cond_f

    goto/16 :goto_c

    :cond_f
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_c

    :cond_10
    invoke-virtual {p0, v4}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_11

    goto/16 :goto_c

    :cond_11
    iget-object v3, v3, Lr5/e;->c:[I

    invoke-static {v5}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v5

    aget v3, v3, v5

    if-ne v3, v2, :cond_12

    goto/16 :goto_c

    :cond_12
    iget-object v5, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr5/c;

    move v6, v4

    :goto_6
    if-ge v6, v0, :cond_18

    invoke-virtual {p0, v6}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v7

    if-nez v7, :cond_13

    goto :goto_9

    :cond_13
    iget v8, p2, Lr5/h;->f:I

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v9

    if-nez v9, :cond_14

    iget-boolean v9, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v9, :cond_14

    iget-object v9, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/z0;->g()I

    move-result v9

    iget-object v10, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v10, v7}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v10

    sub-int/2addr v9, v10

    if-gt v9, v8, :cond_15

    goto :goto_7

    :cond_14
    iget-object v9, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v7}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v9

    if-gt v9, v8, :cond_15

    :goto_7
    move v8, v1

    goto :goto_8

    :cond_15
    move v8, v4

    :goto_8
    if-eqz v8, :cond_18

    iget v8, v5, Lr5/c;->l:I

    invoke-static {v7}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v7

    if-ne v8, v7, :cond_17

    iget-object v2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    if-lt v3, v2, :cond_16

    move v2, v6

    goto :goto_a

    :cond_16
    iget v2, p2, Lr5/h;->i:I

    add-int/2addr v3, v2

    iget-object v2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr5/c;

    move-object v5, v2

    move v2, v6

    :cond_17
    :goto_9
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    :cond_18
    :goto_a
    if-ltz v2, :cond_1c

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Landroidx/recyclerview/widget/x1;->e:Landroidx/recyclerview/widget/j;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/j;->f(I)I

    move-result v1

    iget-object v3, v0, Landroidx/recyclerview/widget/j;->a:Landroidx/recyclerview/widget/c1;

    iget-object v4, v3, Landroidx/recyclerview/widget/c1;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_19

    goto :goto_b

    :cond_19
    iget-object v5, v0, Landroidx/recyclerview/widget/j;->b:Landroidx/recyclerview/widget/i;

    invoke-virtual {v5, v1}, Landroidx/recyclerview/widget/i;->f(I)Z

    move-result v5

    if-eqz v5, :cond_1a

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/j;->k(Landroid/view/View;)V

    :cond_1a
    invoke-virtual {v3, v1}, Landroidx/recyclerview/widget/c1;->c(I)V

    :cond_1b
    :goto_b
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/f2;->j(Landroid/view/View;)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_a

    :cond_1c
    :goto_c
    return-void
.end method

.method public final g0(II)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->l1(I)V

    return-void
.end method

.method public final g1(I)V
    .locals 2

    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->y:I

    if-eq v0, p1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    if-ne p1, v1, :cond_1

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->p0()V

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->H:Lr5/f;

    invoke-static {v0}, Lr5/f;->b(Lr5/f;)V

    const/4 v1, 0x0

    iput v1, v0, Lr5/f;->d:I

    :cond_1
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->y:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    :cond_2
    return-void
.end method

.method public final h()Z
    .locals 2

    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->w:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p0, Landroidx/recyclerview/widget/x1;->t:I

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->R:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    goto :goto_0

    :cond_1
    move p0, v1

    :goto_0
    if-le v0, p0, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public final h0(I)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->l1(I)V

    return-void
.end method

.method public final h1(I)V
    .locals 1

    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->v:I

    if-eq v0, p1, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->p0()V

    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->v:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    iput-object p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->J:Landroidx/recyclerview/widget/z0;

    iget-object p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    iget-object p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->H:Lr5/f;

    invoke-static {p1}, Lr5/f;->b(Lr5/f;)V

    const/4 v0, 0x0

    iput v0, p1, Lr5/f;->d:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    :cond_0
    return-void
.end method

.method public final i()Z
    .locals 3

    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->w:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result p0

    xor-int/2addr p0, v1

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v0

    if-nez v0, :cond_3

    iget v0, p0, Landroidx/recyclerview/widget/x1;->u:I

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->R:Landroid/view/View;

    const/4 v2, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    goto :goto_0

    :cond_1
    move p0, v2

    :goto_0
    if-le v0, p0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :cond_3
    :goto_1
    return v1
.end method

.method public final i0(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 0

    invoke-virtual {p0, p2}, Lcom/google/android/flexbox/FlexboxLayoutManager;->l1(I)V

    invoke-virtual {p0, p2}, Lcom/google/android/flexbox/FlexboxLayoutManager;->l1(I)V

    return-void
.end method

.method public final i1()V
    .locals 3

    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->w:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->p0()V

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->H:Lr5/f;

    invoke-static {v0}, Lr5/f;->b(Lr5/f;)V

    const/4 v2, 0x0

    iput v2, v0, Lr5/f;->d:I

    :goto_0
    iput v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->w:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->J:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    :cond_1
    return-void
.end method

.method public final j(Landroidx/recyclerview/widget/y1;)Z
    .locals 0

    instance-of p0, p1, Lr5/g;

    return p0
.end method

.method public final j0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iput-object v1, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->E:Landroidx/recyclerview/widget/f2;

    iput-object v2, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->F:Landroidx/recyclerview/widget/p2;

    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v3

    if-nez v3, :cond_0

    iget-boolean v4, v2, Landroidx/recyclerview/widget/p2;->g:Z

    if-eqz v4, :cond_0

    return-void

    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->E()I

    move-result v4

    iget v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->v:I

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x2

    if-eqz v5, :cond_a

    if-eq v5, v7, :cond_7

    if-eq v5, v8, :cond_4

    const/4 v9, 0x3

    if-eq v5, v9, :cond_1

    iput-boolean v6, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    iput-boolean v6, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->B:Z

    goto :goto_6

    :cond_1
    if-ne v4, v7, :cond_2

    move v4, v7

    goto :goto_0

    :cond_2
    move v4, v6

    :goto_0
    iput-boolean v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    iget v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->w:I

    if-ne v5, v8, :cond_3

    xor-int/2addr v4, v7

    iput-boolean v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    :cond_3
    iput-boolean v7, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->B:Z

    goto :goto_6

    :cond_4
    if-ne v4, v7, :cond_5

    move v4, v7

    goto :goto_1

    :cond_5
    move v4, v6

    :goto_1
    iput-boolean v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    iget v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->w:I

    if-ne v5, v8, :cond_6

    xor-int/2addr v4, v7

    iput-boolean v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    :cond_6
    iput-boolean v6, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->B:Z

    goto :goto_6

    :cond_7
    if-eq v4, v7, :cond_8

    move v4, v7

    goto :goto_2

    :cond_8
    move v4, v6

    :goto_2
    iput-boolean v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    iget v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->w:I

    if-ne v4, v8, :cond_9

    move v4, v7

    goto :goto_3

    :cond_9
    move v4, v6

    :goto_3
    iput-boolean v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->B:Z

    goto :goto_6

    :cond_a
    if-ne v4, v7, :cond_b

    move v4, v7

    goto :goto_4

    :cond_b
    move v4, v6

    :goto_4
    iput-boolean v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    iget v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->w:I

    if-ne v4, v8, :cond_c

    move v4, v7

    goto :goto_5

    :cond_c
    move v4, v6

    :goto_5
    iput-boolean v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->B:Z

    :goto_6
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->M0()V

    iget-object v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    if-nez v4, :cond_d

    new-instance v4, Lr5/h;

    invoke-direct {v4}, Lr5/h;-><init>()V

    iput-object v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    :cond_d
    iget-object v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    invoke-virtual {v4, v3}, Lr5/e;->g(I)V

    invoke-virtual {v4, v3}, Lr5/e;->h(I)V

    invoke-virtual {v4, v3}, Lr5/e;->f(I)V

    iget-object v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iput-boolean v6, v5, Lr5/h;->j:Z

    iget-object v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->K:Lr5/i;

    if-eqz v5, :cond_f

    iget v8, v5, Lr5/i;->e:I

    if-ltz v8, :cond_e

    if-ge v8, v3, :cond_e

    move v9, v7

    goto :goto_7

    :cond_e
    move v9, v6

    :goto_7
    if-eqz v9, :cond_f

    iput v8, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->L:I

    :cond_f
    iget-object v8, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->H:Lr5/f;

    iget-boolean v9, v8, Lr5/f;->f:Z

    const/high16 v10, -0x80000000

    const/4 v11, -0x1

    if-eqz v9, :cond_10

    iget v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->L:I

    if-ne v9, v11, :cond_10

    if-eqz v5, :cond_2c

    :cond_10
    invoke-static {v8}, Lr5/f;->b(Lr5/f;)V

    iget-object v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->K:Lr5/i;

    iget-boolean v9, v2, Landroidx/recyclerview/widget/p2;->g:Z

    if-nez v9, :cond_1f

    iget v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->L:I

    if-ne v9, v11, :cond_11

    goto/16 :goto_d

    :cond_11
    if-ltz v9, :cond_1e

    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v12

    if-lt v9, v12, :cond_12

    goto/16 :goto_c

    :cond_12
    iget v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->L:I

    iput v9, v8, Lr5/f;->a:I

    iget-object v12, v4, Lr5/e;->c:[I

    aget v9, v12, v9

    iput v9, v8, Lr5/f;->b:I

    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->K:Lr5/i;

    if-eqz v9, :cond_14

    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v12

    iget v9, v9, Lr5/i;->e:I

    if-ltz v9, :cond_13

    if-ge v9, v12, :cond_13

    move v9, v7

    goto :goto_8

    :cond_13
    move v9, v6

    :goto_8
    if-eqz v9, :cond_14

    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v9

    iget v5, v5, Lr5/i;->h:I

    add-int/2addr v9, v5

    iput v9, v8, Lr5/f;->c:I

    iput-boolean v7, v8, Lr5/f;->g:Z

    iput v11, v8, Lr5/f;->b:I

    goto/16 :goto_b

    :cond_14
    iget v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->M:I

    if-ne v5, v10, :cond_1c

    iget v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->L:I

    invoke-virtual {v0, v5}, Landroidx/recyclerview/widget/x1;->u(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_19

    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v5}, Landroidx/recyclerview/widget/z0;->e(Landroid/view/View;)I

    move-result v9

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v12}, Landroidx/recyclerview/widget/z0;->k()I

    move-result v12

    if-le v9, v12, :cond_15

    invoke-static {v8}, Lr5/f;->a(Lr5/f;)V

    goto/16 :goto_b

    :cond_15
    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v5}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v9

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v12}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v12

    sub-int/2addr v9, v12

    if-gez v9, :cond_16

    iget-object v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v5}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v5

    iput v5, v8, Lr5/f;->c:I

    iput-boolean v6, v8, Lr5/f;->e:Z

    goto/16 :goto_b

    :cond_16
    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v9

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v12, v5}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v12

    sub-int/2addr v9, v12

    if-gez v9, :cond_17

    iget-object v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v5}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v5

    iput v5, v8, Lr5/f;->c:I

    iput-boolean v7, v8, Lr5/f;->e:Z

    goto :goto_b

    :cond_17
    iget-boolean v9, v8, Lr5/f;->e:Z

    if-eqz v9, :cond_18

    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v5}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v5

    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/a1;->l()I

    move-result v9

    add-int/2addr v9, v5

    goto :goto_9

    :cond_18
    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v5}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v9

    :goto_9
    iput v9, v8, Lr5/f;->c:I

    goto :goto_b

    :cond_19
    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v5

    if-lez v5, :cond_1b

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_1b

    invoke-static {v5}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v5

    iget v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->L:I

    if-ge v9, v5, :cond_1a

    move v5, v7

    goto :goto_a

    :cond_1a
    move v5, v6

    :goto_a
    iput-boolean v5, v8, Lr5/f;->e:Z

    :cond_1b
    invoke-static {v8}, Lr5/f;->a(Lr5/f;)V

    goto :goto_b

    :cond_1c
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v5

    if-nez v5, :cond_1d

    iget-boolean v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v5, :cond_1d

    iget v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->M:I

    iget-object v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/z0;->q()I

    move-result v9

    sub-int/2addr v5, v9

    iput v5, v8, Lr5/f;->c:I

    goto :goto_b

    :cond_1d
    iget-object v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v5}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v5

    iget v9, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->M:I

    add-int/2addr v5, v9

    iput v5, v8, Lr5/f;->c:I

    :goto_b
    move v5, v7

    goto :goto_e

    :cond_1e
    :goto_c
    iput v11, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->L:I

    iput v10, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->M:I

    :cond_1f
    :goto_d
    move v5, v6

    :goto_e
    if-eqz v5, :cond_20

    goto/16 :goto_16

    :cond_20
    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v5

    if-nez v5, :cond_21

    goto/16 :goto_14

    :cond_21
    iget-boolean v5, v8, Lr5/f;->e:Z

    if-eqz v5, :cond_22

    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v5

    invoke-virtual {v0, v5}, Lcom/google/android/flexbox/FlexboxLayoutManager;->Q0(I)Landroid/view/View;

    move-result-object v5

    goto :goto_f

    :cond_22
    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v5

    invoke-virtual {v0, v5}, Lcom/google/android/flexbox/FlexboxLayoutManager;->O0(I)Landroid/view/View;

    move-result-object v5

    :goto_f
    if-eqz v5, :cond_2a

    iget-object v9, v8, Lr5/f;->h:Lcom/google/android/flexbox/FlexboxLayoutManager;

    iget v12, v9, Lcom/google/android/flexbox/FlexboxLayoutManager;->w:I

    if-nez v12, :cond_23

    iget-object v12, v9, Lcom/google/android/flexbox/FlexboxLayoutManager;->J:Landroidx/recyclerview/widget/z0;

    goto :goto_10

    :cond_23
    iget-object v12, v9, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    :goto_10
    invoke-virtual {v9}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v13

    if-nez v13, :cond_25

    iget-boolean v13, v9, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v13, :cond_25

    iget-boolean v13, v8, Lr5/f;->e:Z

    if-eqz v13, :cond_24

    invoke-virtual {v12, v5}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v13

    invoke-virtual {v12}, Landroidx/recyclerview/widget/a1;->l()I

    move-result v12

    add-int/2addr v12, v13

    iput v12, v8, Lr5/f;->c:I

    goto :goto_11

    :cond_24
    invoke-virtual {v12, v5}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v12

    iput v12, v8, Lr5/f;->c:I

    goto :goto_11

    :cond_25
    iget-boolean v13, v8, Lr5/f;->e:Z

    if-eqz v13, :cond_26

    invoke-virtual {v12, v5}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v13

    invoke-virtual {v12}, Landroidx/recyclerview/widget/a1;->l()I

    move-result v12

    add-int/2addr v12, v13

    iput v12, v8, Lr5/f;->c:I

    goto :goto_11

    :cond_26
    invoke-virtual {v12, v5}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v12

    iput v12, v8, Lr5/f;->c:I

    :goto_11
    invoke-static {v5}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v5

    iput v5, v8, Lr5/f;->a:I

    iput-boolean v6, v8, Lr5/f;->g:Z

    iget-object v12, v9, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    iget-object v12, v12, Lr5/e;->c:[I

    if-eq v5, v11, :cond_27

    goto :goto_12

    :cond_27
    move v5, v6

    :goto_12
    aget v5, v12, v5

    if-eq v5, v11, :cond_28

    goto :goto_13

    :cond_28
    move v5, v6

    :goto_13
    iput v5, v8, Lr5/f;->b:I

    iget-object v5, v9, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    iget v12, v8, Lr5/f;->b:I

    if-le v5, v12, :cond_29

    iget-object v5, v9, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr5/c;

    iget v5, v5, Lr5/c;->k:I

    iput v5, v8, Lr5/f;->a:I

    :cond_29
    move v5, v7

    goto :goto_15

    :cond_2a
    :goto_14
    move v5, v6

    :goto_15
    if-eqz v5, :cond_2b

    goto :goto_16

    :cond_2b
    invoke-static {v8}, Lr5/f;->a(Lr5/f;)V

    iput v6, v8, Lr5/f;->a:I

    iput v6, v8, Lr5/f;->b:I

    :goto_16
    iput-boolean v7, v8, Lr5/f;->f:Z

    :cond_2c
    invoke-virtual/range {p0 .. p1}, Landroidx/recyclerview/widget/x1;->t(Landroidx/recyclerview/widget/f2;)V

    iget-boolean v5, v8, Lr5/f;->e:Z

    if-eqz v5, :cond_2d

    invoke-virtual {v0, v8, v6, v7}, Lcom/google/android/flexbox/FlexboxLayoutManager;->n1(Lr5/f;ZZ)V

    goto :goto_17

    :cond_2d
    invoke-virtual {v0, v8, v6, v7}, Lcom/google/android/flexbox/FlexboxLayoutManager;->m1(Lr5/f;ZZ)V

    :goto_17
    iget v5, v0, Landroidx/recyclerview/widget/x1;->t:I

    iget v9, v0, Landroidx/recyclerview/widget/x1;->r:I

    invoke-static {v5, v9}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    iget v9, v0, Landroidx/recyclerview/widget/x1;->u:I

    iget v12, v0, Landroidx/recyclerview/widget/x1;->s:I

    invoke-static {v9, v12}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v9

    iget v12, v0, Landroidx/recyclerview/widget/x1;->t:I

    iget v13, v0, Landroidx/recyclerview/widget/x1;->u:I

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v14

    iget-object v15, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->Q:Landroid/content/Context;

    if-eqz v14, :cond_30

    iget v14, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->N:I

    if-eq v14, v10, :cond_2e

    if-eq v14, v12, :cond_2e

    move v10, v7

    goto :goto_18

    :cond_2e
    move v10, v6

    :goto_18
    iget-object v14, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget-boolean v7, v14, Lr5/h;->b:Z

    if-eqz v7, :cond_2f

    invoke-virtual {v15}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->heightPixels:I

    goto :goto_1a

    :cond_2f
    iget v7, v14, Lr5/h;->a:I

    goto :goto_1a

    :cond_30
    iget v7, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->O:I

    if-eq v7, v10, :cond_31

    if-eq v7, v13, :cond_31

    const/4 v10, 0x1

    goto :goto_19

    :cond_31
    move v10, v6

    :goto_19
    iget-object v7, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget-boolean v14, v7, Lr5/h;->b:Z

    if-eqz v14, :cond_32

    invoke-virtual {v15}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->widthPixels:I

    goto :goto_1a

    :cond_32
    iget v7, v7, Lr5/h;->a:I

    :goto_1a
    move/from16 v16, v7

    iput v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->N:I

    iput v13, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->O:I

    iget v7, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->S:I

    const/4 v12, 0x0

    iget-object v15, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->T:Lr5/d;

    if-ne v7, v11, :cond_36

    iget v13, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->L:I

    if-ne v13, v11, :cond_33

    if-eqz v10, :cond_36

    :cond_33
    iget-boolean v3, v8, Lr5/f;->e:Z

    if-eqz v3, :cond_34

    goto/16 :goto_1e

    :cond_34
    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    iput-object v12, v15, Lr5/d;->a:Ljava/util/List;

    iput v6, v15, Lr5/d;->b:I

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v3

    if-eqz v3, :cond_35

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    iget-object v13, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->T:Lr5/d;

    iget v3, v8, Lr5/f;->a:I

    iget-object v7, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    const/16 v17, 0x0

    move v14, v5

    move-object v10, v15

    move v15, v9

    move/from16 v18, v3

    move-object/from16 v19, v7

    invoke-virtual/range {v12 .. v19}, Lr5/e;->b(Lr5/d;IIIIILjava/util/List;)V

    goto :goto_1b

    :cond_35
    move-object v10, v15

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    iget-object v13, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->T:Lr5/d;

    iget v3, v8, Lr5/f;->a:I

    iget-object v7, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    const/16 v17, 0x0

    move v14, v9

    move v15, v5

    move/from16 v18, v3

    move-object/from16 v19, v7

    invoke-virtual/range {v12 .. v19}, Lr5/e;->b(Lr5/d;IIIIILjava/util/List;)V

    :goto_1b
    iget-object v3, v10, Lr5/d;->a:Ljava/util/List;

    iput-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-virtual {v4, v5, v9, v6}, Lr5/e;->e(III)V

    invoke-virtual {v4, v6}, Lr5/e;->q(I)V

    iget-object v3, v4, Lr5/e;->c:[I

    iget v4, v8, Lr5/f;->a:I

    aget v3, v3, v4

    iput v3, v8, Lr5/f;->b:I

    iget-object v4, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iput v3, v4, Lr5/h;->c:I

    goto/16 :goto_1e

    :cond_36
    move-object v10, v15

    if-eq v7, v11, :cond_37

    iget v11, v8, Lr5/f;->a:I

    invoke-static {v7, v11}, Ljava/lang/Math;->min(II)I

    move-result v7

    goto :goto_1c

    :cond_37
    iget v7, v8, Lr5/f;->a:I

    :goto_1c
    iput-object v12, v10, Lr5/d;->a:Ljava/util/List;

    iput v6, v10, Lr5/d;->b:I

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v11

    if-eqz v11, :cond_39

    iget-object v11, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-lez v11, :cond_38

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-virtual {v4, v7, v3}, Lr5/e;->d(ILjava/util/List;)V

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    iget-object v13, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->T:Lr5/d;

    iget v3, v8, Lr5/f;->a:I

    iget-object v11, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    move v14, v5

    move v15, v9

    move/from16 v17, v7

    move/from16 v18, v3

    move-object/from16 v19, v11

    invoke-virtual/range {v12 .. v19}, Lr5/e;->b(Lr5/d;IIIIILjava/util/List;)V

    goto :goto_1d

    :cond_38
    invoke-virtual {v4, v3}, Lr5/e;->f(I)V

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    iget-object v13, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->T:Lr5/d;

    const/16 v17, 0x0

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    const/16 v18, -0x1

    move v14, v5

    move v15, v9

    move-object/from16 v19, v3

    invoke-virtual/range {v12 .. v19}, Lr5/e;->b(Lr5/d;IIIIILjava/util/List;)V

    goto :goto_1d

    :cond_39
    iget-object v11, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-lez v11, :cond_3a

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-virtual {v4, v7, v3}, Lr5/e;->d(ILjava/util/List;)V

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    iget-object v13, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->T:Lr5/d;

    iget v3, v8, Lr5/f;->a:I

    iget-object v11, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    move v14, v9

    move v15, v5

    move/from16 v17, v7

    move/from16 v18, v3

    move-object/from16 v19, v11

    invoke-virtual/range {v12 .. v19}, Lr5/e;->b(Lr5/d;IIIIILjava/util/List;)V

    goto :goto_1d

    :cond_3a
    invoke-virtual {v4, v3}, Lr5/e;->f(I)V

    iget-object v12, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    iget-object v13, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->T:Lr5/d;

    const/16 v17, 0x0

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    const/16 v18, -0x1

    move v14, v9

    move v15, v5

    move-object/from16 v19, v3

    invoke-virtual/range {v12 .. v19}, Lr5/e;->b(Lr5/d;IIIIILjava/util/List;)V

    :goto_1d
    iget-object v3, v10, Lr5/d;->a:Ljava/util/List;

    iput-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-virtual {v4, v5, v9, v7}, Lr5/e;->e(III)V

    invoke-virtual {v4, v7}, Lr5/e;->q(I)V

    :goto_1e
    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    invoke-virtual {v0, v1, v2, v3}, Lcom/google/android/flexbox/FlexboxLayoutManager;->N0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Lr5/h;)I

    iget-boolean v3, v8, Lr5/f;->e:Z

    if-eqz v3, :cond_3b

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v3, v3, Lr5/h;->e:I

    const/4 v4, 0x1

    invoke-virtual {v0, v8, v4, v6}, Lcom/google/android/flexbox/FlexboxLayoutManager;->m1(Lr5/f;ZZ)V

    iget-object v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    invoke-virtual {v0, v1, v2, v5}, Lcom/google/android/flexbox/FlexboxLayoutManager;->N0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Lr5/h;)I

    iget-object v5, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v5, v5, Lr5/h;->e:I

    goto :goto_1f

    :cond_3b
    const/4 v4, 0x1

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v5, v3, Lr5/h;->e:I

    invoke-virtual {v0, v8, v4, v6}, Lcom/google/android/flexbox/FlexboxLayoutManager;->n1(Lr5/f;ZZ)V

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    invoke-virtual {v0, v1, v2, v3}, Lcom/google/android/flexbox/FlexboxLayoutManager;->N0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Lr5/h;)I

    iget-object v3, v0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v3, v3, Lr5/h;->e:I

    :goto_1f
    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v7

    if-lez v7, :cond_3d

    iget-boolean v7, v8, Lr5/f;->e:Z

    if-eqz v7, :cond_3c

    invoke-virtual {v0, v5, v1, v2, v4}, Lcom/google/android/flexbox/FlexboxLayoutManager;->U0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Z)I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {v0, v4, v1, v2, v6}, Lcom/google/android/flexbox/FlexboxLayoutManager;->V0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Z)I

    goto :goto_20

    :cond_3c
    invoke-virtual {v0, v3, v1, v2, v4}, Lcom/google/android/flexbox/FlexboxLayoutManager;->V0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Z)I

    move-result v3

    add-int/2addr v3, v5

    invoke-virtual {v0, v3, v1, v2, v6}, Lcom/google/android/flexbox/FlexboxLayoutManager;->U0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Z)I

    :cond_3d
    :goto_20
    return-void
.end method

.method public final j1()V
    .locals 1

    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->x:I

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->x:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    :cond_0
    return-void
.end method

.method public final k0(Landroidx/recyclerview/widget/p2;)V
    .locals 1

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->K:Lr5/i;

    const/4 p1, -0x1

    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->L:I

    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->M:I

    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->S:I

    iget-object p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->H:Lr5/f;

    invoke-static {p1}, Lr5/f;->b(Lr5/f;)V

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->P:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method public final l0(Landroid/os/Parcelable;)V
    .locals 1

    instance-of v0, p1, Lr5/i;

    if-eqz v0, :cond_0

    check-cast p1, Lr5/i;

    iput-object p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->K:Lr5/i;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    :cond_0
    return-void
.end method

.method public final l1(I)V
    .locals 2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v1, -0x1

    add-int/2addr v0, v1

    invoke-virtual {p0, v0, v1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->S0(II)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v1

    :goto_0
    if-lt p1, v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    iget-object v1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->D:Lr5/e;

    invoke-virtual {v1, v0}, Lr5/e;->g(I)V

    invoke-virtual {v1, v0}, Lr5/e;->h(I)V

    invoke-virtual {v1, v0}, Lr5/e;->f(I)V

    iget-object v0, v1, Lr5/e;->c:[I

    array-length v0, v0

    if-lt p1, v0, :cond_2

    return-void

    :cond_2
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->S:I

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-static {p1}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v0

    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->L:I

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v0

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result p1

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/z0;->q()I

    move-result v0

    add-int/2addr v0, p1

    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->M:I

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result p1

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v0

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->M:I

    :goto_1
    return-void
.end method

.method public final m0()Landroid/os/Parcelable;
    .locals 3

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->K:Lr5/i;

    if-eqz v0, :cond_0

    new-instance p0, Lr5/i;

    invoke-direct {p0, v0}, Lr5/i;-><init>(Lr5/i;)V

    return-object p0

    :cond_0
    new-instance v0, Lr5/i;

    invoke-direct {v0}, Lr5/i;-><init>()V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v2

    iput v2, v0, Lr5/i;->e:I

    iget-object v2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v1

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/z0;->j()I

    move-result p0

    sub-int/2addr v1, p0

    iput v1, v0, Lr5/i;->h:I

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    iput p0, v0, Lr5/i;->e:I

    :goto_0
    return-object v0
.end method

.method public final m1(Lr5/f;ZZ)V
    .locals 4

    const/high16 v0, -0x80000000

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p3, :cond_3

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result p3

    if-eqz p3, :cond_0

    iget p3, p0, Landroidx/recyclerview/widget/x1;->s:I

    goto :goto_0

    :cond_0
    iget p3, p0, Landroidx/recyclerview/widget/x1;->r:I

    :goto_0
    iget-object v3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    if-eqz p3, :cond_1

    if-ne p3, v0, :cond_2

    :cond_1
    move v2, v1

    :cond_2
    iput-boolean v2, v3, Lr5/h;->b:Z

    goto :goto_1

    :cond_3
    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iput-boolean v2, p3, Lr5/h;->b:Z

    :goto_1
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result p3

    if-nez p3, :cond_4

    iget-boolean p3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz p3, :cond_4

    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v2, p1, Lr5/f;->c:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->I()I

    move-result v3

    sub-int/2addr v2, v3

    iput v2, p3, Lr5/h;->a:I

    goto :goto_2

    :cond_4
    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget-object v2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v2

    iget v3, p1, Lr5/f;->c:I

    sub-int/2addr v2, v3

    iput v2, p3, Lr5/h;->a:I

    :goto_2
    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v2, p1, Lr5/f;->a:I

    iput v2, p3, Lr5/h;->d:I

    iput v1, p3, Lr5/h;->h:I

    iput v1, p3, Lr5/h;->i:I

    iget v2, p1, Lr5/f;->c:I

    iput v2, p3, Lr5/h;->e:I

    iput v0, p3, Lr5/h;->f:I

    iget v0, p1, Lr5/f;->b:I

    iput v0, p3, Lr5/h;->c:I

    if-eqz p2, :cond_5

    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-le p2, v1, :cond_5

    iget p2, p1, Lr5/f;->b:I

    if-ltz p2, :cond_5

    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    sub-int/2addr p3, v1

    if-ge p2, p3, :cond_5

    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    iget p1, p1, Lr5/f;->b:I

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr5/c;

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget p2, p0, Lr5/h;->c:I

    add-int/2addr p2, v1

    iput p2, p0, Lr5/h;->c:I

    iget p1, p1, Lr5/c;->d:I

    iget p2, p0, Lr5/h;->d:I

    add-int/2addr p2, p1

    iput p2, p0, Lr5/h;->d:I

    :cond_5
    return-void
.end method

.method public final n(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->J0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final n1(Lr5/f;ZZ)V
    .locals 4

    const/high16 v0, -0x80000000

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p3, :cond_3

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result p3

    if-eqz p3, :cond_0

    iget p3, p0, Landroidx/recyclerview/widget/x1;->s:I

    goto :goto_0

    :cond_0
    iget p3, p0, Landroidx/recyclerview/widget/x1;->r:I

    :goto_0
    iget-object v3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    if-eqz p3, :cond_1

    if-ne p3, v0, :cond_2

    :cond_1
    move v2, v1

    :cond_2
    iput-boolean v2, v3, Lr5/h;->b:Z

    goto :goto_1

    :cond_3
    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iput-boolean v2, p3, Lr5/h;->b:Z

    :goto_1
    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result p3

    if-nez p3, :cond_4

    iget-boolean p3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->A:Z

    if-eqz p3, :cond_4

    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget-object v2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->R:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    iget v3, p1, Lr5/f;->c:I

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v3

    sub-int/2addr v2, v3

    iput v2, p3, Lr5/h;->a:I

    goto :goto_2

    :cond_4
    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v2, p1, Lr5/f;->c:I

    iget-object v3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->I:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v3

    sub-int/2addr v2, v3

    iput v2, p3, Lr5/h;->a:I

    :goto_2
    iget-object p3, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget v2, p1, Lr5/f;->a:I

    iput v2, p3, Lr5/h;->d:I

    iput v1, p3, Lr5/h;->h:I

    const/4 v1, -0x1

    iput v1, p3, Lr5/h;->i:I

    iget v2, p1, Lr5/f;->c:I

    iput v2, p3, Lr5/h;->e:I

    iput v0, p3, Lr5/h;->f:I

    iget v0, p1, Lr5/f;->b:I

    iput v0, p3, Lr5/h;->c:I

    if-eqz p2, :cond_5

    if-lez v0, :cond_5

    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    iget p1, p1, Lr5/f;->b:I

    if-le p2, p1, :cond_5

    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr5/c;

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->G:Lr5/h;

    iget p2, p0, Lr5/h;->c:I

    add-int/2addr p2, v1

    iput p2, p0, Lr5/h;->c:I

    iget p1, p1, Lr5/c;->d:I

    iget p2, p0, Lr5/h;->d:I

    sub-int/2addr p2, p1

    iput p2, p0, Lr5/h;->d:I

    :cond_5
    return-void
.end method

.method public final o(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->K0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final o1(ILandroid/view/View;)V
    .locals 0

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->P:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public final p(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->L0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final q(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->J0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final r(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->K0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final s(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->L0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final v()Landroidx/recyclerview/widget/y1;
    .locals 0

    new-instance p0, Lr5/g;

    invoke-direct {p0}, Lr5/g;-><init>()V

    return-object p0
.end method

.method public final v0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 1

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->w:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->d1(I)I

    move-result p1

    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->H:Lr5/f;

    iget p3, p2, Lr5/f;->d:I

    add-int/2addr p3, p1

    iput p3, p2, Lr5/f;->d:I

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->J:Landroidx/recyclerview/widget/z0;

    neg-int p2, p1

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/z0;->o(I)V

    return p1

    :cond_1
    :goto_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/flexbox/FlexboxLayoutManager;->c1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p1

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->P:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    return p1
.end method

.method public final w(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/recyclerview/widget/y1;
    .locals 0

    new-instance p0, Lr5/g;

    invoke-direct {p0, p1, p2}, Lr5/g;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object p0
.end method

.method public final w0(I)V
    .locals 1

    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->L:I

    const/high16 p1, -0x80000000

    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->M:I

    iget-object p1, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->K:Lr5/i;

    if-eqz p1, :cond_0

    const/4 v0, -0x1

    iput v0, p1, Lr5/i;->e:I

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    return-void
.end method

.method public final x0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 1

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->w:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/google/android/flexbox/FlexboxLayoutManager;->e1()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;->d1(I)I

    move-result p1

    iget-object p2, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->H:Lr5/f;

    iget p3, p2, Lr5/f;->d:I

    add-int/2addr p3, p1

    iput p3, p2, Lr5/f;->d:I

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->J:Landroidx/recyclerview/widget/z0;

    neg-int p2, p1

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/z0;->o(I)V

    return p1

    :cond_1
    :goto_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/flexbox/FlexboxLayoutManager;->c1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p1

    iget-object p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->P:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    return p1
.end method
