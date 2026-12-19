.class public final Lcom/honeyspace/ui/common/taskScene/HorizontalType;
.super Lcom/honeyspace/ui/common/taskScene/SceneType;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/taskScene/HorizontalType;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/HorizontalType;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/taskScene/HorizontalType;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/taskScene/HorizontalType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/HorizontalType;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskScene/SceneType;-><init>()V

    return-void
.end method


# virtual methods
.method public getFullCornerRadii(FF)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF)",
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation

    const/4 p0, 0x2

    new-array v0, p0, [[F

    const/16 v1, 0x8

    new-array v2, v1, [F

    const/4 v3, 0x0

    aput p1, v2, v3

    const/4 v4, 0x1

    aput p1, v2, v4

    aput p2, v2, p0

    const/4 v5, 0x3

    aput p2, v2, v5

    const/4 v6, 0x4

    aput p2, v2, v6

    const/4 v7, 0x5

    aput p2, v2, v7

    const/4 v8, 0x6

    aput p1, v2, v8

    const/4 v9, 0x7

    aput p1, v2, v9

    aput-object v2, v0, v3

    new-array v1, v1, [F

    aput p2, v1, v3

    aput p2, v1, v4

    aput p1, v1, p0

    aput p1, v1, v5

    aput p1, v1, v6

    aput p1, v1, v7

    aput p2, v1, v8

    aput p2, v1, v9

    aput-object v1, v0, v4

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getSplitRegion(Ljava/util/List;)Ljava/util/List;
    .locals 2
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

    const/4 p0, 0x2

    new-array p0, p0, [Landroid/graphics/RectF;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/RectF;

    aput-object v1, p0, v0

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/RectF;

    aput-object p1, p0, v0

    invoke-static {p0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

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

    const/4 v5, 0x0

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

    const/4 v3, 0x0

    iget v4, p3, Landroid/graphics/RectF;->top:F

    iget v5, p3, Landroid/graphics/RectF;->right:F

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

    const/4 v5, 0x0

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->insetOrExpand(Landroid/graphics/RectF;ZFFFF)Landroid/graphics/RectF;

    move-result-object v0

    aput-object v0, p1, p2

    const/4 p2, 0x3

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Landroid/graphics/RectF;

    const/4 v2, 0x0

    iget v5, p3, Landroid/graphics/RectF;->bottom:F

    neg-float v3, v5

    iget v4, p3, Landroid/graphics/RectF;->right:F

    move v1, p4

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->insetOrExpand(Landroid/graphics/RectF;ZFFFF)Landroid/graphics/RectF;

    move-result-object p0

    aput-object p0, p1, p2

    invoke-static {p1}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
