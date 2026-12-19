.class public final Lwa/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lmm/j;

.field public final c:Lwa/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/DeviceStatusSource;)V
    .locals 8
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwa/d;->a:Landroid/content/Context;

    new-instance v0, Lr9/b;

    const/16 v1, 0xb

    invoke-direct {v0, v1, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lwa/d;->b:Lmm/j;

    const-string v1, "window"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v2

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v1

    const-string v2, "context.getSystemService\u2026displayCutout()\n        )"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v2

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v3}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v3

    iget v4, v1, Landroid/graphics/Insets;->left:I

    sub-int/2addr v3, v4

    iget v1, v1, Landroid/graphics/Insets;->right:I

    sub-int/2addr v3, v1

    sget-object v1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x3

    const/4 v7, 0x2

    if-eqz v4, :cond_0

    move v1, v7

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v4

    if-eqz v4, :cond_1

    move v1, v6

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFlipModel()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x4

    goto :goto_0

    :cond_2
    move v1, v5

    :goto_0
    invoke-static {v1}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v1

    if-eqz v1, :cond_7

    if-eq v1, v5, :cond_6

    if-eq v1, v7, :cond_4

    if-ne v1, v6, :cond_3

    goto :goto_1

    :cond_3
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_4
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p2, v0, v5, v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    new-instance p2, Lwa/e;

    invoke-direct {p2, p1, v3, v2}, Lwa/e;-><init>(Landroid/content/Context;II)V

    goto :goto_2

    :cond_5
    new-instance p2, Lwa/b;

    invoke-direct {p2, p1, v3, v2}, Lwa/b;-><init>(Landroid/content/Context;II)V

    goto :goto_2

    :cond_6
    new-instance p2, Lwa/f;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result v0

    invoke-direct {p2, p1, v3, v2, v0}, Lwa/f;-><init>(Landroid/content/Context;IIZ)V

    goto :goto_2

    :cond_7
    :goto_1
    new-instance p2, Lwa/e;

    invoke-direct {p2, p1, v3, v2}, Lwa/e;-><init>(Landroid/content/Context;II)V

    :goto_2
    iput-object p2, p0, Lwa/d;->c:Lwa/c;

    return-void
.end method
