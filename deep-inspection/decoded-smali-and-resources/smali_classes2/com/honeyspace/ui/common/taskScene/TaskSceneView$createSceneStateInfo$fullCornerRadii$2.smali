.class final Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->createSceneStateInfo(Ljava/util/List;Landroid/graphics/RectF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/PointF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;FLum/a;Lmm/f;Lmm/f;Lcom/honeyspace/ui/common/taskScene/SceneType;Ljava/util/List;Ljava/util/List;Z)Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic $deviceRadius:F

.field final synthetic $thumbnailData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneData;",
            ">;F)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$2;->$thumbnailData:Ljava/util/List;

    iput p2, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$2;->$deviceRadius:F

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$2;->invoke()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final invoke()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$2;->$thumbnailData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$2;->$deviceRadius:F

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_1

    const/16 v4, 0x8

    new-array v5, v4, [F

    move v6, v2

    :goto_1
    if-ge v6, v4, :cond_0

    aput p0, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method
