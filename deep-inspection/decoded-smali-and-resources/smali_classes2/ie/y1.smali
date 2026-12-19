.class public final Lie/y1;
.super Lie/j0;
.source "SourceFile"


# instance fields
.field public B:I

.field public final C:Ljava/util/ArrayList;

.field public final D:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lie/j0;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x4

    new-array p2, p1, [Landroid/view/View;

    const/4 v0, 0x0

    const/4 v1, 0x0

    aput-object v1, p2, v0

    const/4 v2, 0x1

    aput-object v1, p2, v2

    const/4 v3, 0x2

    aput-object v1, p2, v3

    const/4 v4, 0x3

    aput-object v1, p2, v4

    invoke-static {p2}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p2

    iput-object p2, p0, Lie/y1;->C:Ljava/util/ArrayList;

    new-array p1, p1, [Landroid/view/View;

    aput-object v1, p1, v0

    aput-object v1, p1, v2

    aput-object v1, p1, v3

    aput-object v1, p1, v4

    invoke-static {p1}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lie/y1;->D:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lie/f;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    new-instance v1, Lie/w1;

    invoke-direct {v1, p0}, Lie/w1;-><init>(Lie/y1;)V

    invoke-virtual {p1, p2, v0, v1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->collectRecentStyleChange(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Lum/c;)V

    return-void
.end method

.method public static final synthetic E(Lie/y1;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lie/y1;->G(II)V

    return-void
.end method

.method public static final synthetic F(Lie/y1;I)V
    .locals 0

    invoke-direct {p0, p1}, Lie/y1;->setOutSideMargin(I)V

    return-void
.end method

.method private final G(II)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iput p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    iput p2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void
.end method

.method private final setOutSideMargin(I)V
    .locals 0

    iput p1, p0, Lie/y1;->B:I

    return-void
.end method


# virtual methods
.method public final C(II)Landroid/animation/AnimatorSet;
    .locals 0

    new-instance p0, Landroid/animation/AnimatorSet;

    invoke-direct {p0}, Landroid/animation/AnimatorSet;-><init>()V

    return-object p0
.end method

.method public final D(F)V
    .locals 3

    invoke-virtual {p0}, Lie/f;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneCoordinate()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    mul-float/2addr v0, p1

    invoke-virtual {p0}, Lie/y1;->getNextSideViews()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    neg-float v2, v0

    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lie/y1;->getPrevSideViews()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_1

    :cond_3
    return-void
.end method

.method public final b(F)V
    .locals 0

    invoke-virtual {p0, p1}, Lie/y1;->D(F)V

    return-void
.end method

.method public final f(II)Z
    .locals 0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/x1;->u(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public getEnterAnimPrepareTaskCount()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public getFirstBindingCompleteTaskCount()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public getNextSideViews()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lie/y1;->C:Ljava/util/ArrayList;

    return-object p0
.end method

.method public getPrevSideViews()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lie/y1;->D:Ljava/util/ArrayList;

    return-object p0
.end method

.method public final k(ZLum/a;)Landroid/animation/AnimatorSet;
    .locals 9

    const-string v0, "endCallback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    sget-object v1, Lre/b;->f:Lre/b;

    if-eqz v1, :cond_0

    iget v1, v1, Lre/b;->d:I

    int-to-float v1, v1

    neg-float v1, v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setTranslationY(F)V

    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v2, 0x2

    new-array v3, v2, [Landroid/animation/Animator;

    const/4 v4, 0x1

    new-array v5, v4, [Landroid/animation/PropertyValuesHolder;

    sget-object v6, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    new-array v7, v4, [F

    const/4 v8, 0x0

    aput v0, v7, v8

    invoke-static {v6, v7}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    aput-object v0, v5, v8

    invoke-static {p0, v5}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    sget-object v5, Lje/b;->e:Landroid/view/animation/PathInterpolator;

    invoke-virtual {v0, v5}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    aput-object v0, v3, v8

    new-array v0, v4, [Landroid/animation/PropertyValuesHolder;

    sget-object v5, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v6, v2, [F

    fill-array-data v6, :array_0

    invoke-static {v5, v6}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v5

    aput-object v5, v0, v8

    invoke-static {p0, v0}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    aput-object v0, v3, v4

    invoke-virtual {v1, v3}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    new-instance v0, Ld7/b;

    invoke-direct {v0, p0, p2, p1, v2}, Ld7/b;-><init>(Lie/f;Lum/a;ZI)V

    invoke-virtual {v1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v1

    :cond_0
    const-string p0, "instance"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public final onAttachedToWindow()V
    .locals 2

    invoke-super {p0}, Lie/j0;->onAttachedToWindow()V

    iget v0, p0, Lie/y1;->B:I

    neg-int v1, v0

    neg-int v0, v0

    invoke-direct {p0, v1, v0}, Lie/y1;->G(II)V

    return-void
.end method

.method public final r(Landroid/view/View;F)V
    .locals 0

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method public final s(I)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public setAdapter(Landroidx/recyclerview/widget/k1;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/recyclerview/widget/k1;",
            ")V"
        }
    .end annotation

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    instance-of v0, p1, Lie/u0;

    if-eqz v0, :cond_0

    check-cast p1, Lie/u0;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    new-instance v0, Lle/c;

    new-instance v1, Lie/f0;

    const/4 v2, 0x4

    invoke-direct {v1, v2, p1}, Lie/f0;-><init>(ILjava/lang/Object;)V

    new-instance v2, Lie/f0;

    const/4 v3, 0x5

    invoke-direct {v2, v3, p1}, Lie/f0;-><init>(ILjava/lang/Object;)V

    invoke-direct {v0, p0, v1, v2}, Lle/c;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lie/f0;Lie/f0;)V

    new-instance p1, Landroidx/recyclerview/widget/n0;

    invoke-direct {p1, v0}, Landroidx/recyclerview/widget/n0;-><init>(Landroidx/recyclerview/widget/l0;)V

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/n0;->j(Landroidx/recyclerview/widget/RecyclerView;)V

    :cond_1
    return-void
.end method

.method public final t(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lie/f;->setSnapScrollHelper(Lne/a;)V

    invoke-virtual {p0, p1}, Lie/f;->setTouchController(Lqe/p;)V

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/t1;)V

    new-instance p1, Lne/h;

    invoke-direct {p1, p0}, Lne/h;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-virtual {p0, p1}, Lie/f;->setSnapScrollHelper(Lne/a;)V

    return-void
.end method
