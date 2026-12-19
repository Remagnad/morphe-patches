.class public final Lff/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Z

.field public final c:Lcom/honeyspace/ui/common/util/TaskbarUtil;

.field public final d:Lmm/j;

.field public final e:Landroid/graphics/Insets;

.field public final f:I

.field public final g:I

.field public final h:Z

.field public final i:Lff/a;

.field public final j:I

.field public final k:Lmm/j;

.field public final l:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZLcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 6
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lff/d;->a:Landroid/content/Context;

    iput-boolean p2, p0, Lff/d;->b:Z

    iput-object p3, p0, Lff/d;->c:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    new-instance p2, Lff/c;

    const/4 p3, 0x1

    invoke-direct {p2, p0, p3}, Lff/c;-><init>(Lff/d;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lff/d;->d:Lmm/j;

    invoke-virtual {p0}, Lff/d;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p2

    iput-object p2, p0, Lff/d;->e:Landroid/graphics/Insets;

    invoke-virtual {p0}, Lff/d;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Point;->y:I

    iput p2, p0, Lff/d;->f:I

    invoke-virtual {p0}, Lff/d;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->x:I

    iput v0, p0, Lff/d;->g:I

    invoke-virtual {p0}, Lff/d;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result v1

    iput-boolean v1, p0, Lff/d;->h:Z

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v1, p3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    sget-object v3, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v4

    const/4 v5, 0x2

    if-eqz v4, :cond_1

    new-instance p3, Lff/a;

    invoke-direct {p3, v0, p1, p2, v5}, Lff/a;-><init>(ILandroid/content/Context;II)V

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v3

    if-eqz v3, :cond_2

    if-eqz v1, :cond_2

    new-instance p3, Lff/a;

    invoke-direct {p3, v0, p1, p2, v2}, Lff/a;-><init>(ILandroid/content/Context;II)V

    goto :goto_1

    :cond_2
    new-instance v1, Lff/a;

    invoke-direct {v1, v0, p1, p2, p3}, Lff/a;-><init>(ILandroid/content/Context;II)V

    move-object p3, v1

    :goto_1
    iput-object p3, p0, Lff/d;->i:Lff/a;

    invoke-virtual {p0}, Lff/d;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->left:I

    invoke-virtual {p0}, Lff/d;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Insets;->right:I

    invoke-static {p1, p2}, Ljava/lang/Integer;->max(II)I

    move-result p1

    iput p1, p0, Lff/d;->j:I

    new-instance p1, Lff/c;

    invoke-direct {p1, p0, v5}, Lff/c;-><init>(Lff/d;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lff/d;->k:Lmm/j;

    new-instance p1, Lff/c;

    invoke-direct {p1, p0, v2}, Lff/c;-><init>(Lff/d;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lff/d;->l:Lmm/j;

    return-void
.end method


# virtual methods
.method public final a()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lff/d;->d:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method
