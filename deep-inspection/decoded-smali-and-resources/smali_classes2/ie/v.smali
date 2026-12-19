.class public final Lie/v;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:Lie/x;


# direct methods
.method public constructor <init>(Lie/x;)V
    .locals 0

    iput-object p1, p0, Lie/v;->e:Lie/x;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getTaskViewCoordinate()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getGridExtraGap()F

    move-result p1

    iget-object p0, p0, Lie/v;->e:Lie/x;

    invoke-virtual {p0}, Lie/f;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v3

    const/4 v4, 0x1

    const v5, 0x7f0900db

    invoke-virtual {v2, v5, v3, v4}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v2

    float-to-int v2, v2

    int-to-float v2, v2

    add-float/2addr v2, p1

    iget p1, v1, Landroid/graphics/RectF;->top:F

    float-to-int p1, p1

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v3, v1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v3, v2

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    add-float/2addr v1, v3

    sub-float/2addr v0, v1

    float-to-int v0, v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1, v1, v0}, Landroid/view/View;->setPadding(IIII)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lie/w;

    const/4 p1, 0x0

    invoke-direct {v5, p0, p1}, Lie/w;-><init>(Lie/x;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
