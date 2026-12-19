.class Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lzk/f;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->createCocktailBarGestureDetector()V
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

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$2;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private actRevolvingOnGeneral(Z)V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$2;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->a(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/y;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    xor-int/lit8 p1, p1, 0x1

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$2;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->a(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "EG_0015"

    invoke-static {v0, v1}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->sendEventLogWithoutSI(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    const-string v2, "Edge.PanelContainerController"

    if-eqz p1, :cond_2

    const-string p1, "actRevolvingOnGeneral OnRevolving - next"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$2;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->b(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object p0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {p1}, Ldl/c;->getCount()I

    move-result p1

    if-ge p1, v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object p0

    invoke-virtual {p0, v0}, Lwk/j;->g(Z)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget p1, p1, Ldl/c;->i:I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->i:Lal/b;

    invoke-virtual {v0}, Lal/b;->b()V

    iget v1, v0, Lal/b;->d:F

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, v1, p1}, Lal/b;->a(FI)V

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->c(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {p0}, Ldl/c;->j()V

    goto :goto_0

    :cond_2
    const-string p1, "actRevolvingOnGeneral OnRevolving - prev"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$2;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->b(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object p0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {p1}, Ldl/c;->getCount()I

    move-result p1

    if-ge p1, v1, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object p0

    invoke-virtual {p0, v0}, Lwk/j;->g(Z)V

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget p1, p1, Ldl/c;->i:I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->i:Lal/b;

    invoke-virtual {v0}, Lal/b;->b()V

    iget v1, v0, Lal/b;->d:F

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, v1, p1}, Lal/b;->a(FI)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget p1, p1, Ldl/c;->i:I

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->c(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {p0}, Ldl/c;->j()V

    :goto_0
    return-void
.end method


# virtual methods
.method public OnProgressRevolving(F)V
    .locals 5

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$2;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->b(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object p0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {v0}, Ldl/c;->getCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lwk/j;->g(Z)V

    goto/16 :goto_3

    :cond_0
    const/high16 v0, -0x40800000    # -1.0f

    cmpg-float v1, p1, v0

    if-gez v1, :cond_1

    :goto_0
    move p1, v0

    goto :goto_1

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->i:Lal/b;

    iget-object v1, v0, Lal/b;->g:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, v0, Lal/b;->g:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    iget-object v1, v0, Lal/b;->g:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/Animator;->removeAllListeners()V

    const/4 v1, 0x0

    iput-object v1, v0, Lal/b;->g:Landroid/animation/ValueAnimator;

    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getLayoutDirection()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget v1, v1, Ldl/c;->i:I

    int-to-float v1, v1

    add-float/2addr v1, p1

    goto :goto_2

    :cond_4
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget v1, v1, Ldl/c;->i:I

    int-to-float v1, v1

    sub-float/2addr v1, p1

    :goto_2
    invoke-virtual {v0, v1}, Lal/b;->e(F)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget v0, p1, Ldl/c;->i:I

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    invoke-virtual {p1, v3}, Ldl/c;->a(I)I

    move-result p1

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    invoke-virtual {v3, v1}, Ldl/c;->a(I)I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lwk/a;->f(Landroid/content/Context;)Lwk/j;

    move-result-object v2

    if-eq v0, p1, :cond_5

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {v3, p1}, Ldl/c;->d(I)Lcl/d;

    move-result-object p1

    invoke-virtual {v2, p1}, Lwk/j;->a(Lcl/d;)V

    :cond_5
    if-eq v0, v1, :cond_6

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {p1, v1}, Ldl/c;->d(I)Lcl/d;

    move-result-object p1

    invoke-virtual {v2, p1}, Lwk/j;->a(Lcl/d;)V

    :cond_6
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    invoke-virtual {p0}, Ldl/c;->j()V

    :goto_3
    return-void
.end method

.method public OnRevolving(Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$2;->actRevolvingOnGeneral(Z)V

    return-void
.end method

.method public OnRevolvingCanceled()V
    .locals 2

    const-string v0, "Edge.PanelContainerController"

    const-string v1, "OnRevolvingCanceled: "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController$2;->this$0:Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->b(Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;)Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;

    move-result-object p0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->i:Lal/b;

    iget v1, v0, Lal/b;->d:F

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/ui/panelcontainer/CocktailBarPanelContainer;->e:Ldl/c;

    iget p0, p0, Ldl/c;->i:I

    invoke-virtual {v0, v1, p0}, Lal/b;->a(FI)V

    return-void
.end method
