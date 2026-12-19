.class public final Lel/b;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# static fields
.field public static final y:Z


# instance fields
.field public e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

.field public h:Landroid/view/View;

.field public i:Landroid/view/View;

.field public j:Landroid/view/View;

.field public k:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

.field public l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

.field public m:Landroid/view/ViewGroup;

.field public n:Landroid/view/View;

.field public o:Landroid/view/View;

.field public p:I

.field public q:Lel/a;

.field public r:I

.field public s:I

.field public t:Landroid/util/DisplayMetrics;

.field public u:I

.field public v:F

.field public w:I

.field public final x:Landroid/graphics/Rect;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lhi/a;->P0()Z

    move-result v0

    sput-boolean v0, Lel/b;->y:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 4

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x2

    iput v0, p0, Lel/b;->r:I

    const/4 v0, 0x0

    iput v0, p0, Lel/b;->s:I

    iput v0, p0, Lel/b;->w:I

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lel/b;->x:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v2

    invoke-virtual {v2}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0d003d

    invoke-virtual {v2, v3, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0a0628

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    iput-object v3, p0, Lel/b;->m:Landroid/view/ViewGroup;

    const v3, 0x7f0a03b7

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    iput-object v3, p0, Lel/b;->e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    const v3, 0x7f0a03b9

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lel/b;->h:Landroid/view/View;

    const v3, 0x7f0a0626

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lel/b;->j:Landroid/view/View;

    const v3, 0x7f0a0625

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lel/b;->i:Landroid/view/View;

    const v3, 0x7f0a0230

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    iput-object v3, p0, Lel/b;->k:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    const v3, 0x7f0a01da

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    iput-object v3, p0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    const v3, 0x7f0a00d2

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lel/b;->n:Landroid/view/View;

    const v3, 0x7f0a03a3

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lel/b;->o:Landroid/view/View;

    iget-object v2, p0, Lel/b;->i:Landroid/view/View;

    const/4 v3, 0x1

    invoke-static {v3, v2}, Lhi/a;->X0(ILandroid/view/View;)V

    invoke-virtual {p0}, Lel/b;->d()V

    iget-object v2, p0, Lel/b;->j:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setDefaultFocusHighlightEnabled(Z)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    sget-object v2, Lhk/p;->a:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v1, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    :cond_0
    invoke-virtual {p0, p2}, Lel/b;->setContainerGravityState(I)V

    invoke-virtual {p0, p2}, Lel/b;->c(I)V

    iput p2, p0, Lel/b;->p:I

    sget-boolean p2, Lxj/a;->j:Z

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, p1, v0}, Lel/b;->f(IZ)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lel/b;->g()V

    :goto_0
    return-void
.end method

.method public static a(Landroid/content/Context;)I
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070521

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070522

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    add-int/2addr v1, v0

    invoke-static {p0}, Lhk/j;->f(Landroid/content/Context;)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    sub-int/2addr v1, p0

    return v1
.end method

.method private getContainerHeight()I
    .locals 4

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v0

    invoke-virtual {v0}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lel/b;->a(Landroid/content/Context;)I

    move-result v1

    iget v2, p0, Lel/b;->s:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    invoke-static {v0}, Lhk/j;->b(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lhk/j;->e(Landroid/content/Context;)I

    move-result v0

    :goto_0
    add-int/2addr v0, v1

    int-to-float v0, v0

    iget p0, p0, Lel/b;->v:F

    mul-float/2addr v0, p0

    float-to-int p0, v0

    return p0
.end method

.method private getMaxTopInset()I
    .locals 1

    iget-object v0, p0, Lel/b;->x:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lhk/y;->f(Landroid/content/Context;)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private getPanelStartY()I
    .locals 3

    invoke-direct {p0}, Lel/b;->getMaxTopInset()I

    move-result v0

    invoke-direct {p0}, Lel/b;->getScaledViewTranslationY()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget p0, p0, Lel/b;->v:F

    mul-float/2addr v1, p0

    float-to-int p0, v1

    add-int/2addr v0, p0

    return v0
.end method

.method private getProperPanelHeight()I
    .locals 7

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v0

    invoke-virtual {v0}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lel/b;->a(Landroid/content/Context;)I

    move-result v1

    iget v2, p0, Lel/b;->s:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    invoke-static {v0}, Lhk/j;->b(Landroid/content/Context;)I

    move-result v2

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lhk/j;->e(Landroid/content/Context;)I

    move-result v2

    :goto_0
    add-int v3, v2, v1

    int-to-float v3, v3

    iget v4, p0, Lel/b;->v:F

    mul-float/2addr v3, v4

    iget v5, p0, Lel/b;->u:I

    int-to-float v6, v5

    cmpl-float v3, v3, v6

    if-lez v3, :cond_1

    int-to-float v1, v1

    mul-float/2addr v1, v4

    float-to-int v1, v1

    sub-int/2addr v5, v1

    int-to-float v1, v5

    div-float/2addr v1, v4

    float-to-int v2, v1

    invoke-static {v0}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v1

    sub-int v1, v2, v1

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "edge_panel_height"

    invoke-static {v3, v4, v1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    int-to-float v1, v1

    iget p0, p0, Lel/b;->v:F

    mul-float/2addr v1, p0

    float-to-int p0, v1

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "edge_panel_scaled_height"

    invoke-static {v0, v1, p0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    :cond_1
    return v2
.end method

.method private getScaledViewTranslationY()I
    .locals 1

    invoke-direct {p0}, Lel/b;->getContainerHeight()I

    move-result v0

    iget p0, p0, Lel/b;->u:I

    if-lt v0, p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    sub-int/2addr p0, v0

    div-int/lit8 p0, p0, 0x2

    :goto_0
    return p0
.end method

.method private getSideNavigationBarHeight()I
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    const/4 v2, 0x3

    invoke-static {v0, v1, v2}, Lhi/a;->C(Landroid/content/Context;II)I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lhi/a;->C(Landroid/content/Context;II)I

    move-result v0

    :cond_0
    return v0
.end method

.method private setLandscapeContainerHeight(I)V
    .locals 4

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v0

    invoke-virtual {v0}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {}, Lhk/j;->l()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070b3a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070b39

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    :goto_0
    invoke-static {v0}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v3

    add-int/2addr v3, v2

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-static {v0}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lel/b;->e(III)V

    return-void
.end method

.method private setLandscapePanelProfile(I)V
    .locals 4

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v0

    invoke-virtual {v0}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v1

    invoke-static {v0}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, p0, Lel/b;->v:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Lhk/x;->d:I

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v2

    sub-int/2addr p1, v2

    int-to-float p1, p1

    iget v2, p0, Lel/b;->v:F

    mul-float/2addr p1, v2

    float-to-int p1, p1

    iput p1, v1, Lhk/x;->c:I

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object p1

    invoke-virtual {p0, v0}, Lel/b;->b(Landroid/content/Context;)I

    move-result v0

    iput v0, p1, Lhk/x;->a:I

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object p1

    invoke-direct {p0}, Lel/b;->getPanelStartY()I

    move-result p0

    iput p0, p1, Lhk/x;->b:I

    return-void
.end method

.method private setPortraitContainerHeight(I)V
    .locals 3

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v0

    invoke-virtual {v0}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v0}, Lhk/j;->a(Landroid/content/Context;)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget-object v2, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v0}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lel/b;->e(III)V

    return-void
.end method

.method private setPortraitPanelProfile(I)V
    .locals 4

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v0

    invoke-virtual {v0}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v1

    invoke-static {v0}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, p0, Lel/b;->v:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Lhk/x;->d:I

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v2

    sub-int/2addr p1, v2

    int-to-float p1, p1

    iget v2, p0, Lel/b;->v:F

    mul-float/2addr p1, v2

    float-to-int p1, p1

    iput p1, v1, Lhk/x;->c:I

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object p1

    invoke-virtual {p0, v0}, Lel/b;->b(Landroid/content/Context;)I

    move-result v0

    iput v0, p1, Lhk/x;->a:I

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object p1

    invoke-direct {p0}, Lel/b;->getPanelStartY()I

    move-result p0

    iput p0, p1, Lhk/x;->b:I

    return-void
.end method


# virtual methods
.method public final addChildrenForAccessibility(Ljava/util/ArrayList;)V
    .locals 1

    iget-object v0, p0, Lel/b;->j:Landroid/view/View;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lel/b;->e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lel/b;->h:Landroid/view/View;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lel/b;->k:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p0, p0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final b(Landroid/content/Context;)I
    .locals 3

    iget v0, p0, Lel/b;->p:I

    const/4 v1, 0x1

    const/high16 v2, 0x40000000    # 2.0f

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lel/b;->t:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {p1}, Lhk/j;->c(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->g(Landroid/content/Context;)I

    move-result v1

    add-int/2addr v1, p1

    int-to-float p1, v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    sub-float/2addr p1, v1

    iget p0, p0, Lel/b;->v:F

    mul-float/2addr p1, p0

    float-to-int p0, p1

    sub-int/2addr v0, p0

    return v0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lhk/j;->g(Landroid/content/Context;)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    add-float/2addr v0, p1

    iget p0, p0, Lel/b;->v:F

    mul-float/2addr v0, p0

    float-to-int p0, v0

    return p0
.end method

.method public final c(I)V
    .locals 4

    iget-object v0, p0, Lel/b;->i:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v1, 0xb

    const/16 v2, 0x9

    if-nez p1, :cond_0

    iget-object p1, p0, Lel/b;->i:Landroid/view/View;

    const/high16 v3, 0x43340000    # 180.0f

    invoke-virtual {p1, v3}, Landroid/view/View;->setRotation(F)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lel/b;->i:Landroid/view/View;

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Landroid/view/View;->setRotation(F)V

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    :goto_0
    iget-object p0, p0, Lel/b;->i:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final d()V
    .locals 4

    iget-object v0, p0, Lel/b;->k:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1300e0

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1303f4

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lel/b;->j:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1300df

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lel/b;->i:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final e(III)V
    .locals 3

    iget-object v0, p0, Lel/b;->h:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p3, v1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v2, p0, Lel/b;->h:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lel/b;->e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v0, v1, p3, v1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object p1, p0, Lel/b;->e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f070522

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p3, v0

    iput p3, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iget-object p0, p0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final f(IZ)V
    .locals 2

    iget v0, p0, Lel/b;->s:I

    if-ne v0, p1, :cond_0

    if-eqz p2, :cond_3

    :cond_0
    iput p1, p0, Lel/b;->s:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lhk/y;->e(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lhk/y;->g(Landroid/content/Context;)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget p2, p0, Lel/b;->w:I

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    move p1, p2

    :goto_0
    iput p1, p0, Lel/b;->w:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lhi/a;->J(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object p1

    iput-object p1, p0, Lel/b;->t:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    iget p2, p0, Lel/b;->w:I

    sub-int/2addr p1, p2

    invoke-direct {p0}, Lel/b;->getMaxTopInset()I

    move-result p2

    sub-int/2addr p1, p2

    iget-object p2, p0, Lel/b;->x:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p1, p2

    iput p1, p0, Lel/b;->u:I

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object p1

    iget p1, p1, Lhk/f;->c:F

    iput p1, p0, Lel/b;->v:F

    iget-object p1, p0, Lel/b;->m:Landroid/view/ViewGroup;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationX(F)V

    iget-object p1, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    iget-object p1, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {p1, p2}, Landroid/view/View;->setPivotX(F)V

    iget-object p1, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {p1, p2}, Landroid/view/View;->setPivotY(F)V

    iget-object p1, p0, Lel/b;->m:Landroid/view/ViewGroup;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleX(F)V

    iget-object p1, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    iget-object p1, p0, Lel/b;->n:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object p2, p0, Lel/b;->t:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget-object p2, p0, Lel/b;->n:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, 0x0

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object p2, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {p2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget p1, p0, Lel/b;->s:I

    const/4 p2, 0x1

    if-ne p1, p2, :cond_2

    invoke-direct {p0}, Lel/b;->getProperPanelHeight()I

    move-result p1

    invoke-direct {p0, p1}, Lel/b;->setPortraitContainerHeight(I)V

    invoke-virtual {p0}, Lel/b;->h()V

    invoke-direct {p0}, Lel/b;->getScaledViewTranslationY()I

    move-result p2

    iget-object v0, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-direct {p0}, Lel/b;->getMaxTopInset()I

    move-result v1

    add-int/2addr v1, p2

    int-to-float p2, v1

    invoke-virtual {v0, p2}, Landroid/view/View;->setTranslationY(F)V

    invoke-direct {p0, p1}, Lel/b;->setPortraitPanelProfile(I)V

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-direct {p0}, Lel/b;->getProperPanelHeight()I

    move-result p1

    invoke-direct {p0, p1}, Lel/b;->setLandscapeContainerHeight(I)V

    invoke-virtual {p0}, Lel/b;->h()V

    invoke-direct {p0}, Lel/b;->getScaledViewTranslationY()I

    move-result p2

    iget-object v0, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-direct {p0}, Lel/b;->getMaxTopInset()I

    move-result v1

    add-int/2addr v1, p2

    int-to-float p2, v1

    invoke-virtual {v0, p2}, Landroid/view/View;->setTranslationY(F)V

    invoke-direct {p0, p1}, Lel/b;->setLandscapePanelProfile(I)V

    :cond_3
    :goto_1
    return-void
.end method

.method public final g()V
    .locals 15

    iget-object v0, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget-object v1, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhi/a;->J(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v0

    iput-object v0, p0, Lel/b;->t:Landroid/util/DisplayMetrics;

    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-le v1, v0, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    if-eqz v4, :cond_1

    move v5, v1

    goto :goto_1

    :cond_1
    move v5, v0

    :goto_1
    if-eqz v4, :cond_2

    move v1, v0

    :cond_2
    if-eqz v4, :cond_3

    sget-object v0, Lhk/p;->a:Landroid/graphics/Rect;

    iget v4, v0, Landroid/graphics/Rect;->left:I

    if-nez v4, :cond_4

    iget v4, v0, Landroid/graphics/Rect;->right:I

    goto :goto_2

    :cond_3
    sget-object v0, Lhk/p;->a:Landroid/graphics/Rect;

    iget v4, v0, Landroid/graphics/Rect;->top:I

    :cond_4
    :goto_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/y;->f(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lhk/j;->b(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lel/b;->a(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8}, Lhk/y;->e(Landroid/content/Context;)I

    move-result v8

    sub-int v9, v5, v4

    sub-int/2addr v9, v7

    sub-int/2addr v9, v0

    sub-int/2addr v9, v8

    add-int v10, v9, v7

    div-int/lit8 v10, v10, 0x2

    if-ge v10, v7, :cond_5

    mul-int/lit8 v10, v10, 0x2

    sub-int/2addr v10, v7

    :cond_5
    if-gez v9, :cond_6

    move v11, v2

    goto :goto_3

    :cond_6
    move v11, v3

    :goto_3
    if-eqz v11, :cond_8

    if-le v0, v8, :cond_7

    mul-int/lit8 v4, v0, 0x2

    sub-int v4, v5, v4

    goto :goto_4

    :cond_7
    sub-int v4, v5, v0

    sub-int/2addr v4, v8

    :goto_4
    sub-int/2addr v4, v7

    :cond_8
    if-eqz v11, :cond_a

    sget-object v12, Lhk/p;->a:Landroid/graphics/Rect;

    iget v12, v12, Landroid/graphics/Rect;->top:I

    if-nez v12, :cond_9

    move v3, v0

    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    sub-int v13, v4, v6

    invoke-virtual {v12}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v12

    const-string v14, "edge_panel_height"

    invoke-static {v12, v14, v13}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_5

    :cond_a
    move v3, v10

    :goto_5
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v12

    invoke-virtual {p0, v4, v12, v3}, Lel/b;->e(III)V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v12, 0x7f070144

    invoke-virtual {v3, v12}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    sub-int v12, v4, v6

    if-eqz v11, :cond_b

    div-int/lit8 v13, v6, 0x2

    add-int/2addr v13, v0

    goto :goto_6

    :cond_b
    add-int v13, v10, v0

    div-int/lit8 v14, v6, 0x2

    add-int/2addr v13, v14

    :goto_6
    iget v14, p0, Lel/b;->p:I

    if-ne v14, v2, :cond_c

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lhk/j;->g(Landroid/content/Context;)I

    move-result p0

    add-int/2addr p0, v2

    div-int/lit8 v2, v6, 0x2

    sub-int/2addr p0, v2

    sub-int p0, v1, p0

    goto :goto_7

    :cond_c
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lhk/j;->g(Landroid/content/Context;)I

    move-result p0

    div-int/lit8 v2, v6, 0x2

    add-int/2addr p0, v2

    :goto_7
    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v2

    iput p0, v2, Lhk/x;->a:I

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object p0

    iput v13, p0, Lhk/x;->b:I

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object p0

    iput v3, p0, Lhk/x;->d:I

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object p0

    iput v12, p0, Lhk/x;->c:I

    sget-boolean p0, Lel/b;->y:Z

    if-eqz p0, :cond_d

    const-string p0, "dh : "

    const-string v2, ", dw : "

    const-string v3, ", co : "

    invoke-static {p0, v5, v2, v1, v3}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ", ss : "

    const-string v2, ", rh : "

    invoke-static {p0, v0, v1, v6, v2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v0, ", pt : "

    const-string v1, ", ih : "

    invoke-static {p0, v9, v0, v10, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v0, ", nh "

    const-string v1, ", cut : "

    invoke-static {p0, v7, v0, v8, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {p0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", ah : "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Edge.CocktailBarTriggerContainerView"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method

.method public getPanelContainerView()Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;
    .locals 0

    iget-object p0, p0, Lel/b;->e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    return-object p0
.end method

.method public final h()V
    .locals 7

    iget v0, p0, Lel/b;->p:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v3, Lhk/y;->a:Landroid/util/SparseIntArray;

    sget-boolean v3, Lxj/a;->u:Z

    if-nez v3, :cond_1

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "config_navBarCanMove"

    const-string v5, "bool"

    const-string v6, "android"

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move v0, v2

    :goto_0
    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :cond_1
    :goto_1
    if-eqz v2, :cond_2

    iget-object v0, p0, Lel/b;->m:Landroid/view/ViewGroup;

    iget-object v2, p0, Lel/b;->t:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setPivotX(F)V

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lel/b;->m:Landroid/view/ViewGroup;

    iget-object v2, p0, Lel/b;->t:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-direct {p0}, Lel/b;->getSideNavigationBarHeight()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setPivotX(F)V

    goto :goto_2

    :cond_3
    if-nez v0, :cond_4

    iget-object v0, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotX(F)V

    :cond_4
    :goto_2
    iget-object v0, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/View;->setPivotY(F)V

    iget-object v0, p0, Lel/b;->m:Landroid/view/ViewGroup;

    iget v1, p0, Lel/b;->v:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, p0, Lel/b;->m:Landroid/view/ViewGroup;

    iget p0, p0, Lel/b;->v:F

    invoke-virtual {v0, p0}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method

.method public final i()V
    .locals 3

    iget-object v0, p0, Lel/b;->q:Lel/a;

    invoke-virtual {v0}, Lel/a;->k0()V

    iget-object v0, p0, Lel/b;->e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v1

    invoke-virtual {v1}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lhk/j;->g(Landroid/content/Context;)I

    move-result v2

    add-int/2addr v2, v1

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object p0, p0, Lel/b;->e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 6

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    sget-boolean v3, Lxj/a;->j:Z

    if-eqz v3, :cond_2

    iget-object v3, p0, Lel/b;->x:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v5

    if-ne v4, v5, :cond_1

    iget v4, v3, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v5

    if-ne v4, v5, :cond_1

    iget v4, v3, Landroid/graphics/Rect;->right:I

    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v5

    if-ne v4, v5, :cond_1

    iget v4, v3, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result v5

    if-eq v4, v5, :cond_0

    goto :goto_0

    :cond_0
    move v4, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v4, v1

    :goto_1
    if-eqz v4, :cond_3

    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v4

    iput v4, v3, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v4

    iput v4, v3, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v4

    iput v4, v3, Landroid/graphics/Rect;->right:I

    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    move-result v0

    iput v0, v3, Landroid/graphics/Rect;->bottom:I

    iget v0, p0, Lel/b;->s:I

    invoke-virtual {p0, v0, v1}, Lel/b;->f(IZ)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/p;->a(Landroid/content/Context;)V

    invoke-virtual {p0}, Lel/b;->i()V

    goto :goto_2

    :cond_2
    iget-object v3, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    move-result v0

    invoke-virtual {v3, v2, v0, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    :cond_3
    :goto_2
    sget-boolean v0, Lxj/a;->j:Z

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    if-eqz v0, :cond_4

    iget v0, p0, Lel/b;->w:I

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v3

    if-eq v0, v3, :cond_4

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    iput v0, p0, Lel/b;->w:I

    iget v0, p0, Lel/b;->s:I

    invoke-virtual {p0, v0, v1}, Lel/b;->f(IZ)V

    :cond_4
    iget-object p0, p0, Lel/b;->m:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    iput v0, p0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {p1, v2, v2, v2, v2}, Landroid/view/WindowInsets;->replaceSystemWindowInsets(IIII)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 1

    invoke-super {p0, p1}, Landroid/view/View;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    iget p1, p0, Lel/b;->r:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "input_method"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    invoke-static {p0}, Lhi/a;->E0(Landroid/view/inputmethod/InputMethodManager;)V

    :cond_0
    return-void
.end method

.method public setContainerGravityState(I)V
    .locals 6

    iget-object v0, p0, Lel/b;->q:Lel/a;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "setContainerGravityState: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lel/b;->q:Lel/a;

    iget v3, v3, Lel/a;->l:I

    packed-switch v3, :pswitch_data_0

    move v3, v1

    goto :goto_0

    :pswitch_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " --> "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "Edge.CocktailBarTriggerContainerView"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lel/b;->q:Lel/a;

    iget v3, v0, Lel/a;->l:I

    packed-switch v3, :pswitch_data_1

    move v4, v1

    goto :goto_1

    :pswitch_1
    move v4, v2

    :goto_1
    if-ne v4, p1, :cond_0

    return-void

    :cond_0
    iget-object v0, v0, Lel/a;->m:Lel/b;

    packed-switch v3, :pswitch_data_2

    goto :goto_2

    :pswitch_2
    iget-object v3, v0, Lel/b;->e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v4, 0x9

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    iget-object v3, v0, Lel/b;->k:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    iput v2, v3, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget-object v5, v0, Lel/b;->k:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    invoke-virtual {v5, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, v0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    iget-object v4, v0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    invoke-virtual {v4, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, v0, Lel/b;->o:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget-object v0, v0, Lel/b;->o:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    :goto_2
    iget-object v3, v0, Lel/b;->e:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v4, 0xb

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    iget-object v3, v0, Lel/b;->k:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    iput v2, v3, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget-object v5, v0, Lel/b;->k:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;

    invoke-virtual {v5, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, v0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    iget-object v4, v0, Lel/b;->l:Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    invoke-virtual {v4, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, v0, Lel/b;->o:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iget-object v0, v0, Lel/b;->o:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    :goto_3
    if-nez p1, :cond_2

    new-instance p1, Lel/a;

    invoke-direct {p1, p0}, Lel/a;-><init>(Lel/b;)V

    iput-object p1, p0, Lel/b;->q:Lel/a;

    iput v2, p0, Lel/b;->p:I

    goto :goto_4

    :cond_2
    new-instance p1, Lel/a;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lel/a;-><init>(Lel/b;Ljava/lang/Object;)V

    iput-object p1, p0, Lel/b;->q:Lel/a;

    iput v1, p0, Lel/b;->p:I

    :goto_4
    iget-object p1, p0, Lel/b;->q:Lel/a;

    invoke-virtual {p1}, Lel/a;->k0()V

    sget-boolean p1, Lxj/a;->j:Z

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, p1, v1}, Lel/b;->f(IZ)V

    goto :goto_5

    :cond_3
    invoke-virtual {p0}, Lel/b;->g()V

    :goto_5
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_2
    .end packed-switch
.end method

.method public setUiState(I)V
    .locals 0

    iput p1, p0, Lel/b;->r:I

    return-void
.end method
