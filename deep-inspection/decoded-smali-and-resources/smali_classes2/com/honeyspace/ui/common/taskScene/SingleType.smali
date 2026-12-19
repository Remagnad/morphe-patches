.class public final Lcom/honeyspace/ui/common/taskScene/SingleType;
.super Lcom/honeyspace/ui/common/taskScene/SceneType;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/taskScene/SingleType;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/SingleType;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/taskScene/SingleType;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/taskScene/SingleType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/SingleType;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskScene/SceneType;-><init>()V

    return-void
.end method


# virtual methods
.method public getFullCornerRadii(FF)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF)",
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation

    const/16 p0, 0x8

    new-array p0, p0, [F

    const/4 p2, 0x0

    aput p1, p0, p2

    const/4 p2, 0x1

    aput p1, p0, p2

    const/4 p2, 0x2

    aput p1, p0, p2

    const/4 p2, 0x3

    aput p1, p0, p2

    const/4 p2, 0x4

    aput p1, p0, p2

    const/4 p2, 0x5

    aput p1, p0, p2

    const/4 p2, 0x6

    aput p1, p0, p2

    const/4 p2, 0x7

    aput p1, p0, p2

    invoke-static {p0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getSplitRegion(Ljava/util/List;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    const-string p0, "splitBounds"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getSplitWindowBounds(Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Landroid/graphics/RectF;Z)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/RectF;",
            "Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;",
            "Landroid/graphics/RectF;",
            "Z)",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    const-string p0, "windowBound"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "sceneBoundInfo"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "windowInsets"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->splitQuarter(Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;)Ljava/util/List;

    move-result-object p0

    const/4 p1, 0x4

    new-array p1, p1, [Landroid/graphics/RectF;

    const/4 p2, 0x0

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/graphics/RectF;

    iget v3, p3, Landroid/graphics/RectF;->left:F

    iget v4, p3, Landroid/graphics/RectF;->top:F

    iget v5, p3, Landroid/graphics/RectF;->right:F

    iget v6, p3, Landroid/graphics/RectF;->bottom:F

    move v2, p4

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->insetOrExpand(Landroid/graphics/RectF;ZFFFF)Landroid/graphics/RectF;

    move-result-object v0

    aput-object v0, p1, p2

    const/4 p2, 0x1

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/graphics/RectF;

    iget v5, p3, Landroid/graphics/RectF;->right:F

    neg-float v3, v5

    iget v4, p3, Landroid/graphics/RectF;->top:F

    iget v6, p3, Landroid/graphics/RectF;->bottom:F

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->insetOrExpand(Landroid/graphics/RectF;ZFFFF)Landroid/graphics/RectF;

    move-result-object v0

    aput-object v0, p1, p2

    const/4 p2, 0x2

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/graphics/RectF;

    iget v3, p3, Landroid/graphics/RectF;->left:F

    iget v6, p3, Landroid/graphics/RectF;->bottom:F

    neg-float v4, v6

    iget v5, p3, Landroid/graphics/RectF;->right:F

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->insetOrExpand(Landroid/graphics/RectF;ZFFFF)Landroid/graphics/RectF;

    move-result-object v0

    aput-object v0, p1, p2

    const/4 p2, 0x3

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Landroid/graphics/RectF;

    iget v4, p3, Landroid/graphics/RectF;->right:F

    neg-float v2, v4

    iget v5, p3, Landroid/graphics/RectF;->bottom:F

    neg-float v3, v5

    move v1, p4

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->insetOrExpand(Landroid/graphics/RectF;ZFFFF)Landroid/graphics/RectF;

    move-result-object p0

    aput-object p0, p1, p2

    invoke-static {p1}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
