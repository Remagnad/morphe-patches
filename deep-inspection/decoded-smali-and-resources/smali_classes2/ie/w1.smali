.class public final Lie/w1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:Lie/y1;


# direct methods
.method public constructor <init>(Lie/y1;)V
    .locals 0

    iput-object p1, p0, Lie/w1;->e:Lie/y1;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getTaskViewCoordinate()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    float-to-int v0, v0

    iget-object p0, p0, Lie/w1;->e:Lie/y1;

    invoke-static {p0, v0}, Lie/y1;->F(Lie/y1;I)V

    neg-int v1, v0

    invoke-static {p0, v1, v1}, Lie/y1;->E(Lie/y1;II)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getTaskViewCoordinate()Landroid/graphics/RectF;

    move-result-object p1

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRect(Landroid/graphics/RectF;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070b48

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    add-int/2addr v3, v2

    invoke-virtual {p0}, Lie/f;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getTopTaskCount()I

    move-result v4

    mul-int/2addr v4, v3

    sub-int/2addr v1, v4

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    add-int/2addr v3, v2

    invoke-virtual {p0}, Lie/f;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getBottomTaskCount()I

    move-result v2

    mul-int/2addr v2, v3

    invoke-virtual {p0}, Lie/f;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v3

    iget v4, p1, Landroid/graphics/Rect;->left:I

    add-int v5, v1, v0

    add-int/2addr v0, v2

    invoke-virtual {p0, v4, v5, v4, v0}, Landroid/view/View;->setPadding(IIII)V

    iget p1, p1, Landroid/graphics/Rect;->left:I

    const-string v0, "setPadding left : "

    const-string v4, ", topPadding : "

    const-string v5, ", bottomPadding : "

    invoke-static {v0, p1, v4, v1, v5}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lie/x1;

    const/4 p1, 0x0

    invoke-direct {v7, p0, p1}, Lie/x1;-><init>(Lie/y1;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
