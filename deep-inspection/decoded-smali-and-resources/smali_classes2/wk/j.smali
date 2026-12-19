.class public final Lwk/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lwk/f;


# instance fields
.field public a:Z

.field public b:Lcl/d;

.field public c:I

.field public final d:Ljava/util/ArrayList;

.field public e:I

.field public final f:Ljava/util/HashMap;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lwk/j;->a:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lwk/j;->b:Lcl/d;

    iput v0, p0, Lwk/j;->c:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lwk/j;->d:Ljava/util/ArrayList;

    const/4 v0, 0x2

    iput v0, p0, Lwk/j;->e:I

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lwk/j;->f:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final a(Lcl/d;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v0

    iget-object p0, p0, Lwk/j;->f:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x4

    invoke-virtual {p1, p0}, Lcl/d;->o(I)Z

    :cond_0
    return-void
.end method

.method public final b()I
    .locals 0

    iget p0, p0, Lwk/j;->c:I

    return p0
.end method

.method public final c()Lcl/d;
    .locals 0

    iget-object p0, p0, Lwk/j;->b:Lcl/d;

    return-object p0
.end method

.method public final d(Ljava/lang/StringBuilder;I)V
    .locals 3

    iget-object v0, p0, Lwk/j;->b:Lcl/d;

    invoke-virtual {v0}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    if-eq p2, v0, :cond_1

    iget-object p2, p0, Lwk/j;->b:Lcl/d;

    const/4 v2, 0x2

    invoke-virtual {p2, v2}, Lcl/d;->setPanelVisibility(I)V

    iget-object p0, p0, Lwk/j;->b:Lcl/d;

    invoke-virtual {p0, v1}, Lcl/d;->setTouchEnabled(Z)V

    const-string p0, " -hide: "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_1
    return-void
.end method

.method public final e()V
    .locals 3

    iget-object p0, p0, Lwk/j;->d:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldl/a;

    iget-object v0, v0, Ldl/a;->a:Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_1
    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget-object v2, v2, Ldl/c;->h:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget-object v2, v2, Ldl/c;->h:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcl/d;

    invoke-virtual {v2}, Lcl/d;->n()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final f(I)V
    .locals 2

    iget v0, p0, Lwk/j;->e:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lwk/j;->e:I

    const-string v0, "setCocktailBarVisibilityState: "

    const-string v1, "Edge.CocktailBarPanelVisibilityManager"

    invoke-static {v0, p1, v1}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object p1, p0, Lwk/j;->b:Lcl/d;

    invoke-virtual {p0, p1}, Lwk/j;->h(Lcl/d;)V

    :cond_0
    return-void
.end method

.method public final g(Z)V
    .locals 0

    iput-boolean p1, p0, Lwk/j;->a:Z

    iget-object p1, p0, Lwk/j;->b:Lcl/d;

    invoke-virtual {p0, p1}, Lwk/j;->h(Lcl/d;)V

    return-void
.end method

.method public final h(Lcl/d;)V
    .locals 6

    const-string v0, "Edge.CocktailBarPanelVisibilityManager"

    if-nez p1, :cond_0

    const-string p0, "updateActivePanelView: invalid null panel"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget v1, p0, Lwk/j;->e:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    if-eqz v1, :cond_2

    iget-boolean v4, p0, Lwk/j;->a:Z

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    move v3, v2

    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "updateActivePanelView: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " vis="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " onTransit="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lwk/j;->a:Z

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v1

    if-nez v1, :cond_3

    move v1, v2

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v1

    :goto_2
    iget-object v5, p0, Lwk/j;->b:Lcl/d;

    if-nez v5, :cond_4

    iput-object p1, p0, Lwk/j;->b:Lcl/d;

    iput v1, p0, Lwk/j;->c:I

    const-string p0, " null --> "

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    invoke-virtual {p0, v4, v1}, Lwk/j;->d(Ljava/lang/StringBuilder;I)V

    if-eqz v3, :cond_5

    invoke-virtual {p0, p1, v1, v4}, Lwk/j;->i(Lcl/d;ILjava/lang/StringBuilder;)V

    goto :goto_3

    :cond_5
    iget-boolean v3, p0, Lwk/j;->a:Z

    if-eqz v3, :cond_6

    const/4 v3, 0x4

    invoke-virtual {p1, v3}, Lcl/d;->setPanelVisibility(I)V

    invoke-virtual {p1, v2}, Lcl/d;->setTouchEnabled(Z)V

    const-string v2, " -ontransit: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lwk/j;->a(Lcl/d;)V

    goto :goto_3

    :cond_6
    const/4 v3, 0x2

    invoke-virtual {p1, v3}, Lcl/d;->setPanelVisibility(I)V

    invoke-virtual {p1, v2}, Lcl/d;->setTouchEnabled(Z)V

    const-string v2, " -hide: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_3
    iput-object p1, p0, Lwk/j;->b:Lcl/d;

    iput v1, p0, Lwk/j;->c:I

    const-string p0, " current Active: "

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final i(Lcl/d;ILjava/lang/StringBuilder;)V
    .locals 2

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcl/d;->setPanelVisibility(I)V

    invoke-virtual {p1, v0}, Lcl/d;->setTouchEnabled(Z)V

    const-string v0, " +show: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lwk/j;->f:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/util/HashMap;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcl/d;

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Lcl/d;->o(I)Z

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lcl/d;->setTouchEnabled(Z)V

    invoke-virtual {p2}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object p2

    invoke-virtual {p2}, Lcom/samsung/android/cocktailbar/Cocktail;->getCocktailId()I

    move-result v0

    :goto_1
    const-string p2, " -hide: "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    return-void
.end method
