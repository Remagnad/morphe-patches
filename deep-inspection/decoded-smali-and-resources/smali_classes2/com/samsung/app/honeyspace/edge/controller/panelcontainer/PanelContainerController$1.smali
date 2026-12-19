.class Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lwk/h;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->initOnUpdateListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAddItem(Lcl/d;)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->b(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->i:Lal/b;

    invoke-virtual {v1}, Lal/b;->b()V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {v1}, Ldl/c;->b()Lcl/d;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v0, v1, p1}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->a(Lcl/d;Lcl/d;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v1, p1}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->a(Lcl/d;Lcl/d;)V

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->updateActivatePanelView()V

    return-void
.end method

.method public onDataSetChanged()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->b(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->setAdapter(Ldl/c;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->updateActivatePanelView()V

    return-void
.end method

.method public onRemoveItem(Lcl/d;)Z
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->b(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->i:Lal/b;

    invoke-virtual {v1}, Lal/b;->b()V

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->getCurrentPanelView()Lcl/d;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget v3, v2, Ldl/c;->i:I

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ldl/c;->a(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ldl/c;->g(I)Lcl/d;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v0, v2}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->addView(Landroid/view/View;)V

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_0

    invoke-virtual {v3, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    iget-object v3, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget-object v3, v3, Ldl/c;->h:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationY(F)V

    :cond_1
    iget-object v3, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {v3, v2}, Ldl/c;->f(Lcl/d;)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->c(I)V

    iget-object v3, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget v3, v3, Ldl/c;->i:I

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Lal/b;->e(F)V

    const-string v1, "prevPanel"

    invoke-virtual {v0, v1, v2, p1}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->b(Ljava/lang/String;Lcl/d;Lcl/d;)V

    goto :goto_0

    :cond_2
    const-string v3, "curPanel"

    invoke-virtual {v0, v3, v2, p1}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->b(Ljava/lang/String;Lcl/d;Lcl/d;)V

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object p1, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {p1, v2}, Ldl/c;->f(Lcl/d;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->c(I)V

    iget-object p1, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget p1, p1, Ldl/c;->i:I

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Lal/b;->e(F)V

    :goto_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->updateActivatePanelView()V

    const/4 p0, 0x0

    return p0
.end method

.method public onShowItem(Lcl/d;)V
    .locals 6

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->b(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object v0

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->i:Lal/b;

    invoke-virtual {v1}, Lal/b;->b()V

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {v2, p1}, Ldl/c;->f(Lcl/d;)I

    move-result v2

    const-string v3, "Edge.CocktailBarPanelContainer"

    if-gez v2, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onShowItem : invalid panel index "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    iget-object v4, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget v4, v4, Ldl/c;->i:I

    if-eq v4, v2, :cond_1

    int-to-float v5, v4

    invoke-virtual {v1, v5}, Lal/b;->e(F)V

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->addView(Landroid/view/View;)V

    :cond_2
    iget-object v5, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {v5, p1}, Ldl/c;->f(Lcl/d;)I

    move-result v5

    invoke-virtual {v0, v5}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->c(I)V

    iget-object v5, v0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget v5, v5, Ldl/c;->i:I

    int-to-float v5, v5

    invoke-virtual {v1, v5}, Lal/b;->e(F)V

    sget-boolean v1, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->j:Z

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "onShowItem : "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcl/d;->getLabel()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", currIndex : "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", showPanelIndex : "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", equal : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->updateActivatePanelView()V

    return-void
.end method
