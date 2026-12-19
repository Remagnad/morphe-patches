.class public Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# static fields
.field public static final synthetic k:I


# instance fields
.field public e:Landroid/widget/FrameLayout;

.field public h:Landroid/view/ViewGroup;

.field public i:Lf/l;

.field public j:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->i:Lf/l;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0d003c

    invoke-virtual {p1, p2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f0a0235

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->h:Landroid/view/ViewGroup;

    const p1, 0x7f0a022e

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->e:Landroid/widget/FrameLayout;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->i:Lf/l;

    if-nez p1, :cond_0

    new-instance p1, Lf/l;

    invoke-direct {p1, p0}, Lf/l;-><init>(Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->i:Lf/l;

    :cond_0
    return-void
.end method

.method private getDefaultMarginSettingView()I
    .locals 2

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v0

    invoke-virtual {v0}, Lhk/f;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/j;->g(Landroid/content/Context;)I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lhk/j;->f(Landroid/content/Context;)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    sub-int/2addr v1, p0

    return v1
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->e:Landroid/widget/FrameLayout;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V

    return-void
.end method

.method public final b(II)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    iput p2, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    goto :goto_0

    :cond_0
    iput p2, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final c(ILcl/d;)V
    .locals 1

    invoke-virtual {p2}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->getDefaultMarginSettingView()I

    move-result p2

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcl/d;->getPanelWidth()I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/j;->g(Landroid/content/Context;)I

    move-result v0

    add-int/2addr p2, v0

    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->b(II)V

    return-void
.end method

.method public final d()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->j:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->j:Landroid/animation/ValueAnimator;

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->e:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07021d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setElevation(F)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->i:Lf/l;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeMessages(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object v1

    iget-boolean v1, v1, Lhk/a;->b:Z

    if-nez v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object v1

    iget-boolean v1, v1, Lhk/a;->c:Z

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    if-eqz v1, :cond_2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->i:Lf/l;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0xbb8

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_2
    return-void
.end method

.method public setDefaultMargin(I)V
    .locals 1

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->getDefaultMarginSettingView()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->b(II)V

    return-void
.end method

.method public setLayout(I)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->setSettingViewLayout(I)V

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->setSettingBtnLayout(I)V

    return-void
.end method

.method public setSettingBtnLayout(I)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->e:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x10

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-nez p1, :cond_0

    const/4 p1, 0x5

    goto :goto_0

    :cond_0
    const/4 p1, 0x3

    :goto_0
    or-int/2addr p1, v1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->e:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setSettingViewLayout(I)V
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const/16 v2, 0xb

    goto :goto_0

    :cond_0
    const/16 v2, 0x9

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    if-ne p1, v1, :cond_1

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->getDefaultMarginSettingView()I

    move-result p1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    goto :goto_1

    :cond_1
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailSettingView;->getDefaultMarginSettingView()I

    move-result p1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    :goto_1
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
