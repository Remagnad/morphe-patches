.class public Landroidx/recyclerview/widget/LinearLayoutManager;
.super Landroidx/recyclerview/widget/x1;
.source "SourceFile"

# interfaces
.implements Landroidx/recyclerview/widget/o2;


# instance fields
.field public A:Z

.field public B:Z

.field public final C:Z

.field public D:I

.field public E:I

.field public final F:Landroid/view/animation/PathInterpolator;

.field public G:Landroidx/recyclerview/widget/s0;

.field public final H:Landroidx/recyclerview/widget/p0;

.field public final I:Landroidx/recyclerview/widget/q0;

.field public final J:I

.field public final K:[I

.field public v:I

.field public w:Landroidx/recyclerview/widget/r0;

.field public x:Landroidx/recyclerview/widget/z0;

.field public y:Z

.field public z:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1
    invoke-direct {p0, v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 5

    .line 2
    invoke-direct {p0}, Landroidx/recyclerview/widget/x1;-><init>()V

    const/4 v0, 0x1

    .line 3
    iput v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v1, 0x0

    .line 4
    iput-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->z:Z

    .line 5
    iput-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    .line 6
    iput-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->B:Z

    .line 7
    iput-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->C:Z

    const/4 v0, -0x1

    .line 8
    iput v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    const/high16 v0, -0x80000000

    .line 9
    iput v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->E:I

    .line 10
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e6147ae    # 0.22f

    const/high16 v2, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    iput-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->F:Landroid/view/animation/PathInterpolator;

    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    .line 12
    new-instance v1, Landroidx/recyclerview/widget/p0;

    invoke-direct {v1}, Landroidx/recyclerview/widget/p0;-><init>()V

    iput-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->H:Landroidx/recyclerview/widget/p0;

    .line 13
    new-instance v1, Landroidx/recyclerview/widget/q0;

    invoke-direct {v1}, Landroidx/recyclerview/widget/q0;-><init>()V

    iput-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->I:Landroidx/recyclerview/widget/q0;

    const/4 v1, 0x2

    .line 14
    iput v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->J:I

    new-array v1, v1, [I

    .line 15
    iput-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->K:[I

    .line 16
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->l1(I)V

    .line 17
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->f(Ljava/lang/String;)V

    .line 18
    iget-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->z:Z

    if-ne p2, p1, :cond_0

    goto :goto_0

    .line 19
    :cond_0
    iput-boolean p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->z:Z

    .line 20
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    :goto_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 5

    .line 21
    invoke-direct {p0}, Landroidx/recyclerview/widget/x1;-><init>()V

    const/4 v0, 0x1

    .line 22
    iput v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v1, 0x0

    .line 23
    iput-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->z:Z

    .line 24
    iput-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    .line 25
    iput-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->B:Z

    .line 26
    iput-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->C:Z

    const/4 v0, -0x1

    .line 27
    iput v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    const/high16 v0, -0x80000000

    .line 28
    iput v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->E:I

    .line 29
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e6147ae    # 0.22f

    const/high16 v2, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    iput-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->F:Landroid/view/animation/PathInterpolator;

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    .line 31
    new-instance v1, Landroidx/recyclerview/widget/p0;

    invoke-direct {v1}, Landroidx/recyclerview/widget/p0;-><init>()V

    iput-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->H:Landroidx/recyclerview/widget/p0;

    .line 32
    new-instance v1, Landroidx/recyclerview/widget/q0;

    invoke-direct {v1}, Landroidx/recyclerview/widget/q0;-><init>()V

    iput-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->I:Landroidx/recyclerview/widget/q0;

    const/4 v1, 0x2

    .line 33
    iput v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->J:I

    new-array v1, v1, [I

    .line 34
    iput-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->K:[I

    .line 35
    invoke-static {p1, p2, p3, p4}, Landroidx/recyclerview/widget/x1;->L(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroidx/recyclerview/widget/w1;

    move-result-object p1

    .line 36
    iget p2, p1, Landroidx/recyclerview/widget/w1;->a:I

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->l1(I)V

    .line 37
    iget-boolean p2, p1, Landroidx/recyclerview/widget/w1;->c:Z

    .line 38
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->f(Ljava/lang/String;)V

    .line 39
    iget-boolean p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->z:Z

    if-ne p2, p3, :cond_0

    goto :goto_0

    .line 40
    :cond_0
    iput-boolean p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->z:Z

    .line 41
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    .line 42
    :goto_0
    iget-boolean p1, p1, Landroidx/recyclerview/widget/w1;->d:Z

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->m1(Z)V

    return-void
.end method


# virtual methods
.method public final E0()Z
    .locals 6

    iget v0, p0, Landroidx/recyclerview/widget/x1;->s:I

    const/4 v1, 0x0

    const/high16 v2, 0x40000000    # 2.0f

    if-eq v0, v2, :cond_2

    iget v0, p0, Landroidx/recyclerview/widget/x1;->r:I

    if-eq v0, v2, :cond_2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    if-ge v2, v0, :cond_1

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iget v5, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-gez v5, :cond_0

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-gez v4, :cond_0

    move p0, v3

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move p0, v1

    :goto_1
    if-eqz p0, :cond_2

    move v1, v3

    :cond_2
    return v1
.end method

.method public G0(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/p2;I)V
    .locals 1

    new-instance p2, Landroidx/recyclerview/widget/u0;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroidx/recyclerview/widget/u0;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->showGoToTop()V

    iput p3, p2, Landroidx/recyclerview/widget/u0;->a:I

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/x1;->H0(Landroidx/recyclerview/widget/u0;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "SS pos to : "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SeslLinearLayoutManager"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public I0()Z
    .locals 1

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->y:Z

    iget-boolean p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->B:Z

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public J0(Landroidx/recyclerview/widget/p2;[I)V
    .locals 3

    iget p1, p1, Landroidx/recyclerview/widget/p2;->a:I

    const/4 v0, 0x1

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq p1, v1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    move p1, v2

    :goto_0
    if-eqz p1, :cond_1

    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/z0;->k()I

    move-result p1

    goto :goto_1

    :cond_1
    move p1, v2

    :goto_1
    iget-object p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget p0, p0, Landroidx/recyclerview/widget/r0;->f:I

    if-ne p0, v1, :cond_2

    move p0, v2

    goto :goto_2

    :cond_2
    move p0, p1

    move p1, v2

    :goto_2
    aput p1, p2, v2

    aput p0, p2, v0

    return-void
.end method

.method public K0(Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/d0;)V
    .locals 0

    iget p0, p2, Landroidx/recyclerview/widget/r0;->d:I

    if-ltz p0, :cond_0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p1

    if-ge p0, p1, :cond_0

    const/4 p1, 0x0

    iget p2, p2, Landroidx/recyclerview/widget/r0;->g:I

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p3, p0, p1}, Landroidx/recyclerview/widget/d0;->a(II)V

    :cond_0
    return-void
.end method

.method public final L0(Landroidx/recyclerview/widget/p2;)I
    .locals 6

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->P0()V

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->C:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->S0(Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->R0(Z)Landroid/view/View;

    move-result-object v3

    iget-boolean v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->C:Z

    move-object v0, p1

    move-object v4, p0

    invoke-static/range {v0 .. v5}, Lk9/a;->n(Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/a1;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/x1;Z)I

    move-result p0

    return p0
.end method

.method public final M0(Landroidx/recyclerview/widget/p2;)I
    .locals 7

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->P0()V

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->C:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->S0(Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->R0(Z)Landroid/view/View;

    move-result-object v3

    iget-boolean v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->C:Z

    iget-boolean v6, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    move-object v0, p1

    move-object v4, p0

    invoke-static/range {v0 .. v6}, Lk9/a;->o(Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/a1;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/x1;ZZ)I

    move-result p0

    return p0
.end method

.method public final N0(Landroidx/recyclerview/widget/p2;)I
    .locals 6

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->P0()V

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->C:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->S0(Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->R0(Z)Landroid/view/View;

    move-result-object v3

    iget-boolean v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->C:Z

    move-object v0, p1

    move-object v4, p0

    invoke-static/range {v0 .. v5}, Lk9/a;->p(Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/a1;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/x1;Z)I

    move-result p0

    return p0
.end method

.method public final O0(I)I
    .locals 4

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_b

    const/4 v2, 0x2

    if-eq p1, v2, :cond_8

    const/16 v2, 0x11

    const/high16 v3, -0x80000000

    if-eq p1, v2, :cond_6

    const/16 v2, 0x21

    if-eq p1, v2, :cond_4

    const/16 v0, 0x42

    if-eq p1, v0, :cond_2

    const/16 v0, 0x82

    if-eq p1, v0, :cond_0

    return v3

    :cond_0
    iget p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-ne p0, v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    return v1

    :cond_2
    iget p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    move v1, v3

    :goto_1
    return v1

    :cond_4
    iget p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-ne p0, v1, :cond_5

    goto :goto_2

    :cond_5
    move v0, v3

    :goto_2
    return v0

    :cond_6
    iget p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-nez p0, :cond_7

    goto :goto_3

    :cond_7
    move v0, v3

    :goto_3
    return v0

    :cond_8
    iget p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-ne p1, v1, :cond_9

    return v1

    :cond_9
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->d1()Z

    move-result p0

    if-eqz p0, :cond_a

    return v0

    :cond_a
    return v1

    :cond_b
    iget p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-ne p1, v1, :cond_c

    return v0

    :cond_c
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->d1()Z

    move-result p0

    if-eqz p0, :cond_d

    return v1

    :cond_d
    return v0
.end method

.method public final P0()V
    .locals 1

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    if-nez v0, :cond_0

    new-instance v0, Landroidx/recyclerview/widget/r0;

    invoke-direct {v0}, Landroidx/recyclerview/widget/r0;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    :cond_0
    return-void
.end method

.method public final Q()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final Q0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/p2;Z)I
    .locals 7

    iget v0, p2, Landroidx/recyclerview/widget/r0;->c:I

    iget v1, p2, Landroidx/recyclerview/widget/r0;->g:I

    const/high16 v2, -0x80000000

    if-eq v1, v2, :cond_1

    if-gez v0, :cond_0

    add-int/2addr v1, v0

    iput v1, p2, Landroidx/recyclerview/widget/r0;->g:I

    :cond_0
    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->g1(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;)V

    :cond_1
    iget v1, p2, Landroidx/recyclerview/widget/r0;->c:I

    iget v3, p2, Landroidx/recyclerview/widget/r0;->h:I

    add-int/2addr v1, v3

    :cond_2
    iget-boolean v3, p2, Landroidx/recyclerview/widget/r0;->l:Z

    if-nez v3, :cond_3

    if-lez v1, :cond_a

    :cond_3
    iget v3, p2, Landroidx/recyclerview/widget/r0;->d:I

    const/4 v4, 0x0

    if-ltz v3, :cond_4

    invoke-virtual {p3}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v5

    if-ge v3, v5, :cond_4

    const/4 v3, 0x1

    goto :goto_0

    :cond_4
    move v3, v4

    :goto_0
    if-eqz v3, :cond_a

    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->I:Landroidx/recyclerview/widget/q0;

    iput v4, v3, Landroidx/recyclerview/widget/q0;->a:I

    iput-boolean v4, v3, Landroidx/recyclerview/widget/q0;->b:Z

    iput-boolean v4, v3, Landroidx/recyclerview/widget/q0;->c:Z

    iput-boolean v4, v3, Landroidx/recyclerview/widget/q0;->d:Z

    invoke-virtual {p0, p1, p3, p2, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;->e1(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/q0;)V

    iget-boolean v4, v3, Landroidx/recyclerview/widget/q0;->b:Z

    if-eqz v4, :cond_5

    goto :goto_1

    :cond_5
    iget v4, p2, Landroidx/recyclerview/widget/r0;->b:I

    iget v5, v3, Landroidx/recyclerview/widget/q0;->a:I

    iget v6, p2, Landroidx/recyclerview/widget/r0;->f:I

    mul-int/2addr v6, v5

    add-int/2addr v6, v4

    iput v6, p2, Landroidx/recyclerview/widget/r0;->b:I

    iget-boolean v4, v3, Landroidx/recyclerview/widget/q0;->c:Z

    if-eqz v4, :cond_6

    iget-object v4, p2, Landroidx/recyclerview/widget/r0;->k:Ljava/util/List;

    if-nez v4, :cond_6

    iget-boolean v4, p3, Landroidx/recyclerview/widget/p2;->g:Z

    if-nez v4, :cond_7

    :cond_6
    iget v4, p2, Landroidx/recyclerview/widget/r0;->c:I

    sub-int/2addr v4, v5

    iput v4, p2, Landroidx/recyclerview/widget/r0;->c:I

    sub-int/2addr v1, v5

    :cond_7
    iget v4, p2, Landroidx/recyclerview/widget/r0;->g:I

    if-eq v4, v2, :cond_9

    add-int/2addr v4, v5

    iput v4, p2, Landroidx/recyclerview/widget/r0;->g:I

    iget v5, p2, Landroidx/recyclerview/widget/r0;->c:I

    if-gez v5, :cond_8

    add-int/2addr v4, v5

    iput v4, p2, Landroidx/recyclerview/widget/r0;->g:I

    :cond_8
    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->g1(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;)V

    :cond_9
    if-eqz p4, :cond_2

    iget-boolean v3, v3, Landroidx/recyclerview/widget/q0;->d:Z

    if-eqz v3, :cond_2

    :cond_a
    :goto_1
    iget p0, p2, Landroidx/recyclerview/widget/r0;->c:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public final R0(Z)Landroid/view/View;
    .locals 3

    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v2

    invoke-virtual {p0, v0, v2, p1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->X0(IIZZ)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v2, -0x1

    add-int/2addr v0, v2

    invoke-virtual {p0, v0, v2, p1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->X0(IIZZ)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final S0(Z)Landroid/view/View;
    .locals 3

    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v2, -0x1

    add-int/2addr v0, v2

    invoke-virtual {p0, v0, v2, p1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->X0(IIZZ)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v2

    invoke-virtual {p0, v0, v2, p1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->X0(IIZZ)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final T0()I
    .locals 3

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0, v2, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->X0(IIZZ)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    :cond_0
    invoke-static {p0}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result p0

    :goto_0
    return p0
.end method

.method public final U0()I
    .locals 4

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v1, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;->X0(IIZZ)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v2

    :goto_0
    return v2
.end method

.method public final V0()I
    .locals 4

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->X0(IIZZ)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v2

    :goto_0
    return v2
.end method

.method public final W0(II)Landroid/view/View;
    .locals 3

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->P0()V

    if-le p2, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    if-ge p2, p1, :cond_1

    const/4 v0, -0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_2
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v0

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v1

    if-ge v0, v1, :cond_3

    const/16 v0, 0x4104

    const/16 v1, 0x4004

    goto :goto_1

    :cond_3
    const/16 v0, 0x1041

    const/16 v1, 0x1001

    :goto_1
    iget v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-nez v2, :cond_4

    iget-object p0, p0, Landroidx/recyclerview/widget/x1;->i:Landroid/support/v4/media/n;

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/support/v4/media/n;->c(IIII)Landroid/view/View;

    move-result-object p0

    goto :goto_2

    :cond_4
    iget-object p0, p0, Landroidx/recyclerview/widget/x1;->j:Landroid/support/v4/media/n;

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/support/v4/media/n;->c(IIII)Landroid/view/View;

    move-result-object p0

    :goto_2
    return-object p0
.end method

.method public final X(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    return-void
.end method

.method public final X0(IIZZ)Landroid/view/View;
    .locals 1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->P0()V

    const/16 v0, 0x140

    if-eqz p3, :cond_0

    const/16 p3, 0x6003

    goto :goto_0

    :cond_0
    move p3, v0

    :goto_0
    if-eqz p4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iget p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-nez p4, :cond_2

    iget-object p0, p0, Landroidx/recyclerview/widget/x1;->i:Landroid/support/v4/media/n;

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/support/v4/media/n;->c(IIII)Landroid/view/View;

    move-result-object p0

    goto :goto_2

    :cond_2
    iget-object p0, p0, Landroidx/recyclerview/widget/x1;->j:Landroid/support/v4/media/n;

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/support/v4/media/n;->c(IIII)Landroid/view/View;

    move-result-object p0

    :goto_2
    return-object p0
.end method

.method public Y(Landroid/view/View;ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)Landroid/view/View;
    .locals 3

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->i1()V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->O0(I)I

    move-result p1

    const/high16 p2, -0x80000000

    if-ne p1, p2, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->P0()V

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/z0;->k()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3eaaaaab

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v1, v2, p4}, Landroidx/recyclerview/widget/LinearLayoutManager;->n1(IIZLandroidx/recyclerview/widget/p2;)V

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput p2, v1, Landroidx/recyclerview/widget/r0;->g:I

    iput-boolean v2, v1, Landroidx/recyclerview/widget/r0;->a:Z

    const/4 p2, 0x1

    invoke-virtual {p0, p3, v1, p4, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->Q0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/p2;Z)I

    const/4 p2, -0x1

    if-ne p1, p2, :cond_3

    iget-boolean p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eqz p3, :cond_2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result p3

    add-int/2addr p3, p2

    invoke-virtual {p0, p3, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->W0(II)Landroid/view/View;

    move-result-object p3

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result p3

    invoke-virtual {p0, v2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->W0(II)Landroid/view/View;

    move-result-object p3

    goto :goto_0

    :cond_3
    iget-boolean p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eqz p3, :cond_4

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result p3

    invoke-virtual {p0, v2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->W0(II)Landroid/view/View;

    move-result-object p3

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result p3

    add-int/2addr p3, p2

    invoke-virtual {p0, p3, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->W0(II)Landroid/view/View;

    move-result-object p3

    :goto_0
    if-ne p1, p2, :cond_5

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->c1()Landroid/view/View;

    move-result-object p0

    goto :goto_1

    :cond_5
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->b1()Landroid/view/View;

    move-result-object p0

    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->hasFocusable()Z

    move-result p1

    if-eqz p1, :cond_7

    if-nez p3, :cond_6

    return-object v0

    :cond_6
    return-object p0

    :cond_7
    return-object p3
.end method

.method public Y0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;ZZ)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->P0()V

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p4, :cond_0

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v1

    sub-int/2addr v1, v3

    const/4 v4, -0x1

    move v5, v4

    goto :goto_0

    :cond_0
    move v4, v1

    move v1, v2

    move v5, v3

    :goto_0
    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v6

    iget-object v7, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v7}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v7

    iget-object v8, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v8}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v8

    const/4 v9, 0x0

    move-object v10, v9

    move-object v11, v10

    :goto_1
    if-eq v1, v4, :cond_a

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v12

    invoke-static {v12}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v13

    iget-object v14, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v14, v12}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v14

    iget-object v15, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v15, v12}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v15

    if-ltz v13, :cond_9

    if-ge v13, v6, :cond_9

    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    check-cast v13, Landroidx/recyclerview/widget/y1;

    invoke-virtual {v13}, Landroidx/recyclerview/widget/y1;->c()Z

    move-result v13

    if-eqz v13, :cond_1

    if-nez v11, :cond_9

    move-object v11, v12

    goto :goto_7

    :cond_1
    if-gt v15, v7, :cond_2

    if-ge v14, v7, :cond_2

    move v13, v3

    goto :goto_2

    :cond_2
    move v13, v2

    :goto_2
    if-lt v14, v8, :cond_3

    if-le v15, v8, :cond_3

    move v14, v3

    goto :goto_3

    :cond_3
    move v14, v2

    :goto_3
    if-nez v13, :cond_5

    if-eqz v14, :cond_4

    goto :goto_4

    :cond_4
    return-object v12

    :cond_5
    :goto_4
    if-eqz p3, :cond_7

    if-eqz v14, :cond_6

    goto :goto_5

    :cond_6
    if-nez v9, :cond_9

    goto :goto_6

    :cond_7
    if-eqz v13, :cond_8

    :goto_5
    move-object v10, v12

    goto :goto_7

    :cond_8
    if-nez v9, :cond_9

    :goto_6
    move-object v9, v12

    :cond_9
    :goto_7
    add-int/2addr v1, v5

    goto :goto_1

    :cond_a
    if-eqz v9, :cond_b

    goto :goto_8

    :cond_b
    if-eqz v10, :cond_c

    move-object v9, v10

    goto :goto_8

    :cond_c
    move-object v9, v11

    :goto_8
    return-object v9
.end method

.method public final Z(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/x1;->Z(Landroid/view/accessibility/AccessibilityEvent;)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->T0()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->V0()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityRecord;->setToIndex(I)V

    :cond_0
    return-void
.end method

.method public final Z0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Z)I
    .locals 1

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v0

    sub-int/2addr v0, p1

    if-lez v0, :cond_1

    neg-int v0, v0

    invoke-virtual {p0, v0, p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->j1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p2

    neg-int p2, p2

    add-int/2addr p1, p2

    if-eqz p4, :cond_0

    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p3}, Landroidx/recyclerview/widget/z0;->h()I

    move-result p3

    sub-int/2addr p3, p1

    if-lez p3, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p0, p3}, Landroidx/recyclerview/widget/z0;->o(I)V

    add-int/2addr p3, p2

    return p3

    :cond_0
    return p2

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public final a(I)Landroid/graphics/PointF;
    .locals 3

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v1

    const/4 v2, 0x1

    if-ge p1, v1, :cond_1

    move v0, v2

    :cond_1
    iget-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eq v0, p1, :cond_2

    const/4 v2, -0x1

    :cond_2
    iget p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 p1, 0x0

    if-nez p0, :cond_3

    new-instance p0, Landroid/graphics/PointF;

    int-to-float v0, v2

    invoke-direct {p0, v0, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p0

    :cond_3
    new-instance p0, Landroid/graphics/PointF;

    int-to-float v0, v2

    invoke-direct {p0, p1, v0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p0
.end method

.method public final a1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Z)I
    .locals 1

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v0

    sub-int v0, p1, v0

    if-lez v0, :cond_1

    invoke-virtual {p0, v0, p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->j1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p2

    neg-int p2, p2

    add-int/2addr p1, p2

    if-eqz p4, :cond_0

    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p3}, Landroidx/recyclerview/widget/z0;->j()I

    move-result p3

    sub-int/2addr p1, p3

    if-lez p1, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    neg-int p3, p1

    invoke-virtual {p0, p3}, Landroidx/recyclerview/widget/z0;->o(I)V

    sub-int/2addr p2, p1

    :cond_0
    return p2

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public final b1()Landroid/view/View;
    .locals 1

    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final c1()Landroid/view/View;
    .locals 1

    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final d1()Z
    .locals 1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->E()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public e1(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/q0;)V
    .locals 11

    invoke-virtual {p3, p1}, Landroidx/recyclerview/widget/r0;->b(Landroidx/recyclerview/widget/f2;)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x1

    if-nez p1, :cond_0

    iput-boolean p2, p4, Landroidx/recyclerview/widget/q0;->b:Z

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/y1;

    iget-object v1, p3, Landroidx/recyclerview/widget/r0;->k:Ljava/util/List;

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-nez v1, :cond_3

    iget-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    iget v4, p3, Landroidx/recyclerview/widget/r0;->f:I

    if-ne v4, v2, :cond_1

    move v4, p2

    goto :goto_0

    :cond_1
    move v4, v3

    :goto_0
    if-ne v1, v4, :cond_2

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/x1;->d(Landroid/view/View;)V

    goto :goto_2

    :cond_2
    invoke-virtual {p0, p1, v3, v3}, Landroidx/recyclerview/widget/x1;->e(Landroid/view/View;IZ)V

    goto :goto_2

    :cond_3
    iget-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    iget v4, p3, Landroidx/recyclerview/widget/r0;->f:I

    if-ne v4, v2, :cond_4

    move v4, p2

    goto :goto_1

    :cond_4
    move v4, v3

    :goto_1
    if-ne v1, v4, :cond_5

    invoke-virtual {p0, p1, v2, p2}, Landroidx/recyclerview/widget/x1;->e(Landroid/view/View;IZ)V

    goto :goto_2

    :cond_5
    invoke-virtual {p0, p1, v3, p2}, Landroidx/recyclerview/widget/x1;->e(Landroid/view/View;IZ)V

    :goto_2
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/y1;

    iget-object v4, p0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4, p1}, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorInsetsForChild(Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v4

    iget v5, v4, Landroid/graphics/Rect;->left:I

    iget v6, v4, Landroid/graphics/Rect;->right:I

    add-int/2addr v5, v6

    add-int/2addr v5, v3

    iget v6, v4, Landroid/graphics/Rect;->top:I

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v6, v4

    add-int/2addr v6, v3

    iget v3, p0, Landroidx/recyclerview/widget/x1;->t:I

    iget v4, p0, Landroidx/recyclerview/widget/x1;->r:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->H()I

    move-result v7

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->I()I

    move-result v8

    add-int/2addr v8, v7

    iget v7, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v8, v7

    iget v7, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v8, v7

    add-int/2addr v8, v5

    iget v5, v1, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->h()Z

    move-result v7

    invoke-static {v3, v4, v8, v5, v7}, Landroidx/recyclerview/widget/x1;->B(IIIIZ)I

    move-result v3

    iget v4, p0, Landroidx/recyclerview/widget/x1;->u:I

    iget v5, p0, Landroidx/recyclerview/widget/x1;->s:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->J()I

    move-result v7

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->G()I

    move-result v8

    add-int/2addr v8, v7

    iget v7, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr v8, v7

    iget v7, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr v8, v7

    add-int/2addr v8, v6

    iget v6, v1, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->i()Z

    move-result v7

    invoke-static {v4, v5, v8, v6, v7}, Landroidx/recyclerview/widget/x1;->B(IIIIZ)I

    move-result v4

    invoke-virtual {p0, p1, v3, v4, v1}, Landroidx/recyclerview/widget/x1;->D0(Landroid/view/View;IILandroidx/recyclerview/widget/y1;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p1, v3, v4}, Landroid/view/View;->measure(II)V

    :cond_6
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v1, p1}, Landroidx/recyclerview/widget/z0;->e(Landroid/view/View;)I

    move-result v1

    iput v1, p4, Landroidx/recyclerview/widget/q0;->a:I

    iget v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-ne v1, p2, :cond_9

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->d1()Z

    move-result v1

    if-eqz v1, :cond_7

    iget v1, p0, Landroidx/recyclerview/widget/x1;->t:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->I()I

    move-result v3

    sub-int/2addr v1, v3

    iget-object p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/z0;->p(Landroid/view/View;)I

    move-result p0

    sub-int p0, v1, p0

    goto :goto_3

    :cond_7
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->H()I

    move-result v1

    iget-object p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/z0;->p(Landroid/view/View;)I

    move-result p0

    add-int/2addr p0, v1

    move v9, v1

    move v1, p0

    move p0, v9

    :goto_3
    iget v3, p3, Landroidx/recyclerview/widget/r0;->f:I

    if-ne v3, v2, :cond_8

    iget p3, p3, Landroidx/recyclerview/widget/r0;->b:I

    iget v2, p4, Landroidx/recyclerview/widget/q0;->a:I

    sub-int v2, p3, v2

    goto :goto_4

    :cond_8
    iget v2, p3, Landroidx/recyclerview/widget/r0;->b:I

    iget p3, p4, Landroidx/recyclerview/widget/q0;->a:I

    add-int/2addr p3, v2

    goto :goto_4

    :cond_9
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->J()I

    move-result v1

    iget-object p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/z0;->p(Landroid/view/View;)I

    move-result p0

    add-int/2addr p0, v1

    iget v3, p3, Landroidx/recyclerview/widget/r0;->f:I

    if-ne v3, v2, :cond_a

    iget p3, p3, Landroidx/recyclerview/widget/r0;->b:I

    iget v2, p4, Landroidx/recyclerview/widget/q0;->a:I

    sub-int v2, p3, v2

    move v9, p3

    move p3, p0

    move p0, v2

    move v2, v1

    move v1, v9

    goto :goto_4

    :cond_a
    iget p3, p3, Landroidx/recyclerview/widget/r0;->b:I

    iget v2, p4, Landroidx/recyclerview/widget/q0;->a:I

    add-int/2addr v2, p3

    move v9, p3

    move p3, p0

    move p0, v9

    move v10, v2

    move v2, v1

    move v1, v10

    :goto_4
    invoke-static {p1, p0, v2, v1, p3}, Landroidx/recyclerview/widget/x1;->S(Landroid/view/View;IIII)V

    invoke-virtual {v0}, Landroidx/recyclerview/widget/y1;->c()Z

    move-result p0

    if-nez p0, :cond_b

    invoke-virtual {v0}, Landroidx/recyclerview/widget/y1;->b()Z

    move-result p0

    if-eqz p0, :cond_c

    :cond_b
    iput-boolean p2, p4, Landroidx/recyclerview/widget/q0;->c:Z

    :cond_c
    invoke-virtual {p1}, Landroid/view/View;->hasFocusable()Z

    move-result p0

    iput-boolean p0, p4, Landroidx/recyclerview/widget/q0;->d:Z

    return-void
.end method

.method public final f(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/x1;->f(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public f1(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/p0;I)V
    .locals 0

    return-void
.end method

.method public final g1(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;)V
    .locals 5

    iget-boolean v0, p2, Landroidx/recyclerview/widget/r0;->a:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p2, Landroidx/recyclerview/widget/r0;->l:Z

    if-eqz v0, :cond_0

    goto/16 :goto_8

    :cond_0
    iget v0, p2, Landroidx/recyclerview/widget/r0;->g:I

    iget v1, p2, Landroidx/recyclerview/widget/r0;->i:I

    iget p2, p2, Landroidx/recyclerview/widget/r0;->f:I

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-ne p2, v2, :cond_7

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result p2

    if-gez v0, :cond_1

    goto/16 :goto_8

    :cond_1
    iget-object v4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/z0;->g()I

    move-result v4

    sub-int/2addr v4, v0

    add-int/2addr v4, v1

    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eqz v0, :cond_4

    move v0, v3

    :goto_0
    if-ge v0, p2, :cond_e

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v2

    if-lt v2, v4, :cond_3

    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/z0;->n(Landroid/view/View;)I

    move-result v1

    if-ge v1, v4, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    invoke-virtual {p0, p1, v3, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->h1(Landroidx/recyclerview/widget/f2;II)V

    goto/16 :goto_8

    :cond_4
    add-int/2addr p2, v2

    move v0, p2

    :goto_2
    if-ltz v0, :cond_e

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v2

    if-lt v2, v4, :cond_6

    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/z0;->n(Landroid/view/View;)I

    move-result v1

    if-ge v1, v4, :cond_5

    goto :goto_3

    :cond_5
    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    :cond_6
    :goto_3
    invoke-virtual {p0, p1, p2, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->h1(Landroidx/recyclerview/widget/f2;II)V

    goto :goto_8

    :cond_7
    if-gez v0, :cond_8

    goto :goto_8

    :cond_8
    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result p2

    iget-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eqz v1, :cond_b

    add-int/2addr p2, v2

    move v1, p2

    :goto_4
    if-ltz v1, :cond_e

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v3

    if-gt v3, v0, :cond_a

    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/z0;->m(Landroid/view/View;)I

    move-result v2

    if-le v2, v0, :cond_9

    goto :goto_5

    :cond_9
    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    :cond_a
    :goto_5
    invoke-virtual {p0, p1, p2, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->h1(Landroidx/recyclerview/widget/f2;II)V

    goto :goto_8

    :cond_b
    move v1, v3

    :goto_6
    if-ge v1, p2, :cond_e

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v2

    iget-object v4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v4, v2}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v4

    if-gt v4, v0, :cond_d

    iget-object v4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v4, v2}, Landroidx/recyclerview/widget/z0;->m(Landroid/view/View;)I

    move-result v2

    if-le v2, v0, :cond_c

    goto :goto_7

    :cond_c
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_d
    :goto_7
    invoke-virtual {p0, p1, v3, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->h1(Landroidx/recyclerview/widget/f2;II)V

    :cond_e
    :goto_8
    return-void
.end method

.method public final h()Z
    .locals 0

    iget p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final h1(Landroidx/recyclerview/widget/f2;II)V
    .locals 6

    if-ne p2, p3, :cond_0

    return-void

    :cond_0
    if-le p3, p2, :cond_4

    :goto_0
    add-int/lit8 p3, p3, -0x1

    if-lt p3, p2, :cond_8

    invoke-virtual {p0, p3}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, p3}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Landroidx/recyclerview/widget/x1;->e:Landroidx/recyclerview/widget/j;

    invoke-virtual {v1, p3}, Landroidx/recyclerview/widget/j;->f(I)I

    move-result v2

    iget-object v3, v1, Landroidx/recyclerview/widget/j;->a:Landroidx/recyclerview/widget/c1;

    iget-object v4, v3, Landroidx/recyclerview/widget/c1;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    iget-object v5, v1, Landroidx/recyclerview/widget/j;->b:Landroidx/recyclerview/widget/i;

    invoke-virtual {v5, v2}, Landroidx/recyclerview/widget/i;->f(I)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/j;->k(Landroid/view/View;)V

    :cond_2
    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/c1;->c(I)V

    :cond_3
    :goto_1
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/f2;->j(Landroid/view/View;)V

    goto :goto_0

    :cond_4
    :goto_2
    if-le p2, p3, :cond_8

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_7

    iget-object v1, p0, Landroidx/recyclerview/widget/x1;->e:Landroidx/recyclerview/widget/j;

    invoke-virtual {v1, p2}, Landroidx/recyclerview/widget/j;->f(I)I

    move-result v2

    iget-object v3, v1, Landroidx/recyclerview/widget/j;->a:Landroidx/recyclerview/widget/c1;

    iget-object v4, v3, Landroidx/recyclerview/widget/c1;->a:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_5

    goto :goto_3

    :cond_5
    iget-object v5, v1, Landroidx/recyclerview/widget/j;->b:Landroidx/recyclerview/widget/i;

    invoke-virtual {v5, v2}, Landroidx/recyclerview/widget/i;->f(I)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/j;->k(Landroid/view/View;)V

    :cond_6
    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/c1;->c(I)V

    :cond_7
    :goto_3
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/f2;->j(Landroid/view/View;)V

    add-int/lit8 p2, p2, -0x1

    goto :goto_2

    :cond_8
    return-void
.end method

.method public final i()Z
    .locals 1

    iget p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final i1()V
    .locals 2

    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->d1()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->z:Z

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    goto :goto_1

    :cond_1
    :goto_0
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->z:Z

    iput-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    :goto_1
    return-void
.end method

.method public j0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    const/4 v4, -0x1

    if-nez v3, :cond_0

    iget v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    if-eq v3, v4, :cond_1

    :cond_0
    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual/range {p0 .. p1}, Landroidx/recyclerview/widget/x1;->q0(Landroidx/recyclerview/widget/f2;)V

    return-void

    :cond_1
    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v3, :cond_3

    iget v3, v3, Landroidx/recyclerview/widget/s0;->e:I

    if-ltz v3, :cond_2

    move v7, v5

    goto :goto_0

    :cond_2
    move v7, v6

    :goto_0
    if-eqz v7, :cond_3

    iput v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    :cond_3
    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->P0()V

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput-boolean v6, v3, Landroidx/recyclerview/widget/r0;->a:Z

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->i1()V

    iget-object v3, v0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v3, :cond_5

    :cond_4
    :goto_1
    const/4 v3, 0x0

    goto :goto_2

    :cond_5
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getFocusedChild()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_4

    iget-object v8, v0, Landroidx/recyclerview/widget/x1;->e:Landroidx/recyclerview/widget/j;

    invoke-virtual {v8, v3}, Landroidx/recyclerview/widget/j;->j(Landroid/view/View;)Z

    move-result v8

    if-eqz v8, :cond_6

    goto :goto_1

    :cond_6
    :goto_2
    iget-object v8, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->H:Landroidx/recyclerview/widget/p0;

    iget-boolean v9, v8, Landroidx/recyclerview/widget/p0;->e:Z

    const/high16 v10, -0x80000000

    if-eqz v9, :cond_9

    iget v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    if-ne v9, v4, :cond_9

    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    if-eqz v9, :cond_7

    goto :goto_3

    :cond_7
    if-eqz v3, :cond_2b

    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v3}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v9

    iget-object v11, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v11}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v11

    if-ge v9, v11, :cond_8

    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v3}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v9

    iget-object v11, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v11}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v11

    if-gt v9, v11, :cond_2b

    :cond_8
    invoke-static {v3}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v9

    invoke-virtual {v8, v9, v3}, Landroidx/recyclerview/widget/p0;->c(ILandroid/view/View;)V

    goto/16 :goto_16

    :cond_9
    :goto_3
    invoke-virtual {v8}, Landroidx/recyclerview/widget/p0;->d()V

    iget-boolean v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    iget-boolean v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->B:Z

    xor-int/2addr v3, v9

    iput-boolean v3, v8, Landroidx/recyclerview/widget/p0;->d:Z

    iget-boolean v3, v2, Landroidx/recyclerview/widget/p2;->g:Z

    if-nez v3, :cond_1a

    iget v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    if-ne v3, v4, :cond_a

    goto/16 :goto_a

    :cond_a
    if-ltz v3, :cond_19

    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v9

    if-lt v3, v9, :cond_b

    goto/16 :goto_9

    :cond_b
    iget v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    iput v3, v8, Landroidx/recyclerview/widget/p0;->b:I

    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    if-eqz v9, :cond_e

    iget v11, v9, Landroidx/recyclerview/widget/s0;->e:I

    if-ltz v11, :cond_c

    move v11, v5

    goto :goto_4

    :cond_c
    move v11, v6

    :goto_4
    if-eqz v11, :cond_e

    iget-boolean v3, v9, Landroidx/recyclerview/widget/s0;->i:Z

    iput-boolean v3, v8, Landroidx/recyclerview/widget/p0;->d:Z

    if-eqz v3, :cond_d

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v3

    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    iget v9, v9, Landroidx/recyclerview/widget/s0;->h:I

    sub-int/2addr v3, v9

    iput v3, v8, Landroidx/recyclerview/widget/p0;->c:I

    goto/16 :goto_8

    :cond_d
    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v3

    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    iget v9, v9, Landroidx/recyclerview/widget/s0;->h:I

    add-int/2addr v3, v9

    iput v3, v8, Landroidx/recyclerview/widget/p0;->c:I

    goto/16 :goto_8

    :cond_e
    iget v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->E:I

    if-ne v9, v10, :cond_17

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;->u(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_13

    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v3}, Landroidx/recyclerview/widget/z0;->e(Landroid/view/View;)I

    move-result v9

    iget-object v11, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v11}, Landroidx/recyclerview/widget/z0;->k()I

    move-result v11

    if-le v9, v11, :cond_f

    invoke-virtual {v8}, Landroidx/recyclerview/widget/p0;->a()V

    goto/16 :goto_8

    :cond_f
    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v3}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v9

    iget-object v11, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v11}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v11

    sub-int/2addr v9, v11

    if-gez v9, :cond_10

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v3

    iput v3, v8, Landroidx/recyclerview/widget/p0;->c:I

    iput-boolean v6, v8, Landroidx/recyclerview/widget/p0;->d:Z

    goto/16 :goto_8

    :cond_10
    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v9

    iget-object v11, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v11, v3}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v11

    sub-int/2addr v9, v11

    if-gez v9, :cond_11

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v3

    iput v3, v8, Landroidx/recyclerview/widget/p0;->c:I

    iput-boolean v5, v8, Landroidx/recyclerview/widget/p0;->d:Z

    goto :goto_8

    :cond_11
    iget-boolean v9, v8, Landroidx/recyclerview/widget/p0;->d:Z

    if-eqz v9, :cond_12

    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v3}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v3

    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/a1;->l()I

    move-result v9

    add-int/2addr v9, v3

    goto :goto_5

    :cond_12
    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v3}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v9

    :goto_5
    iput v9, v8, Landroidx/recyclerview/widget/p0;->c:I

    goto :goto_8

    :cond_13
    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v3

    if-lez v3, :cond_16

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v3

    iget v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    if-ge v9, v3, :cond_14

    move v3, v5

    goto :goto_6

    :cond_14
    move v3, v6

    :goto_6
    iget-boolean v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-ne v3, v9, :cond_15

    move v3, v5

    goto :goto_7

    :cond_15
    move v3, v6

    :goto_7
    iput-boolean v3, v8, Landroidx/recyclerview/widget/p0;->d:Z

    :cond_16
    invoke-virtual {v8}, Landroidx/recyclerview/widget/p0;->a()V

    goto :goto_8

    :cond_17
    iget-boolean v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    iput-boolean v3, v8, Landroidx/recyclerview/widget/p0;->d:Z

    if-eqz v3, :cond_18

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v3

    iget v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->E:I

    sub-int/2addr v3, v9

    iput v3, v8, Landroidx/recyclerview/widget/p0;->c:I

    goto :goto_8

    :cond_18
    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v3

    iget v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->E:I

    add-int/2addr v3, v9

    iput v3, v8, Landroidx/recyclerview/widget/p0;->c:I

    :goto_8
    move v3, v5

    goto :goto_b

    :cond_19
    :goto_9
    iput v4, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    iput v10, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->E:I

    :cond_1a
    :goto_a
    move v3, v6

    :goto_b
    if-eqz v3, :cond_1b

    goto/16 :goto_15

    :cond_1b
    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v3

    if-nez v3, :cond_1c

    goto/16 :goto_12

    :cond_1c
    iget-object v3, v0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v3, :cond_1e

    :cond_1d
    :goto_c
    const/4 v3, 0x0

    goto :goto_d

    :cond_1e
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getFocusedChild()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1d

    iget-object v9, v0, Landroidx/recyclerview/widget/x1;->e:Landroidx/recyclerview/widget/j;

    invoke-virtual {v9, v3}, Landroidx/recyclerview/widget/j;->j(Landroid/view/View;)Z

    move-result v9

    if-eqz v9, :cond_1f

    goto :goto_c

    :cond_1f
    :goto_d
    if-eqz v3, :cond_21

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroidx/recyclerview/widget/y1;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/y1;->c()Z

    move-result v11

    if-nez v11, :cond_20

    invoke-virtual {v9}, Landroidx/recyclerview/widget/y1;->a()I

    move-result v11

    if-ltz v11, :cond_20

    invoke-virtual {v9}, Landroidx/recyclerview/widget/y1;->a()I

    move-result v9

    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v11

    if-ge v9, v11, :cond_20

    move v9, v5

    goto :goto_e

    :cond_20
    move v9, v6

    :goto_e
    if-eqz v9, :cond_21

    invoke-static {v3}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v9

    invoke-virtual {v8, v9, v3}, Landroidx/recyclerview/widget/p0;->c(ILandroid/view/View;)V

    goto :goto_11

    :cond_21
    iget-boolean v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->y:Z

    iget-boolean v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->B:Z

    if-eq v3, v9, :cond_22

    goto :goto_12

    :cond_22
    iget-boolean v3, v8, Landroidx/recyclerview/widget/p0;->d:Z

    invoke-virtual {v0, v1, v2, v3, v9}, Landroidx/recyclerview/widget/LinearLayoutManager;->Y0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;ZZ)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_28

    invoke-static {v3}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v9

    invoke-virtual {v8, v9, v3}, Landroidx/recyclerview/widget/p0;->b(ILandroid/view/View;)V

    iget-boolean v9, v2, Landroidx/recyclerview/widget/p2;->g:Z

    if-nez v9, :cond_27

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->I0()Z

    move-result v9

    if-eqz v9, :cond_27

    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9, v3}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v9

    iget-object v11, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v11, v3}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v3

    iget-object v11, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v11}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v11

    iget-object v12, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v12}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v12

    if-gt v3, v11, :cond_23

    if-ge v9, v11, :cond_23

    move v13, v5

    goto :goto_f

    :cond_23
    move v13, v6

    :goto_f
    if-lt v9, v12, :cond_24

    if-le v3, v12, :cond_24

    move v3, v5

    goto :goto_10

    :cond_24
    move v3, v6

    :goto_10
    if-nez v13, :cond_25

    if-eqz v3, :cond_27

    :cond_25
    iget-boolean v3, v8, Landroidx/recyclerview/widget/p0;->d:Z

    if-eqz v3, :cond_26

    move v11, v12

    :cond_26
    iput v11, v8, Landroidx/recyclerview/widget/p0;->c:I

    :cond_27
    :goto_11
    move v3, v5

    goto :goto_13

    :cond_28
    :goto_12
    move v3, v6

    :goto_13
    if-eqz v3, :cond_29

    goto :goto_15

    :cond_29
    invoke-virtual {v8}, Landroidx/recyclerview/widget/p0;->a()V

    iget-boolean v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->B:Z

    if-eqz v3, :cond_2a

    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v3

    add-int/2addr v3, v4

    goto :goto_14

    :cond_2a
    move v3, v6

    :goto_14
    iput v3, v8, Landroidx/recyclerview/widget/p0;->b:I

    :goto_15
    iput-boolean v5, v8, Landroidx/recyclerview/widget/p0;->e:Z

    :cond_2b
    :goto_16
    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget v9, v3, Landroidx/recyclerview/widget/r0;->j:I

    if-ltz v9, :cond_2c

    move v9, v5

    goto :goto_17

    :cond_2c
    move v9, v4

    :goto_17
    iput v9, v3, Landroidx/recyclerview/widget/r0;->f:I

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->K:[I

    aput v6, v3, v6

    aput v6, v3, v5

    invoke-virtual {v0, v2, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;->J0(Landroidx/recyclerview/widget/p2;[I)V

    aget v9, v3, v6

    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    iget-object v11, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v11}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v11

    add-int/2addr v11, v9

    aget v3, v3, v5

    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v9}, Landroidx/recyclerview/widget/z0;->q()I

    move-result v9

    add-int/2addr v9, v3

    iget-boolean v3, v2, Landroidx/recyclerview/widget/p2;->g:Z

    if-eqz v3, :cond_2f

    iget v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    if-eq v3, v4, :cond_2f

    iget v12, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->E:I

    if-eq v12, v10, :cond_2f

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;->u(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_2f

    iget-boolean v10, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eqz v10, :cond_2d

    iget-object v10, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v10}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v10

    iget-object v12, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v12, v3}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v3

    sub-int/2addr v10, v3

    iget v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->E:I

    goto :goto_18

    :cond_2d
    iget-object v10, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v10, v3}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v3

    iget-object v10, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v10}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v10

    sub-int/2addr v3, v10

    iget v10, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->E:I

    :goto_18
    sub-int/2addr v10, v3

    if-lez v10, :cond_2e

    add-int/2addr v11, v10

    goto :goto_19

    :cond_2e
    sub-int/2addr v9, v10

    :cond_2f
    :goto_19
    iget-boolean v3, v8, Landroidx/recyclerview/widget/p0;->d:Z

    if-eqz v3, :cond_30

    iget-boolean v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eqz v3, :cond_31

    goto :goto_1a

    :cond_30
    iget-boolean v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eqz v3, :cond_32

    :cond_31
    move v3, v4

    goto :goto_1b

    :cond_32
    :goto_1a
    move v3, v5

    :goto_1b
    invoke-virtual {v0, v1, v2, v8, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;->f1(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/p0;I)V

    invoke-virtual/range {p0 .. p1}, Landroidx/recyclerview/widget/x1;->t(Landroidx/recyclerview/widget/f2;)V

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget-object v10, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v10}, Landroidx/recyclerview/widget/z0;->i()I

    move-result v10

    if-nez v10, :cond_33

    iget-object v10, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v10}, Landroidx/recyclerview/widget/z0;->g()I

    move-result v10

    if-nez v10, :cond_33

    move v10, v5

    goto :goto_1c

    :cond_33
    move v10, v6

    :goto_1c
    iput-boolean v10, v3, Landroidx/recyclerview/widget/r0;->l:Z

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput v6, v3, Landroidx/recyclerview/widget/r0;->i:I

    iget-boolean v3, v8, Landroidx/recyclerview/widget/p0;->d:Z

    if-eqz v3, :cond_35

    iget v3, v8, Landroidx/recyclerview/widget/p0;->b:I

    iget v10, v8, Landroidx/recyclerview/widget/p0;->c:I

    invoke-virtual {v0, v3, v10}, Landroidx/recyclerview/widget/LinearLayoutManager;->p1(II)V

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput v11, v3, Landroidx/recyclerview/widget/r0;->h:I

    invoke-virtual {v0, v1, v3, v2, v6}, Landroidx/recyclerview/widget/LinearLayoutManager;->Q0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/p2;Z)I

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget v10, v3, Landroidx/recyclerview/widget/r0;->b:I

    iget v11, v3, Landroidx/recyclerview/widget/r0;->d:I

    iget v3, v3, Landroidx/recyclerview/widget/r0;->c:I

    if-lez v3, :cond_34

    add-int/2addr v9, v3

    :cond_34
    iget v3, v8, Landroidx/recyclerview/widget/p0;->b:I

    iget v12, v8, Landroidx/recyclerview/widget/p0;->c:I

    invoke-virtual {v0, v3, v12}, Landroidx/recyclerview/widget/LinearLayoutManager;->o1(II)V

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput v9, v3, Landroidx/recyclerview/widget/r0;->h:I

    iget v9, v3, Landroidx/recyclerview/widget/r0;->d:I

    iget v12, v3, Landroidx/recyclerview/widget/r0;->e:I

    add-int/2addr v9, v12

    iput v9, v3, Landroidx/recyclerview/widget/r0;->d:I

    invoke-virtual {v0, v1, v3, v2, v6}, Landroidx/recyclerview/widget/LinearLayoutManager;->Q0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/p2;Z)I

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget v9, v3, Landroidx/recyclerview/widget/r0;->b:I

    iget v3, v3, Landroidx/recyclerview/widget/r0;->c:I

    if-lez v3, :cond_38

    invoke-virtual {v0, v11, v10}, Landroidx/recyclerview/widget/LinearLayoutManager;->p1(II)V

    iget-object v10, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput v3, v10, Landroidx/recyclerview/widget/r0;->h:I

    invoke-virtual {v0, v1, v10, v2, v6}, Landroidx/recyclerview/widget/LinearLayoutManager;->Q0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/p2;Z)I

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget v10, v3, Landroidx/recyclerview/widget/r0;->b:I

    goto :goto_1d

    :cond_35
    iget v3, v8, Landroidx/recyclerview/widget/p0;->b:I

    iget v10, v8, Landroidx/recyclerview/widget/p0;->c:I

    invoke-virtual {v0, v3, v10}, Landroidx/recyclerview/widget/LinearLayoutManager;->o1(II)V

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput v9, v3, Landroidx/recyclerview/widget/r0;->h:I

    invoke-virtual {v0, v1, v3, v2, v6}, Landroidx/recyclerview/widget/LinearLayoutManager;->Q0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/p2;Z)I

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget v9, v3, Landroidx/recyclerview/widget/r0;->b:I

    iget v10, v3, Landroidx/recyclerview/widget/r0;->d:I

    iget v3, v3, Landroidx/recyclerview/widget/r0;->c:I

    if-lez v3, :cond_36

    add-int/2addr v11, v3

    :cond_36
    iget v3, v8, Landroidx/recyclerview/widget/p0;->b:I

    iget v12, v8, Landroidx/recyclerview/widget/p0;->c:I

    invoke-virtual {v0, v3, v12}, Landroidx/recyclerview/widget/LinearLayoutManager;->p1(II)V

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput v11, v3, Landroidx/recyclerview/widget/r0;->h:I

    iget v11, v3, Landroidx/recyclerview/widget/r0;->d:I

    iget v12, v3, Landroidx/recyclerview/widget/r0;->e:I

    add-int/2addr v11, v12

    iput v11, v3, Landroidx/recyclerview/widget/r0;->d:I

    invoke-virtual {v0, v1, v3, v2, v6}, Landroidx/recyclerview/widget/LinearLayoutManager;->Q0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/p2;Z)I

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget v11, v3, Landroidx/recyclerview/widget/r0;->b:I

    iget v3, v3, Landroidx/recyclerview/widget/r0;->c:I

    if-lez v3, :cond_37

    invoke-virtual {v0, v10, v9}, Landroidx/recyclerview/widget/LinearLayoutManager;->o1(II)V

    iget-object v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput v3, v9, Landroidx/recyclerview/widget/r0;->h:I

    invoke-virtual {v0, v1, v9, v2, v6}, Landroidx/recyclerview/widget/LinearLayoutManager;->Q0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/p2;Z)I

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget v3, v3, Landroidx/recyclerview/widget/r0;->b:I

    move v9, v3

    :cond_37
    move v10, v11

    :cond_38
    :goto_1d
    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v3

    if-lez v3, :cond_3a

    iget-boolean v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    iget-boolean v11, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->B:Z

    xor-int/2addr v3, v11

    if-eqz v3, :cond_39

    invoke-virtual {v0, v9, v1, v2, v5}, Landroidx/recyclerview/widget/LinearLayoutManager;->Z0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Z)I

    move-result v3

    add-int/2addr v10, v3

    add-int/2addr v9, v3

    invoke-virtual {v0, v10, v1, v2, v6}, Landroidx/recyclerview/widget/LinearLayoutManager;->a1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Z)I

    move-result v3

    goto :goto_1e

    :cond_39
    invoke-virtual {v0, v10, v1, v2, v5}, Landroidx/recyclerview/widget/LinearLayoutManager;->a1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Z)I

    move-result v3

    add-int/2addr v10, v3

    add-int/2addr v9, v3

    invoke-virtual {v0, v9, v1, v2, v6}, Landroidx/recyclerview/widget/LinearLayoutManager;->Z0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Z)I

    move-result v3

    :goto_1e
    add-int/2addr v10, v3

    add-int/2addr v9, v3

    :cond_3a
    iget-boolean v3, v2, Landroidx/recyclerview/widget/p2;->k:Z

    if-eqz v3, :cond_43

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v3

    if-eqz v3, :cond_43

    iget-boolean v3, v2, Landroidx/recyclerview/widget/p2;->g:Z

    if-nez v3, :cond_43

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->I0()Z

    move-result v3

    if-nez v3, :cond_3b

    goto/16 :goto_25

    :cond_3b
    iget-object v3, v1, Landroidx/recyclerview/widget/f2;->d:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v11

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v12

    invoke-static {v12}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v12

    move v13, v6

    move v14, v13

    move v15, v14

    :goto_1f
    if-ge v13, v11, :cond_40

    invoke-interface {v3, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v5, v16

    check-cast v5, Landroidx/recyclerview/widget/t2;

    invoke-virtual {v5}, Landroidx/recyclerview/widget/t2;->isRemoved()Z

    move-result v16

    if-eqz v16, :cond_3c

    goto :goto_22

    :cond_3c
    invoke-virtual {v5}, Landroidx/recyclerview/widget/t2;->getLayoutPosition()I

    move-result v7

    if-ge v7, v12, :cond_3d

    const/4 v7, 0x1

    goto :goto_20

    :cond_3d
    move v7, v6

    :goto_20
    iget-boolean v6, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eq v7, v6, :cond_3e

    move v6, v4

    goto :goto_21

    :cond_3e
    const/4 v6, 0x1

    :goto_21
    if-ne v6, v4, :cond_3f

    iget-object v6, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    iget-object v5, v5, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v6, v5}, Landroidx/recyclerview/widget/z0;->e(Landroid/view/View;)I

    move-result v5

    add-int/2addr v14, v5

    goto :goto_22

    :cond_3f
    iget-object v6, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    iget-object v5, v5, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v6, v5}, Landroidx/recyclerview/widget/z0;->e(Landroid/view/View;)I

    move-result v5

    add-int/2addr v15, v5

    :goto_22
    add-int/lit8 v13, v13, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    goto :goto_1f

    :cond_40
    iget-object v4, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput-object v3, v4, Landroidx/recyclerview/widget/r0;->k:Ljava/util/List;

    if-lez v14, :cond_41

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->c1()Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v3

    invoke-virtual {v0, v3, v10}, Landroidx/recyclerview/widget/LinearLayoutManager;->p1(II)V

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput v14, v3, Landroidx/recyclerview/widget/r0;->h:I

    const/4 v4, 0x0

    iput v4, v3, Landroidx/recyclerview/widget/r0;->c:I

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/r0;->a(Landroid/view/View;)V

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    invoke-virtual {v0, v1, v3, v2, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;->Q0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/p2;Z)I

    goto :goto_23

    :cond_41
    const/4 v4, 0x0

    :goto_23
    if-lez v15, :cond_42

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->b1()Landroid/view/View;

    move-result-object v3

    invoke-static {v3}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v3

    invoke-virtual {v0, v3, v9}, Landroidx/recyclerview/widget/LinearLayoutManager;->o1(II)V

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput v15, v3, Landroidx/recyclerview/widget/r0;->h:I

    iput v4, v3, Landroidx/recyclerview/widget/r0;->c:I

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/r0;->a(Landroid/view/View;)V

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    invoke-virtual {v0, v1, v3, v2, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;->Q0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/p2;Z)I

    goto :goto_24

    :cond_42
    const/4 v5, 0x0

    :goto_24
    iget-object v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput-object v5, v1, Landroidx/recyclerview/widget/r0;->k:Ljava/util/List;

    :cond_43
    :goto_25
    iget-boolean v1, v2, Landroidx/recyclerview/widget/p2;->g:Z

    if-nez v1, :cond_44

    iget-object v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/z0;->k()I

    move-result v2

    iput v2, v1, Landroidx/recyclerview/widget/a1;->b:I

    goto :goto_26

    :cond_44
    invoke-virtual {v8}, Landroidx/recyclerview/widget/p0;->d()V

    :goto_26
    iget-boolean v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->B:Z

    iput-boolean v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->y:Z

    return-void
.end method

.method public final j1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 5

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->P0()V

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    const/4 v2, 0x1

    iput-boolean v2, v0, Landroidx/recyclerview/widget/r0;->a:Z

    if-lez p1, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_0
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v3

    invoke-virtual {p0, v0, v3, v2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->n1(IIZLandroidx/recyclerview/widget/p2;)V

    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget v4, v2, Landroidx/recyclerview/widget/r0;->g:I

    invoke-virtual {p0, p2, v2, p3, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->Q0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/p2;Z)I

    move-result p2

    add-int/2addr p2, v4

    if-gez p2, :cond_2

    return v1

    :cond_2
    if-le v3, p2, :cond_3

    mul-int p1, v0, p2

    :cond_3
    iget-object p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    neg-int v0, p1

    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/z0;->o(I)V

    iget-object p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput p1, p2, Landroidx/recyclerview/widget/r0;->j:I

    iget p2, p3, Landroidx/recyclerview/widget/p2;->d:I

    const/4 p3, 0x2

    if-eq p2, p3, :cond_4

    iget-object p0, p0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->showGoToTop()V

    :cond_4
    return p1

    :cond_5
    :goto_1
    return v1
.end method

.method public k0(Landroidx/recyclerview/widget/p2;)V
    .locals 0

    const/4 p1, 0x0

    iput-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    const/4 p1, -0x1

    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    const/high16 p1, -0x80000000

    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->E:I

    iget-object p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->H:Landroidx/recyclerview/widget/p0;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/p0;->d()V

    return-void
.end method

.method public final k1(II)V
    .locals 0

    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    iput p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->E:I

    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    if-eqz p1, :cond_0

    const/4 p2, -0x1

    iput p2, p1, Landroidx/recyclerview/widget/s0;->e:I

    :cond_0
    iget-object p1, p0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->showGoToTop()V

    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    return-void
.end method

.method public final l(IILandroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/d0;)V
    .locals 1

    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move p1, p2

    :goto_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result p2

    if-eqz p2, :cond_3

    if-nez p1, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->P0()V

    const/4 p2, 0x1

    if-lez p1, :cond_2

    move v0, p2

    goto :goto_1

    :cond_2
    const/4 v0, -0x1

    :goto_1
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-virtual {p0, v0, p1, p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->n1(IIZLandroidx/recyclerview/widget/p2;)V

    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    invoke-virtual {p0, p3, p1, p4}, Landroidx/recyclerview/widget/LinearLayoutManager;->K0(Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/d0;)V

    :cond_3
    :goto_2
    return-void
.end method

.method public final l0(Landroid/os/Parcelable;)V
    .locals 2

    instance-of v0, p1, Landroidx/recyclerview/widget/s0;

    if-eqz v0, :cond_1

    check-cast p1, Landroidx/recyclerview/widget/s0;

    iput-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iput v1, p1, Landroidx/recyclerview/widget/s0;->e:I

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    :cond_1
    return-void
.end method

.method public final l1(I)V
    .locals 2

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "invalid orientation:"

    invoke-static {v0, p1}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->f(Ljava/lang/String;)V

    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-ne p1, v0, :cond_2

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    if-nez v0, :cond_3

    :cond_2
    invoke-static {p0, p1}, Landroidx/recyclerview/widget/a1;->b(Landroidx/recyclerview/widget/x1;I)Landroidx/recyclerview/widget/z0;

    move-result-object v0

    iput-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->H:Landroidx/recyclerview/widget/p0;

    iput-object v0, v1, Landroidx/recyclerview/widget/p0;->a:Landroidx/recyclerview/widget/z0;

    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    :cond_3
    return-void
.end method

.method public final m(ILandroidx/recyclerview/widget/d0;)V
    .locals 6

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    iget v4, v0, Landroidx/recyclerview/widget/s0;->e:I

    if-ltz v4, :cond_0

    move v5, v1

    goto :goto_0

    :cond_0
    move v5, v3

    :goto_0
    if-eqz v5, :cond_1

    iget-boolean v0, v0, Landroidx/recyclerview/widget/s0;->i:Z

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->i1()V

    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    iget v4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    if-ne v4, v2, :cond_3

    if-eqz v0, :cond_2

    add-int/lit8 v4, p1, -0x1

    goto :goto_1

    :cond_2
    move v4, v3

    :cond_3
    :goto_1
    if-eqz v0, :cond_4

    move v1, v2

    :cond_4
    move v0, v3

    :goto_2
    iget v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->J:I

    if-ge v0, v2, :cond_5

    if-ltz v4, :cond_5

    if-ge v4, p1, :cond_5

    invoke-virtual {p2, v4, v3}, Landroidx/recyclerview/widget/d0;->a(II)V

    add-int/2addr v4, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_5
    return-void
.end method

.method public final m0()Landroid/os/Parcelable;
    .locals 3

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    if-eqz v0, :cond_0

    new-instance p0, Landroidx/recyclerview/widget/s0;

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/s0;-><init>(Landroidx/recyclerview/widget/s0;)V

    return-object p0

    :cond_0
    new-instance v0, Landroidx/recyclerview/widget/s0;

    invoke-direct {v0}, Landroidx/recyclerview/widget/s0;-><init>()V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->P0()V

    iget-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->y:Z

    iget-boolean v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    xor-int/2addr v1, v2

    iput-boolean v1, v0, Landroidx/recyclerview/widget/s0;->i:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->b1()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v2

    iget-object p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result p0

    sub-int/2addr v2, p0

    iput v2, v0, Landroidx/recyclerview/widget/s0;->h:I

    invoke-static {v1}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result p0

    iput p0, v0, Landroidx/recyclerview/widget/s0;->e:I

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->c1()Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v2

    iput v2, v0, Landroidx/recyclerview/widget/s0;->e:I

    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v1

    iget-object p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/z0;->j()I

    move-result p0

    sub-int/2addr v1, p0

    iput v1, v0, Landroidx/recyclerview/widget/s0;->h:I

    goto :goto_0

    :cond_2
    const/4 p0, -0x1

    iput p0, v0, Landroidx/recyclerview/widget/s0;->e:I

    :goto_0
    return-object v0
.end method

.method public m1(Z)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->f(Ljava/lang/String;)V

    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->B:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->B:Z

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    return-void
.end method

.method public final n(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->L0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final n1(IIZLandroidx/recyclerview/widget/p2;)V
    .locals 4

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/z0;->i()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/z0;->g()I

    move-result v1

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iput-boolean v1, v0, Landroidx/recyclerview/widget/r0;->l:Z

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput p1, v0, Landroidx/recyclerview/widget/r0;->f:I

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->K:[I

    aput v3, v0, v3

    aput v3, v0, v2

    invoke-virtual {p0, p4, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->J0(Landroidx/recyclerview/widget/p2;[I)V

    aget p4, v0, v3

    invoke-static {v3, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    aget v0, v0, v2

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-ne p1, v2, :cond_1

    move v3, v2

    :cond_1
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    if-eqz v3, :cond_2

    move v1, v0

    goto :goto_1

    :cond_2
    move v1, p4

    :goto_1
    iput v1, p1, Landroidx/recyclerview/widget/r0;->h:I

    if-eqz v3, :cond_3

    goto :goto_2

    :cond_3
    move p4, v0

    :goto_2
    iput p4, p1, Landroidx/recyclerview/widget/r0;->i:I

    const/4 p4, -0x1

    if-eqz v3, :cond_5

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/z0;->q()I

    move-result v0

    add-int/2addr v0, v1

    iput v0, p1, Landroidx/recyclerview/widget/r0;->h:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->b1()Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eqz v1, :cond_4

    move v2, p4

    :cond_4
    iput v2, v0, Landroidx/recyclerview/widget/r0;->e:I

    invoke-static {p1}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result p4

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget v2, v1, Landroidx/recyclerview/widget/r0;->e:I

    add-int/2addr p4, v2

    iput p4, v0, Landroidx/recyclerview/widget/r0;->d:I

    iget-object p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p4, p1}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result p4

    iput p4, v1, Landroidx/recyclerview/widget/r0;->b:I

    iget-object p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p4, p1}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result p1

    iget-object p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p4}, Landroidx/recyclerview/widget/z0;->h()I

    move-result p4

    sub-int/2addr p1, p4

    goto :goto_4

    :cond_5
    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->c1()Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget v1, v0, Landroidx/recyclerview/widget/r0;->h:I

    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v3

    add-int/2addr v3, v1

    iput v3, v0, Landroidx/recyclerview/widget/r0;->h:I

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    move v2, p4

    :goto_3
    iput v2, v0, Landroidx/recyclerview/widget/r0;->e:I

    invoke-static {p1}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result p4

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget v2, v1, Landroidx/recyclerview/widget/r0;->e:I

    add-int/2addr p4, v2

    iput p4, v0, Landroidx/recyclerview/widget/r0;->d:I

    iget-object p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p4, p1}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result p4

    iput p4, v1, Landroidx/recyclerview/widget/r0;->b:I

    iget-object p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p4, p1}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result p1

    neg-int p1, p1

    iget-object p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {p4}, Landroidx/recyclerview/widget/z0;->j()I

    move-result p4

    add-int/2addr p1, p4

    :goto_4
    iget-object p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput p2, p0, Landroidx/recyclerview/widget/r0;->c:I

    if-eqz p3, :cond_7

    sub-int/2addr p2, p1

    iput p2, p0, Landroidx/recyclerview/widget/r0;->c:I

    :cond_7
    iput p1, p0, Landroidx/recyclerview/widget/r0;->g:I

    return-void
.end method

.method public o(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->M0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final o1(II)V
    .locals 2

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v1

    sub-int/2addr v1, p2

    iput v1, v0, Landroidx/recyclerview/widget/r0;->c:I

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget-boolean p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    iput p0, v0, Landroidx/recyclerview/widget/r0;->e:I

    iput p1, v0, Landroidx/recyclerview/widget/r0;->d:I

    iput v1, v0, Landroidx/recyclerview/widget/r0;->f:I

    iput p2, v0, Landroidx/recyclerview/widget/r0;->b:I

    const/high16 p0, -0x80000000

    iput p0, v0, Landroidx/recyclerview/widget/r0;->g:I

    return-void
.end method

.method public p(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->N0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final p1(II)V
    .locals 2

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v1

    sub-int v1, p2, v1

    iput v1, v0, Landroidx/recyclerview/widget/r0;->c:I

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->w:Landroidx/recyclerview/widget/r0;

    iput p1, v0, Landroidx/recyclerview/widget/r0;->d:I

    iget-boolean p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    const/4 p1, -0x1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    move p0, p1

    :goto_0
    iput p0, v0, Landroidx/recyclerview/widget/r0;->e:I

    iput p1, v0, Landroidx/recyclerview/widget/r0;->f:I

    iput p2, v0, Landroidx/recyclerview/widget/r0;->b:I

    const/high16 p0, -0x80000000

    iput p0, v0, Landroidx/recyclerview/widget/r0;->g:I

    return-void
.end method

.method public final q(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->L0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public r(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->M0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public s(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->N0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final u(I)Landroid/view/View;
    .locals 2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v1

    sub-int v1, p1, v1

    if-ltz v1, :cond_1

    if-ge v1, v0, :cond_1

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v1

    if-ne v1, p1, :cond_1

    return-object v0

    :cond_1
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/x1;->u(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public v()Landroidx/recyclerview/widget/y1;
    .locals 1

    new-instance p0, Landroidx/recyclerview/widget/y1;

    const/4 v0, -0x2

    invoke-direct {p0, v0, v0}, Landroidx/recyclerview/widget/y1;-><init>(II)V

    return-object p0
.end method

.method public v0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 2

    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->j1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final w0(I)V
    .locals 1

    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->D:I

    const/high16 p1, -0x80000000

    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->E:I

    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    if-eqz p1, :cond_0

    const/4 v0, -0x1

    iput v0, p1, Landroidx/recyclerview/widget/s0;->e:I

    :cond_0
    iget-object p1, p0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->showGoToTop()V

    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    return-void
.end method

.method public x0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 1

    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->j1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method
