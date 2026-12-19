.class public abstract Lcl/e;
.super Lcl/f;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcl/f;-><init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 1

    invoke-super {p0, p1}, Lcl/f;->a(Lcom/samsung/android/cocktailbar/Cocktail;)V

    iget-boolean v0, p0, Lcl/f;->f:Z

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailInfo()Lcom/samsung/android/cocktailbar/CocktailInfo;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcl/e;->j(Lcom/samsung/android/cocktailbar/CocktailInfo;)V

    return-void

    :cond_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcl/f;->f:Z

    invoke-virtual {p0}, Lcl/e;->i()V

    return-void
.end method

.method public final c()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcl/f;->f:Z

    return-void
.end method

.method public final d(Lcom/samsung/android/cocktailbar/Cocktail;I)V
    .locals 0

    iget-object p0, p0, Lcl/f;->e:Lcl/g;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x2

    if-ne p2, p1, :cond_1

    invoke-interface {p0}, Lcl/g;->b()V

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    if-ne p2, p1, :cond_2

    invoke-interface {p0}, Lcl/g;->c()V

    goto :goto_0

    :cond_2
    const/4 p1, 0x4

    if-ne p2, p1, :cond_3

    invoke-interface {p0}, Lcl/g;->onResume()V

    :cond_3
    :goto_0
    return-void
.end method

.method public final e()V
    .locals 1

    invoke-super {p0}, Lcl/f;->e()V

    invoke-virtual {p0}, Lcl/e;->f()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcl/f;->b:Lcom/samsung/android/cocktailbar/Cocktail;

    return-void
.end method

.method public final f()V
    .locals 1

    iget-object v0, p0, Lcl/f;->e:Lcl/g;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcl/g;->onDestroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcl/f;->e:Lcl/g;

    :cond_0
    return-void
.end method

.method public final h(Landroid/content/res/Configuration;)V
    .locals 3

    iget-object v0, p0, Lcl/f;->e:Lcl/g;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "cocktail_position"

    invoke-static {}, Lk9/a;->J()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget-object p0, p0, Lcl/f;->e:Lcl/g;

    new-instance v1, Landroid/content/res/Configuration;

    invoke-direct {v1, p1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    invoke-interface {p0, v1, v0}, Lcl/g;->a(Landroid/content/res/Configuration;Landroid/os/Bundle;)V

    return-void
.end method

.method public final i()V
    .locals 5

    iget-object v0, p0, Lcl/f;->e:Lcl/g;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcl/f;->d:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lcl/f;->e:Lcl/g;

    invoke-interface {v1}, Lcl/g;->getView()Landroid/view/View;

    move-result-object v1

    const-string v2, "e"

    iget-object v3, p0, Lcl/f;->g:Ljava/lang/StringBuilder;

    if-nez v1, :cond_1

    const-string p0, "\nV null"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const-string v4, ", L2 LP H="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "getHeight()"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", V H="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    if-eqz v4, :cond_2

    invoke-virtual {v4, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2
    iget-object p0, p0, Lcl/f;->d:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    invoke-virtual {p0, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final j(Lcom/samsung/android/cocktailbar/CocktailInfo;)V
    .locals 3

    iget-object v0, p0, Lcl/f;->e:Lcl/g;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/samsung/android/cocktailbar/CocktailInfo;->getContentInfo()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, ", L1 LP H="

    iget-object v1, p0, Lcl/f;->g:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "getHeight()"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "e"

    if-eqz p1, :cond_1

    :try_start_0
    iget-object v2, p0, Lcl/f;->e:Lcl/g;

    invoke-interface {v2, p1}, Lcl/g;->setData(Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "\nsetData error "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    :goto_0
    iget-object p1, p0, Lcl/f;->e:Lcl/g;

    invoke-interface {p1}, Lcl/g;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    const-string p1, ", V H="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcl/f;->e:Lcl/g;

    invoke-interface {p0}, Lcl/g;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
