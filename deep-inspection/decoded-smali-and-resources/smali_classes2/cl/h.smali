.class public final Lcl/h;
.super Lcl/d;
.source "SourceFile"


# instance fields
.field public A:Lcl/f;

.field public B:I

.field public final C:Lcl/i;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcl/d;-><init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)V

    new-instance p1, Lcl/i;

    invoke-direct {p1}, Lcl/i;-><init>()V

    iput-object p1, p0, Lcl/h;->C:Lcl/i;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    iput p1, p0, Lcl/h;->B:I

    return-void
.end method


# virtual methods
.method public final B(Lcom/samsung/android/cocktailbar/CocktailInfo;Landroid/view/View;)V
    .locals 3

    invoke-static {p1}, Lhi/a;->I(Lcom/samsung/android/cocktailbar/CocktailInfo;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lhk/w;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    move p1, v2

    :goto_0
    if-nez p1, :cond_2

    return-void

    :cond_2
    invoke-virtual {p2, v2, v2}, Landroid/view/View;->measure(II)V

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    iput p1, p0, Lcl/d;->v:I

    invoke-virtual {p0}, Lcl/d;->l()Z

    move-result p1

    if-eqz p1, :cond_3

    return-void

    :cond_3
    iget p1, p0, Lcl/d;->v:I

    invoke-virtual {p0, p1}, Lcl/d;->setPanelWidth(I)V

    iget p1, p0, Lcl/d;->v:I

    invoke-virtual {p0, p1}, Lcl/d;->c(I)V

    invoke-virtual {p0}, Lcl/d;->t()V

    return-void
.end method

.method public final C()Z
    .locals 2

    iget-object v0, p0, Lcl/h;->A:Lcl/f;

    instance-of v1, v0, Lcl/e;

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcl/f;->b()Lcl/g;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcl/h;->A:Lcl/f;

    iget-object v1, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v0, v1}, Lcl/f;->a(Lcom/samsung/android/cocktailbar/Cocktail;)V

    iget-object v0, p0, Lcl/h;->A:Lcl/f;

    invoke-virtual {v0}, Lcl/f;->b()Lcl/g;

    move-result-object v0

    invoke-interface {v0}, Lcl/g;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailInfo()Lcom/samsung/android/cocktailbar/CocktailInfo;

    move-result-object v0

    iget-object v1, p0, Lcl/h;->A:Lcl/f;

    invoke-virtual {v1}, Lcl/f;->b()Lcl/g;

    move-result-object v1

    invoke-interface {v1}, Lcl/g;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcl/h;->B(Lcom/samsung/android/cocktailbar/CocktailInfo;Landroid/view/View;)V

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public final D()Z
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    iget-object v2, p0, Lcl/h;->C:Lcl/i;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v1}, Lcl/i;->d(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)Lcl/e;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcl/f;->b()Lcl/g;

    move-result-object v1

    if-eqz v1, :cond_1

    iput-object v0, p0, Lcl/h;->A:Lcl/f;

    invoke-virtual {v0, p0}, Lcl/f;->g(Lcl/h;)V

    iget-object v0, p0, Lcl/h;->A:Lcl/f;

    check-cast v0, Lcl/e;

    invoke-virtual {v0}, Lcl/e;->i()V

    iget-object v0, p0, Lcl/h;->A:Lcl/f;

    invoke-virtual {v0}, Lcl/f;->b()Lcl/g;

    move-result-object v0

    invoke-interface {v0}, Lcl/g;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailInfo()Lcom/samsung/android/cocktailbar/CocktailInfo;

    move-result-object v0

    iget-object v1, p0, Lcl/h;->A:Lcl/f;

    invoke-virtual {v1}, Lcl/f;->b()Lcl/g;

    move-result-object v1

    invoke-interface {v1}, Lcl/g;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcl/h;->B(Lcom/samsung/android/cocktailbar/CocktailInfo;Landroid/view/View;)V

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public final d()V
    .locals 3

    iget-object v0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, p0, Lcl/d;->x:Z

    if-nez v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Not composable cocktail : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {p0}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "h"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailInfo()Lcom/samsung/android/cocktailbar/CocktailInfo;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    invoke-virtual {p0}, Lcl/h;->C()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lcl/h;->D()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcl/h;->A:Lcl/f;

    if-nez v0, :cond_4

    new-instance v0, Lcl/m;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-direct {v0, v1, v2}, Lcl/m;-><init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)V

    iput-object v0, p0, Lcl/h;->A:Lcl/f;

    invoke-virtual {v0, p0}, Lcl/f;->g(Lcl/h;)V

    :cond_4
    iget-object v0, p0, Lcl/h;->A:Lcl/f;

    iget-object v1, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v0, v1}, Lcl/f;->a(Lcom/samsung/android/cocktailbar/Cocktail;)V

    invoke-virtual {p0}, Lcl/d;->A()V

    return-void

    :cond_5
    :goto_0
    invoke-virtual {p0}, Lcl/d;->A()V

    return-void
.end method

.method public getLabel()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-static {v0, p0}, Lhi/a;->v(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNameString()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-static {p0}, Lhi/a;->H(Lcom/samsung/android/cocktailbar/Cocktail;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTitleIcon()Landroid/graphics/drawable/Drawable;
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-static {v0, p0}, Lhi/a;->t(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public final h()V
    .locals 3

    iget-object v0, p0, Lcl/h;->A:Lcl/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcl/f;->c()V

    :cond_0
    invoke-virtual {p0}, Lcl/h;->d()V

    iget-object v0, p0, Lcl/d;->r:Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d010a

    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;->j:Lel/e;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;->i:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/ui/view/SecurityPanelView;->setCocktail(Lcom/samsung/android/cocktailbar/Cocktail;)V

    iget-object p0, p0, Lcl/d;->s:Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {v0, v2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;->j:Lel/e;

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;->i:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/ui/view/TimeoutPanelView;->setCocktail(Lcom/samsung/android/cocktailbar/Cocktail;)V

    return-void
.end method

.method public final o(I)Z
    .locals 2

    invoke-super {p0, p1}, Lcl/d;->o(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcl/h;->A:Lcl/f;

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v1, p0, Lcl/d;->e:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-virtual {v0, v1, p1}, Lcl/f;->d(Lcom/samsung/android/cocktailbar/Cocktail;I)V

    iget-object v0, p0, Lcl/h;->A:Lcl/f;

    instance-of v0, v0, Lcl/e;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_1
    return v1
.end method

.method public final q()V
    .locals 1

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcl/d;->p:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v0, p0, Lcl/h;->A:Lcl/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcl/f;->f()V

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Landroid/view/View;->measure(II)V

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final y(Landroid/content/res/Configuration;)V
    .locals 2

    iget-object v0, p0, Lcl/h;->A:Lcl/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcl/f;->h(Landroid/content/res/Configuration;)V

    :cond_0
    iget v0, p0, Lcl/h;->B:I

    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    if-eq v0, v1, :cond_2

    sget-boolean v0, Lxj/a;->i:Z

    if-eqz v0, :cond_1

    invoke-static {p1}, Lhk/y;->k(Landroid/content/res/Configuration;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcl/h;->h()V

    goto :goto_0

    :cond_1
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    invoke-virtual {p0}, Lcl/h;->h()V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcl/h;->h()V

    iget-boolean v0, p0, Lcl/d;->n:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "keyguard"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcl/d;->a()V

    :cond_3
    :goto_0
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    iput p1, p0, Lcl/h;->B:I

    return-void
.end method
