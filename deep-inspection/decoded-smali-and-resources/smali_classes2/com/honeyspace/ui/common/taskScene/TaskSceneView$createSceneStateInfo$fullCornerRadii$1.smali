.class final Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$1;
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
.field final synthetic $mwRadius:Lmm/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/f;"
        }
    .end annotation
.end field

.field final synthetic $sceneType:Lcom/honeyspace/ui/common/taskScene/SceneType;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskScene/SceneType;Lmm/f;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/taskScene/SceneType;",
            "Lmm/f;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$1;->$sceneType:Lcom/honeyspace/ui/common/taskScene/SceneType;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$1;->$mwRadius:Lmm/f;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$1;->invoke()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final invoke()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$1;->$sceneType:Lcom/honeyspace/ui/common/taskScene/SceneType;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$1;->$mwRadius:Lmm/f;

    .line 3
    iget-object v1, v1, Lmm/f;->e:Ljava/lang/Object;

    .line 4
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$1;->$mwRadius:Lmm/f;

    .line 5
    iget-object p0, p0, Lmm/f;->h:Ljava/lang/Object;

    .line 6
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/honeyspace/ui/common/taskScene/SceneType;->getFullCornerRadii(FF)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
