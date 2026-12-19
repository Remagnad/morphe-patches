.class public abstract Lcom/honeyspace/ui/common/taskScene/SceneType;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/taskScene/SceneType$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/taskScene/SceneType$Companion;

.field public static final LEFT_BOTTOM:I = 0x2

.field public static final LEFT_TOP:I = 0x0

.field public static final RIGHT_BOTTOM:I = 0x3

.field public static final RIGHT_TOP:I = 0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/SceneType$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskScene/SceneType$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskScene/SceneType;->Companion:Lcom/honeyspace/ui/common/taskScene/SceneType$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getFullCornerRadii(FF)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF)",
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation
.end method

.method public getSceneBackgroundColor(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string p0, "taskColor"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "freeform"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public abstract getSplitRegion(Ljava/util/List;)Ljava/util/List;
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

    const/4 v6, 0x0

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

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->insetOrExpand(Landroid/graphics/RectF;ZFFFF)Landroid/graphics/RectF;

    move-result-object v0

    aput-object v0, p1, p2

    const/4 p2, 0x2

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/graphics/RectF;

    iget v3, p3, Landroid/graphics/RectF;->left:F

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget v6, p3, Landroid/graphics/RectF;->bottom:F

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->insetOrExpand(Landroid/graphics/RectF;ZFFFF)Landroid/graphics/RectF;

    move-result-object v0

    aput-object v0, p1, p2

    const/4 p2, 0x3

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Landroid/graphics/RectF;

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget v4, p3, Landroid/graphics/RectF;->right:F

    iget v5, p3, Landroid/graphics/RectF;->bottom:F

    move v1, p4

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->insetOrExpand(Landroid/graphics/RectF;ZFFFF)Landroid/graphics/RectF;

    move-result-object p0

    aput-object p0, p1, p2

    invoke-static {p1}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
