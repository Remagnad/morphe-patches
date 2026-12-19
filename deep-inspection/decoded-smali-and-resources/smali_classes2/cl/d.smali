.class public abstract Lcl/d;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# static fields
.field public static y:I = 0x0

.field public static z:I = -0x1


# instance fields
.field public e:Lcom/samsung/android/cocktailbar/Cocktail;

.field public h:F

.field public i:I

.field public j:Z

.field public k:J

.field public l:J

.field public m:Z

.field public n:Z

.field public final o:Landroid/view/ViewGroup;

.field public final p:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

.field public final q:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

.field public final r:Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;

.field public final s:Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;

.field public final t:Landroid/view/View;

.field public u:Z

.field public v:I

.field public w:F

.field public x:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 4

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v0, 0x4cbebc20    # 1.0E8f

    iput v0, p0, Lcl/d;->h:F

    const/4 v0, 0x2

    iput v0, p0, Lcl/d;->i:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcl/d;->j:Z

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcl/d;->k:J

    iput-wide v1, p0, Lcl/d;->l:J

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcl/d;->m:Z

    iput-boolean v1, p0, Lcl/d;->n:Z

    iput v1, p0, Lcl/d;->v:I

    const/4 v2, 0x0

    iput v2, p0, Lcl/d;->w:F

    iput-boolean v0, p0, Lcl/d;->x:Z

    invoke-static {p1, v0}, Lcl/d;->f(Landroid/content/Context;Z)V

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0d000b

    invoke-virtual {v0, v2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v2, 0x7f0a03c9

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    iput-object v2, p0, Lcl/d;->o:Landroid/view/ViewGroup;

    const v3, 0x7f0a03b8

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    iput-object v3, p0, Lcl/d;->p:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    const v3, 0x7f0a00d3

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    iput-object v3, p0, Lcl/d;->q:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    const v3, 0x7f0a0484

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;

    iput-object v3, p0, Lcl/d;->r:Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;

    const v3, 0x7f0a0600

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;

    iput-object v3, p0, Lcl/d;->s:Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;

    const v3, 0x7f0a00d2

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcl/d;->t:Landroid/view/View;

    invoke-virtual {p2}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iput-boolean v1, p0, Lcl/d;->u:Z

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070981

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v1

    iget v1, v1, Lhk/f;->c:F

    mul-float/2addr v0, v1

    iput v0, p0, Lcl/d;->w:F

    invoke-static {p1}, Lhk/y;->l(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    const p1, 0x7f0800f0

    invoke-virtual {v2, p1}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_0
    iput-object p2, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    return-void
.end method

.method public static f(Landroid/content/Context;Z)V
    .locals 1

    if-nez p1, :cond_0

    sget p1, Lcl/d;->z:I

    if-ltz p1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->densityDpi:I

    if-eq p1, v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->densityDpi:I

    sput p0, Lcl/d;->z:I

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object p0

    invoke-virtual {p0}, Lhk/f;->a()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lhk/j;->c(Landroid/content/Context;)I

    move-result p0

    sput p0, Lcl/d;->y:I

    :cond_1
    return-void
.end method

.method private getCocktailId()I
    .locals 0

    iget-object p0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result p0

    :goto_0
    return p0
.end method

.method private setCornerRadius(I)V
    .locals 1

    sget-boolean v0, Lxj/a;->g:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lcl/d;->m(I)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070980

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v0

    iget v0, v0, Lhk/f;->c:F

    mul-float/2addr p1, v0

    iput p1, p0, Lcl/d;->w:F

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070981

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v0

    iget v0, v0, Lhk/f;->c:F

    mul-float/2addr p1, v0

    iput p1, p0, Lcl/d;->w:F

    :goto_0
    return-void
.end method

.method private setLpByEdgeArea(Landroid/widget/FrameLayout$LayoutParams;)V
    .locals 0

    invoke-static {}, Lk9/a;->Z()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x5

    iput p0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_0
    const/4 p0, 0x3

    iput p0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :goto_0
    return-void
.end method


# virtual methods
.method public final A()V
    .locals 5

    const-string v0, "Edge.AbstractCocktailPanelView"

    :try_start_0
    iget-object v1, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    if-nez v1, :cond_0

    const-string p0, "updateTimeoutView mCocktail is null"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-virtual {v1}, Lcom/samsung/android/cocktailbar/Cocktail;->isPackageSuspended()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x1

    const/4 v3, 0x0

    iget-object v4, p0, Lcl/d;->s:Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;

    if-eqz v1, :cond_2

    :try_start_1
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    move v2, v3

    :goto_0
    if-nez v2, :cond_4

    invoke-virtual {p0}, Lcl/d;->l()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {p0}, Lcl/d;->b()V

    goto :goto_2

    :cond_2
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    move v2, v3

    :goto_1
    if-eqz v2, :cond_4

    invoke-virtual {p0}, Lcl/d;->s()V
    :try_end_1
    .catch Ljava/lang/NoSuchMethodError; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    const-string p0, "Missing isPackageSuspended"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    return-void
.end method

.method public final a()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "addSecurityView "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcl/d;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.AbstractCocktailPanelView"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget v0, p0, Lcl/d;->v:I

    if-eqz v0, :cond_0

    sget v0, Lcl/d;->y:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcl/d;->setPanelWidth(I)V

    :cond_0
    sget v0, Lcl/d;->y:I

    invoke-virtual {p0, v0}, Lcl/d;->c(I)V

    iget-object v0, p0, Lcl/d;->p:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcl/d;->s:Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x0

    iget-object v1, p0, Lcl/d;->r:Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v1, p0}, Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;->setCocktail(Lcom/samsung/android/cocktailbar/Cocktail;)V

    return-void
.end method

.method public final b()V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "addTimeoutView "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcl/d;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.AbstractCocktailPanelView"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/samsung/android/cocktailbar/Cocktail;->setPackageSuspended(Z)V

    invoke-virtual {p0}, Lcl/d;->l()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcl/d;->v:I

    if-eqz v0, :cond_1

    sget v0, Lcl/d;->y:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcl/d;->setPanelWidth(I)V

    :cond_1
    sget v0, Lcl/d;->y:I

    invoke-virtual {p0, v0}, Lcl/d;->c(I)V

    const/4 v0, 0x0

    iget-object v1, p0, Lcl/d;->s:Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcl/d;->p:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcl/d;->r:Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v1, p0}, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;->setCocktail(Lcom/samsung/android/cocktailbar/Cocktail;)V

    return-void
.end method

.method public final c(I)V
    .locals 3

    invoke-virtual {p0, p1}, Lcl/d;->m(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070980

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070981

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    :goto_0
    int-to-float v0, v0

    invoke-virtual {p0, p1}, Lcl/d;->m(I)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/y;->l(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, 0x7f0800ef

    goto :goto_1

    :cond_1
    const v1, 0x7f0800f1

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/y;->l(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3

    const v1, 0x7f0800f0

    goto :goto_1

    :cond_3
    const v1, 0x7f0800f2

    :goto_1
    iget-object v2, p0, Lcl/d;->o:Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackgroundResource(I)V

    iget-object v1, p0, Lcl/d;->q:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    invoke-virtual {v1, v0}, Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;->setCornerRadius(F)V

    iget-object v1, p0, Lcl/d;->p:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    invoke-virtual {v1, v0}, Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;->setCornerRadius(F)V

    invoke-direct {p0, p1}, Lcl/d;->setCornerRadius(I)V

    return-void
.end method

.method public abstract d()V
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    iget-boolean v0, p0, Lcl/d;->j:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    return v1

    :cond_1
    invoke-super {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "dispatchTouchEvent: touch disabled "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcl/d;->getLabel()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Edge.AbstractCocktailPanelView"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public final e()Landroid/widget/FrameLayout$LayoutParams;
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcl/d;->f(Landroid/content/Context;Z)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    sget v1, Lcl/d;->y:I

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v0}, Lcl/d;->setLpByEdgeArea(Landroid/widget/FrameLayout$LayoutParams;)V

    iget-object p0, p0, Lcl/d;->o:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {}, Lk9/a;->Z()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x3

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_0
    const/4 v2, 0x5

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :goto_0
    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public final g()V
    .locals 0

    invoke-virtual {p0}, Lcl/d;->d()V

    invoke-virtual {p0}, Lcl/d;->u()V

    return-void
.end method

.method public getAddedTimeStamp()J
    .locals 2

    iget-wide v0, p0, Lcl/d;->k:J

    return-wide v0
.end method

.method public getBlurBg()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcl/d;->t:Landroid/view/View;

    return-object p0
.end method

.method public getChangablePanelWidth()I
    .locals 0

    iget p0, p0, Lcl/d;->v:I

    return p0
.end method

.method public getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;
    .locals 0

    iget-object p0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    return-object p0
.end method

.method public getComposable()Z
    .locals 0

    iget-boolean p0, p0, Lcl/d;->x:Z

    return p0
.end method

.method public getCornerRadius()F
    .locals 0

    iget p0, p0, Lcl/d;->w:F

    return p0
.end method

.method public getIndexDrawableId()I
    .locals 0

    const p0, 0x7f0800ff

    return p0
.end method

.method public abstract getLabel()Ljava/lang/String;
.end method

.method public abstract getNameString()Ljava/lang/String;
.end method

.method public getPanelOrder()F
    .locals 0

    iget p0, p0, Lcl/d;->h:F

    return p0
.end method

.method public getPanelWidth()I
    .locals 1

    iget v0, p0, Lcl/d;->v:I

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcl/d;->l()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcl/d;->v:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lhk/j;->f(Landroid/content/Context;)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    add-int/2addr p0, v0

    goto :goto_1

    :cond_1
    :goto_0
    sget v0, Lcl/d;->y:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lhk/j;->f(Landroid/content/Context;)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    sub-int p0, v0, p0

    :goto_1
    return p0
.end method

.method public getRealTimeBlurEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcl/d;->u:Z

    return p0
.end method

.method public getSecurityPanelView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcl/d;->r:Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;

    return-object p0
.end method

.method public abstract getTitleIcon()Landroid/graphics/drawable/Drawable;
.end method

.method public abstract h()V
.end method

.method public final i()Z
    .locals 0

    iget-boolean p0, p0, Lcl/d;->m:Z

    return p0
.end method

.method public final j()Z
    .locals 0

    iget-boolean p0, p0, Lcl/d;->n:Z

    return p0
.end method

.method public final k()Z
    .locals 0

    iget-object p0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/samsung/android/cocktailbar/Cocktail;->getProviderInfo()Lcom/samsung/android/cocktailbar/CocktailProviderInfo;

    move-result-object p0

    iget-boolean p0, p0, Lcom/samsung/android/cocktailbar/CocktailProviderInfo;->labelHide:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final l()Z
    .locals 0

    iget-object p0, p0, Lcl/d;->r:Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final m(I)Z
    .locals 1

    sget v0, Lcl/d;->y:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lhk/j;->f(Landroid/content/Context;)I

    move-result p0

    sub-int/2addr v0, p0

    if-le v0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final n()V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcl/d;->setLpByEdgeArea(Landroid/widget/FrameLayout$LayoutParams;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    iget-object p0, p0, Lcl/d;->o:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {}, Lk9/a;->Z()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x3

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x5

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public o(I)Z
    .locals 5

    iget-object v0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    const/4 v1, 0x0

    const-string v2, "Edge.AbstractCocktailPanelView"

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "notifyPanelVisibilityChanged: cocktail already destroyed "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "notifyPanelVisibilityChanged: remove legacy panel "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v1

    :cond_1
    iget v3, p0, Lcl/d;->i:I

    if-ne v3, p1, :cond_2

    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "notifyPanelVisibilityChanged: visibility not changed "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " id: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "notifyPanelVisibilityChanged: id="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v3}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " vis="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcl/d;->i:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " -> "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x4

    const/4 v2, 0x1

    if-ne p1, v0, :cond_4

    iget v0, p0, Lcl/d;->i:I

    if-ne v0, v2, :cond_3

    return v1

    :cond_3
    iput p1, p0, Lcl/d;->i:I

    return v2

    :cond_4
    iget-object v3, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v3}, Lcom/samsung/android/cocktailbar/Cocktail;->getProviderInfo()Lcom/samsung/android/cocktailbar/CocktailProviderInfo;

    move-result-object v3

    iget v4, p0, Lcl/d;->i:I

    if-ne v4, v0, :cond_5

    const/4 v0, 0x2

    if-ne p1, v0, :cond_5

    move v1, v2

    :cond_5
    if-eqz v3, :cond_6

    iget-boolean v0, v3, Lcom/samsung/android/cocktailbar/CocktailProviderInfo;->permitVisibilityChanged:Z

    if-eqz v0, :cond_6

    if-nez v1, :cond_6

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhi/a;->D(Landroid/content/Context;)Lcom/samsung/android/cocktailbar/CocktailBarManager;

    move-result-object v0

    iget-object v1, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/samsung/android/cocktailbar/CocktailBarManager;->notifyCocktailVisibiltyChanged(II)V

    :cond_6
    iput p1, p0, Lcl/d;->i:I

    return v2
.end method

.method public final p()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcl/d;->m:Z

    return-void
.end method

.method public abstract q()V
.end method

.method public final r()V
    .locals 6

    iget-object v0, p0, Lcl/d;->s:Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;

    iget-object v1, p0, Lcl/d;->r:Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "removeSecurityView "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcl/d;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Edge.AbstractCocktailPanelView"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    const/16 v4, 0x8

    :try_start_0
    iget-object v5, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Lcom/samsung/android/cocktailbar/Cocktail;->isPackageSuspended()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v0, v5}, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;->setCocktail(Lcom/samsung/android/cocktailbar/Cocktail;)V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const-string v0, "Missing isPackageSuspended"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget v0, p0, Lcl/d;->v:I

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Lcl/d;->setPanelWidth(I)V

    :cond_1
    iget v0, p0, Lcl/d;->v:I

    invoke-virtual {p0, v0}, Lcl/d;->c(I)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcl/d;->p:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final s()V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeTimeoutView "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcl/d;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.AbstractCocktailPanelView"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/samsung/android/cocktailbar/Cocktail;->setPackageSuspended(Z)V

    invoke-virtual {p0}, Lcl/d;->l()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcl/d;->v:I

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Lcl/d;->setPanelWidth(I)V

    :cond_1
    iget v0, p0, Lcl/d;->v:I

    invoke-virtual {p0, v0}, Lcl/d;->c(I)V

    iget-object v0, p0, Lcl/d;->r:Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcl/d;->s:Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcl/d;->p:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setComposable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcl/d;->x:Z

    return-void
.end method

.method public setPanelOrder(F)V
    .locals 0

    iput p1, p0, Lcl/d;->h:F

    return-void
.end method

.method public setPanelVisibility(I)V
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setPanelVisible: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcl/d;->getCocktailId()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne p1, v3, :cond_0

    const-string v4, " Show panel: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Lcl/d;->o(I)Z

    goto :goto_0

    :cond_0
    if-ne p1, v2, :cond_1

    invoke-virtual {p0, v2}, Lcl/d;->o(I)Z

    const-string v4, " will be hidden: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const/4 v4, 0x4

    invoke-virtual {p0, v4}, Lcl/d;->o(I)Z

    const-string v4, " OnTransit: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_0
    const-string v1, "Edge.AbstractCocktailPanelView"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-ne p1, v3, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcl/d;->l:J

    goto :goto_1

    :cond_2
    if-ne p1, v2, :cond_5

    iget-wide v0, p0, Lcl/d;->l:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-gtz p1, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lcl/d;->getNameString()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcl/d;->l:J

    sub-long/2addr v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "EG_0014"

    invoke-static {v2, v3, p1, v0, v1}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->sendEventLogWithoutSI(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcl/d;->l:J

    :cond_5
    :goto_1
    return-void
.end method

.method public setPanelWidth(I)V
    .locals 2

    invoke-virtual {p0}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v0

    add-int/2addr v0, p1

    iget-object p0, p0, Lcl/d;->o:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setRealTimeBlurEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcl/d;->u:Z

    return-void
.end method

.method public setTouchEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcl/d;->j:Z

    return-void
.end method

.method public final t()V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object v0

    invoke-virtual {v0}, Lwk/i;->h()Lcl/d;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v1

    invoke-virtual {v0}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v0

    if-eq v1, v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Lcl/d;->getPanelWidth()I

    move-result p0

    invoke-static {p0}, Lk9/a;->p0(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final u()V
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcl/d;->k:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateAddedTimeStamp: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcl/d;->getCocktailId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " timestamp: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcl/d;->k:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Edge.AbstractCocktailPanelView"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final v(Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 0

    iput-object p1, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {p0}, Lcl/d;->d()V

    return-void
.end method

.method public final w(Landroid/widget/RemoteViews;)V
    .locals 2

    iget-object v0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/samsung/android/cocktailbar/Cocktail;->updateCocktailContentView(Landroid/widget/RemoteViews;Z)V

    invoke-virtual {p0}, Lcl/d;->d()V

    return-void
.end method

.method public final x(Landroid/widget/RemoteViews;)V
    .locals 1

    iget-object p0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/samsung/android/cocktailbar/Cocktail;->updateCocktailHelpView(Landroid/widget/RemoteViews;Z)V

    return-void
.end method

.method public abstract y(Landroid/content/res/Configuration;)V
.end method

.method public final z(Z)V
    .locals 0

    iput-boolean p1, p0, Lcl/d;->n:Z

    return-void
.end method
