.class public Lcom/honeyspace/ui/common/taskScene/TaskSceneView;
.super Landroid/view/View;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion;
    }
.end annotation


# static fields
.field private static final COLOR_FILTER:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneView;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public static final Companion:Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion;

.field public static final ROTATION_360:I = 0x4


# instance fields
.field private final appearance:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final backgroundPaints:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Paint;",
            ">;"
        }
    .end annotation
.end field

.field private colorFilter:F

.field private drawingRatio:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final foregroundPaints:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Paint;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySharedData$delegate:Lmm/d;

.field private final isCoverLauncherTask:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final isRealSnapshot:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private isRunning:Z

.field private final rotateMatrix:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Matrix;",
            ">;"
        }
    .end annotation
.end field

.field private sceneStateInfo:Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

.field private splitBounds:Lcom/honeyspace/ui/common/util/SplitBounds;

.field private stagePaints:Landroid/graphics/Paint;

.field private final styler$delegate:Lmm/d;

.field private final tag:Ljava/lang/String;

.field private final tasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/systemui/shared/recents/model/Task;",
            ">;"
        }
    .end annotation
.end field

.field private viewScaleEffect:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->Companion:Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion;

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion$COLOR_FILTER$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion$COLOR_FILTER$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->COLOR_FILTER:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 20

    move-object/from16 v0, p0

    .line 1
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-string v1, "TaskSceneView"

    .line 2
    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tag:Ljava/lang/String;

    .line 3
    new-instance v1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    move-object v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x7fff

    const/16 v19, 0x0

    invoke-direct/range {v2 .. v19}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFFILkotlin/jvm/internal/f;)V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->sceneStateInfo:Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    .line 4
    new-instance v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$drawingRatio$1;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$drawingRatio$1;-><init>(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->drawingRatio:Lum/a;

    .line 5
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRealSnapshot:Ljava/util/List;

    .line 6
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->foregroundPaints:Ljava/util/List;

    .line 7
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->backgroundPaints:Ljava/util/List;

    .line 8
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->rotateMatrix:Ljava/util/List;

    .line 9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->appearance:Ljava/util/List;

    .line 10
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tasks:Ljava/util/List;

    .line 11
    new-instance v1, Lcom/honeyspace/ui/common/util/SplitBounds;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v4}, Lcom/honeyspace/ui/common/util/SplitBounds;-><init>(IILkotlin/jvm/internal/f;)V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->splitBounds:Lcom/honeyspace/ui/common/util/SplitBounds;

    .line 12
    iput-boolean v3, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRunning:Z

    .line 13
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isCoverLauncherTask:Ljava/util/List;

    .line 14
    sget-object v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$viewScaleEffect$1;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/TaskSceneView$viewScaleEffect$1;

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->viewScaleEffect:Lum/a;

    .line 15
    new-instance v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$honeySharedData$2;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$honeySharedData$2;-><init>(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->honeySharedData$delegate:Lmm/d;

    .line 16
    new-instance v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$styler$2;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$styler$2;-><init>(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->styler$delegate:Lmm/d;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 20

    move-object/from16 v0, p0

    .line 17
    invoke-direct/range {p0 .. p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string v1, "TaskSceneView"

    .line 18
    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tag:Ljava/lang/String;

    .line 19
    new-instance v1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    move-object v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x7fff

    const/16 v19, 0x0

    invoke-direct/range {v2 .. v19}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFFILkotlin/jvm/internal/f;)V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->sceneStateInfo:Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    .line 20
    new-instance v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$drawingRatio$1;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$drawingRatio$1;-><init>(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->drawingRatio:Lum/a;

    .line 21
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRealSnapshot:Ljava/util/List;

    .line 22
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->foregroundPaints:Ljava/util/List;

    .line 23
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->backgroundPaints:Ljava/util/List;

    .line 24
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->rotateMatrix:Ljava/util/List;

    .line 25
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->appearance:Ljava/util/List;

    .line 26
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tasks:Ljava/util/List;

    .line 27
    new-instance v1, Lcom/honeyspace/ui/common/util/SplitBounds;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v4}, Lcom/honeyspace/ui/common/util/SplitBounds;-><init>(IILkotlin/jvm/internal/f;)V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->splitBounds:Lcom/honeyspace/ui/common/util/SplitBounds;

    .line 28
    iput-boolean v3, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRunning:Z

    .line 29
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isCoverLauncherTask:Ljava/util/List;

    .line 30
    sget-object v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$viewScaleEffect$1;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/TaskSceneView$viewScaleEffect$1;

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->viewScaleEffect:Lum/a;

    .line 31
    new-instance v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$honeySharedData$2;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$honeySharedData$2;-><init>(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->honeySharedData$delegate:Lmm/d;

    .line 32
    new-instance v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$styler$2;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$styler$2;-><init>(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->styler$delegate:Lmm/d;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 20

    move-object/from16 v0, p0

    .line 33
    invoke-direct/range {p0 .. p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string v1, "TaskSceneView"

    .line 34
    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tag:Ljava/lang/String;

    .line 35
    new-instance v1, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    move-object v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x7fff

    const/16 v19, 0x0

    invoke-direct/range {v2 .. v19}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFFILkotlin/jvm/internal/f;)V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->sceneStateInfo:Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    .line 36
    new-instance v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$drawingRatio$1;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$drawingRatio$1;-><init>(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->drawingRatio:Lum/a;

    .line 37
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRealSnapshot:Ljava/util/List;

    .line 38
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->foregroundPaints:Ljava/util/List;

    .line 39
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->backgroundPaints:Ljava/util/List;

    .line 40
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->rotateMatrix:Ljava/util/List;

    .line 41
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->appearance:Ljava/util/List;

    .line 42
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tasks:Ljava/util/List;

    .line 43
    new-instance v1, Lcom/honeyspace/ui/common/util/SplitBounds;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v4}, Lcom/honeyspace/ui/common/util/SplitBounds;-><init>(IILkotlin/jvm/internal/f;)V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->splitBounds:Lcom/honeyspace/ui/common/util/SplitBounds;

    .line 44
    iput-boolean v3, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRunning:Z

    .line 45
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isCoverLauncherTask:Ljava/util/List;

    .line 46
    sget-object v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$viewScaleEffect$1;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/TaskSceneView$viewScaleEffect$1;

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->viewScaleEffect:Lum/a;

    .line 47
    new-instance v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$honeySharedData$2;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$honeySharedData$2;-><init>(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->honeySharedData$delegate:Lmm/d;

    .line 48
    new-instance v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$styler$2;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$styler$2;-><init>(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->styler$delegate:Lmm/d;

    return-void
.end method

.method public static final synthetic access$getCOLOR_FILTER$cp()Landroid/util/Property;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->COLOR_FILTER:Landroid/util/Property;

    return-object v0
.end method

.method private final createSceneStateInfo(Ljava/util/List;Landroid/graphics/RectF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/PointF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;FLum/a;Lmm/f;Lmm/f;Lcom/honeyspace/ui/common/taskScene/SceneType;Ljava/util/List;Ljava/util/List;Z)Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;
    .locals 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneData;",
            ">;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            "I",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/PointF;",
            "Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;",
            "F",
            "Lum/a;",
            "Lmm/f;",
            "Lmm/f;",
            "Lcom/honeyspace/ui/common/taskScene/SceneType;",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/ui/common/taskScene/FitType;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;Z)",
            "Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    move-object/from16 v4, p8

    move-object/from16 v12, p12

    move-object/from16 v8, p13

    move/from16 v5, p16

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getThumbnail(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    invoke-static/range {p4 .. p4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isOrthogonal(I)Z

    move-result v7

    invoke-static {v6, v7}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getBitmapSize(Ljava/util/List;Z)Ljava/util/List;

    move-result-object v7

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    invoke-static {v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->hasStage(Ljava/util/List;)Z

    move-result v6

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "hasStage = "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v13}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v6, v4, v8, v1, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFullSceneBoundInfo(ZLcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Lcom/honeyspace/ui/common/taskScene/SceneType;Landroid/graphics/RectF;Landroid/graphics/RectF;)Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    move-result-object v15

    invoke-static {v6, v4, v8, v1, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getShrinkSceneBoundInfo(ZLcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Lcom/honeyspace/ui/common/taskScene/SceneType;Landroid/graphics/RectF;Landroid/graphics/RectF;)Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    move-result-object v4

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getInsets(Ljava/util/List;)Ljava/util/List;

    move-result-object v13

    invoke-static {v13, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->rotate(Ljava/util/List;I)Ljava/util/List;

    move-result-object v13

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getScale(Ljava/util/List;)Ljava/util/List;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scale(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v13

    invoke-static {v7, v13}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v14

    invoke-static/range {p2 .. p3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v13

    invoke-static {v13, v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->splitQuarter(Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;)Ljava/util/List;

    move-result-object v13

    invoke-static {v1, v15}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->splitQuarter(Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;)Ljava/util/List;

    move-result-object v12

    move-object/from16 p8, v4

    const/4 v4, 0x3

    move-object/from16 v16, v15

    const/4 v15, 0x1

    if-eq v3, v15, :cond_1

    if-eq v3, v4, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v5, v3, v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFirst(ZLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    goto :goto_0

    :cond_1
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v5, v3, v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFirst(ZLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    :goto_0
    invoke-virtual {v8, v13}, Lcom/honeyspace/ui/common/taskScene/SceneType;->getSplitRegion(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-static {v4, v11}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaleSize(Ljava/util/List;Landroid/graphics/PointF;)Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    move-object/from16 v5, p14

    invoke-static {v14, v4, v5, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneViewKt;->getSrcShrinkCropBounds(Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Ljava/util/List;

    move-result-object v4

    move-object v15, v13

    move-object v13, v7

    move-object/from16 p4, v4

    move-object v4, v14

    move-object v14, v15

    move-object/from16 v33, v15

    move-object/from16 v20, v16

    move-object v15, v12

    move/from16 v16, v6

    move-object/from16 v17, p13

    move-object/from16 v18, p14

    move/from16 v19, v3

    invoke-static/range {v13 .. v19}, Lcom/honeyspace/ui/common/taskScene/TaskSceneViewKt;->getSrcFullCropBounds(Ljava/util/List;Ljava/util/List;Ljava/util/List;ZLcom/honeyspace/ui/common/taskScene/SceneType;Ljava/util/List;I)Ljava/util/List;

    move-result-object v22

    invoke-virtual {v0, v4, v1, v10}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getDestShrinkCropBoundsCompareRatio(Ljava/util/List;Landroid/graphics/RectF;Landroid/graphics/RectF;)Ljava/util/List;

    move-result-object v13

    move-object/from16 v3, p5

    move-object/from16 v15, p4

    move-object/from16 v14, p8

    move-object v4, v14

    move-object/from16 v5, p13

    move/from16 p4, v6

    move-object v6, v13

    move-object v13, v7

    move-object/from16 v7, p14

    move-object/from16 v16, v15

    move-object v15, v8

    move-object/from16 v8, p15

    invoke-static/range {v3 .. v8}, Lcom/honeyspace/ui/common/taskScene/TaskSceneViewKt;->getDestShrinkCropBounds(Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Lcom/honeyspace/ui/common/taskScene/SceneType;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v23

    invoke-virtual {v0, v1, v2, v9, v11}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getShrinkSceneBound(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object v11

    invoke-virtual {v0, v13, v10, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getDestFullCropBoundsCompareRatio(Ljava/util/List;Landroid/graphics/RectF;Landroid/graphics/RectF;)Ljava/util/List;

    move-result-object v4

    move-object/from16 v0, p5

    move-object v1, v11

    move-object v2, v14

    move-object/from16 v3, v20

    move/from16 v5, p4

    move-object/from16 v6, p13

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/ui/common/taskScene/TaskSceneViewKt;->getDestFullCropBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Ljava/util/List;ZLcom/honeyspace/ui/common/taskScene/SceneType;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v24

    invoke-static {v9, v14}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->splitQuarter(Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v15, v0}, Lcom/honeyspace/ui/common/taskScene/SceneType;->getSplitRegion(Ljava/util/List;)Ljava/util/List;

    move-result-object v18

    move/from16 v6, p4

    move-object/from16 v0, v33

    invoke-static {v6, v0, v12, v15}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getLaunchDestBounds(ZLjava/util/List;Ljava/util/List;Lcom/honeyspace/ui/common/taskScene/SceneType;)Ljava/util/List;

    move-result-object v19

    move-object/from16 v7, v16

    invoke-static {v13, v7}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getLaunchClipInsets(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v8

    invoke-static {v9, v14}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->splitQuarter(Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v15, v0}, Lcom/honeyspace/ui/common/taskScene/SceneType;->getSplitRegion(Ljava/util/List;)Ljava/util/List;

    move-result-object v25

    move-object/from16 v0, p5

    move v4, v6

    move-object/from16 v5, p13

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneViewKt;->getDestFullBgCropBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;ZLcom/honeyspace/ui/common/taskScene/SceneType;)Ljava/util/List;

    move-result-object v26

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    invoke-static {v6, v9, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFirst(ZLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v27, v0

    check-cast v27, Landroid/graphics/RectF;

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$1;

    move-object/from16 v1, p11

    invoke-direct {v0, v15, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$1;-><init>(Lcom/honeyspace/ui/common/taskScene/SceneType;Lmm/f;)V

    new-instance v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$2;

    move-object/from16 v2, p1

    move/from16 v3, p9

    invoke-direct {v1, v2, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$createSceneStateInfo$fullCornerRadii$2;-><init>(Ljava/util/List;F)V

    invoke-static {v6, v0, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->ifElse(ZLum/a;Lum/a;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v29, v0

    check-cast v29, Ljava/util/List;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/RectF;

    invoke-virtual {v1, v2, v2}, Landroid/graphics/RectF;->inset(FF)V

    goto :goto_1

    :cond_2
    invoke-interface/range {v25 .. v25}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/RectF;

    invoke-virtual {v1, v2, v2}, Landroid/graphics/RectF;->inset(FF)V

    goto :goto_2

    :cond_3
    move-object/from16 v0, p12

    iget-object v1, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v31

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v32

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    move-object/from16 v17, v0

    move-object/from16 v20, v8

    move-object/from16 v21, v7

    move-object/from16 v28, p10

    move/from16 v30, p9

    invoke-direct/range {v17 .. v32}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFF)V

    return-object v0
.end method

.method private final getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->honeySharedData$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method private final isNewDex()Z
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    const-string v0, "IsNewDex"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method


# virtual methods
.method public final bind(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;ZLjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/android/systemui/shared/recents/model/Task;",
            ">;",
            "Lcom/honeyspace/ui/common/util/SplitBounds;",
            "Z",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "tasks"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "splitBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "isCoverLauncherTask"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tasks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->splitBounds:Lcom/honeyspace/ui/common/util/SplitBounds;

    iput-boolean p3, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRunning:Z

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isCoverLauncherTask:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    invoke-interface {p0, p4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public final clearPaints()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->foregroundPaints:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->backgroundPaints:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->stagePaints:Landroid/graphics/Paint;

    return-void
.end method

.method public final getAppearance()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->appearance:Ljava/util/List;

    return-object p0
.end method

.method public getBackgroundPaintColor(Ljava/util/List;ZZ)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;ZZ)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "windowingModes"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tasks:Ljava/util/List;

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneViewKt;->access$getColorBackground(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v1, "resources"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v0, p2, p0, p3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneViewKt;->backgroundColor(Ljava/util/List;Ljava/util/List;ZLandroid/content/res/Resources;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getBackgroundPaints()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Paint;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->backgroundPaints:Ljava/util/List;

    return-object p0
.end method

.method public getColorFilter()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->colorFilter:F

    return p0
.end method

.method public getDestFullCropBoundsCompareRatio(Ljava/util/List;Landroid/graphics/RectF;Landroid/graphics/RectF;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    const-string p0, "thumbnailSize"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "shrinkSceneSize"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "windowBound"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-static {p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Landroid/graphics/RectF;)F

    move-result p1

    invoke-static {p3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Landroid/graphics/RectF;)F

    move-result p2

    div-float/2addr p1, p2

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Ljava/util/List;F)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getDestShrinkCropBoundsCompareRatio(Ljava/util/List;Landroid/graphics/RectF;Landroid/graphics/RectF;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    const-string p0, "availThumbnailBounds"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "windowBound"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "shrinkSceneSize"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getDrawingRatio()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->drawingRatio:Lum/a;

    return-object p0
.end method

.method public final getForegroundPaints()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Paint;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->foregroundPaints:Ljava/util/List;

    return-object p0
.end method

.method public getProgressRange(Landroid/graphics/PointF;Landroid/graphics/RectF;)Lmm/f;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/RectF;",
            ")",
            "Lmm/f;"
        }
    .end annotation

    const-string p0, "sceneFullyScale"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "sceneCoordinate"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    iget p2, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    div-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    new-instance p2, Lmm/f;

    invoke-direct {p2, p0, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p2
.end method

.method public getRecentStyleData()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    return-object p0
.end method

.method public final getRecoverMatrix(Landroid/graphics/PointF;)Landroid/graphics/Matrix;
    .locals 2

    const-string p0, "<this>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Landroid/graphics/Matrix;

    invoke-direct {p0}, Landroid/graphics/Matrix;-><init>()V

    const/4 v0, 0x1

    int-to-float v0, v0

    iget v1, p1, Landroid/graphics/PointF;->x:F

    div-float v1, v0, v1

    iget p1, p1, Landroid/graphics/PointF;->y:F

    div-float/2addr v0, p1

    invoke-virtual {p0, v1, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    return-object p0
.end method

.method public final getRotateMatrix()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Matrix;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->rotateMatrix:Ljava/util/List;

    return-object p0
.end method

.method public final getSceneStateInfo()Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->sceneStateInfo:Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    return-object p0
.end method

.method public final getSceneType(Ljava/util/List;Lcom/honeyspace/ui/common/util/PercentRatio;ZI)Lcom/honeyspace/ui/common/taskScene/SceneType;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/honeyspace/ui/common/util/PercentRatio;",
            "ZI)",
            "Lcom/honeyspace/ui/common/taskScene/SceneType;"
        }
    .end annotation

    const-string v0, "windowingModes"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dividerRatio"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "windowingMode = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    const/4 p1, 0x1

    if-eq p0, p1, :cond_7

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    if-nez p3, :cond_0

    const/16 p0, 0x20

    invoke-static {p4, p0}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/honeyspace/ui/common/taskScene/LeftType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/LeftType;

    goto :goto_2

    :cond_0
    if-eqz p3, :cond_1

    const/16 p0, 0x40

    invoke-static {p4, p0}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/honeyspace/ui/common/taskScene/TopType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/TopType;

    goto :goto_2

    :cond_1
    if-nez p3, :cond_2

    const/16 p0, 0x8

    invoke-static {p4, p0}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/honeyspace/ui/common/taskScene/RightType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/RightType;

    goto :goto_2

    :cond_2
    sget-object p0, Lcom/honeyspace/ui/common/taskScene/BottomType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/BottomType;

    goto :goto_2

    :cond_3
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/util/PercentRatio;->getVertical()F

    move-result p0

    const/4 p3, 0x0

    cmpg-float p0, p0, p3

    const/4 p4, 0x0

    if-nez p0, :cond_4

    move p0, p1

    goto :goto_0

    :cond_4
    move p0, p4

    :goto_0
    if-eqz p0, :cond_6

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/util/PercentRatio;->getHorizontal()F

    move-result p0

    cmpg-float p0, p0, p3

    if-nez p0, :cond_5

    goto :goto_1

    :cond_5
    move p1, p4

    :goto_1
    if-nez p1, :cond_6

    sget-object p0, Lcom/honeyspace/ui/common/taskScene/HorizontalType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/HorizontalType;

    goto :goto_2

    :cond_6
    sget-object p0, Lcom/honeyspace/ui/common/taskScene/VerticalType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/VerticalType;

    goto :goto_2

    :cond_7
    sget-object p0, Lcom/honeyspace/ui/common/taskScene/SingleType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/SingleType;

    :goto_2
    return-object p0
.end method

.method public getShrinkCornerRadius(FLandroid/graphics/RectF;)Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Landroid/graphics/RectF;",
            ")",
            "Lum/a;"
        }
    .end annotation

    const-string p0, "sceneCoordinate"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$getShrinkCornerRadius$1;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$getShrinkCornerRadius$1;-><init>(F)V

    return-object p0
.end method

.method public getShrinkSceneBound(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/PointF;)Landroid/graphics/RectF;
    .locals 2

    const-string p0, "windowBound"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "windowInsets"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "sceneSize"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "sceneScale"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    div-float/2addr p0, p1

    invoke-static {p2, p4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Landroid/graphics/RectF;Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object p1

    invoke-static {p1, v0, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scale(Landroid/graphics/RectF;FF)Landroid/graphics/RectF;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public final getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->splitBounds:Lcom/honeyspace/ui/common/util/SplitBounds;

    return-object p0
.end method

.method public final getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->styler$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTasks()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/systemui/shared/recents/model/Task;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tasks:Ljava/util/List;

    return-object p0
.end method

.method public final getViewScaleEffect()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->viewScaleEffect:Lum/a;

    return-object p0
.end method

.method public final hasTaskId(I)Z
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tasks:Ljava/util/List;

    instance-of v0, p0, Ljava/util/Collection;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v0, v0, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v0, v0, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    const/4 v2, 0x1

    if-ne v0, p1, :cond_2

    move v0, v2

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    move v1, v2

    :cond_3
    :goto_1
    return v1
.end method

.method public final isRealSnapshot()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRealSnapshot:Ljava/util/List;

    return-object p0
.end method

.method public final isRunningFreeForm()Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tasks:Ljava/util/List;

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRunning:Z

    invoke-static {v0, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isRunningFreeForm(Ljava/util/List;Z)Z

    move-result p0

    return p0
.end method

.method public final isThumbnailLoaded()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->foregroundPaints:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public needStagePaints(Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;)Z
    .locals 0

    const-string p0, "sceneStateInfo"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getDestStageCropBounds()Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->viewScaleEffect:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    iget v1, v0, Landroid/graphics/PointF;->x:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    if-nez v1, :cond_2

    iget v1, v0, Landroid/graphics/PointF;->y:F

    cmpg-float v1, v1, v2

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    if-eqz v3, :cond_3

    :cond_2
    new-instance v0, Landroid/graphics/PointF;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    :cond_3
    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getRecoverMatrix(Landroid/graphics/PointF;)Landroid/graphics/Matrix;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->sceneStateInfo:Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    iget-object v3, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->drawingRatio:Lum/a;

    invoke-interface {v3}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    iget-object v4, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->stagePaints:Landroid/graphics/Paint;

    if-eqz v4, :cond_4

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getAlpha(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getDestStageCropBounds()Landroid/graphics/RectF;

    move-result-object v5

    invoke-static {v5, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Landroid/graphics/RectF;Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object v5

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getCornerRadius(F)F

    move-result v6

    invoke-static {v4, p1, v5, v6, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->drawPath(Landroid/graphics/Paint;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Matrix;)V

    :cond_4
    iget-object v4, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->backgroundPaints:Ljava/util/List;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getDestBgCropBounds(F)Ljava/util/List;

    move-result-object v5

    invoke-static {v5, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Ljava/util/List;Landroid/graphics/PointF;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getCornerRadii(F)Ljava/util/List;

    move-result-object v6

    invoke-static {v4, p1, v5, v6, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->drawPathWithRadii(Ljava/util/List;Landroid/graphics/Canvas;Ljava/util/List;Ljava/util/List;Landroid/graphics/Matrix;)V

    iget-object v4, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->foregroundPaints:Ljava/util/List;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getPositionMatrix(F)Ljava/util/List;

    move-result-object v5

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->rotateMatrix:Ljava/util/List;

    invoke-static {v4, v5, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setLocalMatrix(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getDestCropBounds(F)Ljava/util/List;

    move-result-object v4

    invoke-static {v4, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Ljava/util/List;Landroid/graphics/PointF;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getCornerRadii(F)Ljava/util/List;

    move-result-object v2

    invoke-static {p0, p1, v0, v2, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->drawPathWithRadii(Ljava/util/List;Landroid/graphics/Canvas;Ljava/util/List;Ljava/util/List;Landroid/graphics/Matrix;)V

    return-void
.end method

.method public setColorFilter(F)V
    .locals 4

    iput p1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->colorFilter:F

    sget-object v0, Lcom/honeyspace/ui/common/util/ColorMaker;->Companion:Lcom/honeyspace/ui/common/util/ColorMaker$Companion;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$color;->task_scene_color_filter:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/honeyspace/ui/common/util/ColorMaker$Companion;->makeColorTintColorFilter(IF)Landroid/graphics/ColorFilter;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->foregroundPaints:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setColorFilter(Ljava/util/List;Landroid/graphics/ColorFilter;)Ljava/util/List;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->backgroundPaints:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setColorFilter(Ljava/util/List;Landroid/graphics/ColorFilter;)Ljava/util/List;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setDrawingRatio(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->drawingRatio:Lum/a;

    return-void
.end method

.method public setSceneData(Ljava/util/List;Lum/a;Lum/a;)V
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneData;",
            ">;",
            "Lum/a;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    move-object/from16 v15, p0

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v14, p3

    const-string v2, "thumbnailData"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "drawingProgress"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "viewScaleEffect"

    invoke-static {v14, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tasks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "thumbnail.size = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", task.size = "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static/range {p1 .. p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getThumbnail(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iget-object v3, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tasks:Ljava/util/List;

    invoke-static {v2, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->readyToCreateSceneType(Ljava/util/List;Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    iget-object v2, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->splitBounds:Lcom/honeyspace/ui/common/util/SplitBounds;

    invoke-static {v0, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->sortToThumbnailBy(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;)Ljava/util/List;

    move-result-object v13

    iput-object v1, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->drawingRatio:Lum/a;

    iget-object v0, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->appearance:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->appearance:Ljava/util/List;

    invoke-static {v13}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getAppearance(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v0, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRealSnapshot:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRealSnapshot:Ljava/util/List;

    invoke-static {v13}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->isRealSnapshot(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isLargeDisplay(Landroid/content/Context;)Z

    move-result v0

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v2

    const/4 v12, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    move-result v2

    goto :goto_0

    :cond_1
    move v2, v12

    :goto_0
    invoke-static {v13}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getRotation(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-static {v0, v2, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getDeltaRotation(ZII)I

    move-result v11

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    iget-object v2, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->splitBounds:Lcom/honeyspace/ui/common/util/SplitBounds;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getSceneRatio()Lcom/honeyspace/ui/common/util/PercentRatio;

    move-result-object v2

    iget-object v3, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->splitBounds:Lcom/honeyspace/ui/common/util/SplitBounds;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getDividerRatio()Lcom/honeyspace/ui/common/util/PercentRatio;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;-><init>(Lcom/honeyspace/ui/common/util/PercentRatio;Lcom/honeyspace/ui/common/util/PercentRatio;)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->splitBounds:Lcom/honeyspace/ui/common/util/SplitBounds;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v1

    invoke-static {v2, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->needSwapInfo(Landroid/content/Context;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->swap(Z)Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    move-result-object v8

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isNewDex()Z

    move-result v10

    invoke-static {v13}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->getDividerRatio()Lcom/honeyspace/ui/common/util/PercentRatio;

    move-result-object v1

    iget-object v2, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->splitBounds:Lcom/honeyspace/ui/common/util/SplitBounds;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v2

    iget-object v3, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->splitBounds:Lcom/honeyspace/ui/common/util/SplitBounds;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v3

    invoke-virtual {v15, v0, v1, v2, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSceneType(Ljava/util/List;Lcom/honeyspace/ui/common/util/PercentRatio;ZI)Lcom/honeyspace/ui/common/taskScene/SceneType;

    move-result-object v9

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    iget-boolean v1, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRunning:Z

    iget-object v2, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isCoverLauncherTask:Ljava/util/List;

    invoke-static {v13, v1, v0, v10, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFitType(Ljava/util/List;ZIZLjava/util/List;)Ljava/util/List;

    move-result-object v7

    sget-object v1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    iget-boolean v2, v15, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRunning:Z

    invoke-static {v13, v1, v2, v0, v10}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFitScale(Ljava/util/List;ZZIZ)Ljava/util/List;

    move-result-object v6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "deltaRotation = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sceneType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", fitType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", fitScale = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\nsceneBoundInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getRecentStyleData()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    move-result-object v0

    new-instance v2, Landroid/graphics/RectF;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-direct {v2, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRectF(Landroid/graphics/Insets;)Landroid/graphics/RectF;

    move-result-object v3

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    invoke-static {v1, v4, v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setSize(Landroid/graphics/RectF;II)Landroid/graphics/RectF;

    move-result-object v5

    new-instance v4, Landroid/graphics/RectF;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneCoordinate()Landroid/graphics/RectF;

    move-result-object v1

    invoke-direct {v4, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    const/4 v1, 0x0

    invoke-virtual {v4, v1, v1}, Landroid/graphics/RectF;->offsetTo(FF)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneScale()Landroid/graphics/PointF;

    move-result-object v16

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getDeviceRadius()F

    move-result v17

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneRadius()F

    move-result v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneCoordinate()Landroid/graphics/RectF;

    move-result-object v12

    invoke-virtual {v15, v1, v12}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getShrinkCornerRadius(FLandroid/graphics/RectF;)Lum/a;

    move-result-object v12

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getMwRadius()Lmm/f;

    move-result-object v18

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneFullyScale()Landroid/graphics/PointF;

    move-result-object v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneCoordinate()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v15, v1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getProgressRange(Landroid/graphics/PointF;Landroid/graphics/RectF;)Lmm/f;

    move-result-object v19

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    move/from16 v20, v1

    goto :goto_1

    :cond_2
    const/16 v20, 0x0

    :goto_1
    move-object/from16 v0, p0

    move-object v1, v13

    move-object/from16 v21, v4

    move v4, v11

    move-object/from16 v22, v6

    move-object/from16 v6, v21

    move-object/from16 v21, v7

    move-object/from16 v7, v16

    move-object/from16 v16, v9

    move/from16 v9, v17

    move/from16 v23, v10

    move-object v10, v12

    move v12, v11

    move-object/from16 v11, v18

    move/from16 v24, v12

    move-object/from16 v12, v19

    move-object/from16 v17, v13

    move-object/from16 v13, v16

    move-object/from16 v14, v21

    move-object/from16 v15, v22

    move/from16 v16, v20

    invoke-direct/range {v0 .. v16}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->createSceneStateInfo(Ljava/util/List;Landroid/graphics/RectF;Landroid/graphics/RectF;ILandroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/PointF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;FLum/a;Lmm/f;Lmm/f;Lcom/honeyspace/ui/common/taskScene/SceneType;Ljava/util/List;Ljava/util/List;Z)Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    move-result-object v0

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->sceneStateInfo:Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sceneStateInfo = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->rotateMatrix:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-static/range {v17 .. v17}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getThumbnail(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getBitmapSize(Ljava/util/List;Z)Ljava/util/List;

    move-result-object v2

    move/from16 v3, v24

    invoke-static {v3, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRotateMatrix(ILjava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    sget-object v0, Lcom/honeyspace/ui/common/util/ColorMaker;->Companion:Lcom/honeyspace/ui/common/util/ColorMaker$Companion;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/honeyspace/ui/common/R$color;->task_scene_color_filter:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getColorFilter()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/ui/common/util/ColorMaker$Companion;->makeColorTintColorFilter(IF)Landroid/graphics/ColorFilter;

    move-result-object v0

    iget-object v2, v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->foregroundPaints:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    invoke-static/range {v17 .. v17}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getThumbnail(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    iget-object v5, v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->tasks:Ljava/util/List;

    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v5, v7}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/systemui/shared/recents/model/Task;

    iget-boolean v7, v7, Lcom/android/systemui/shared/recents/model/Task;->isLocked:Z

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    invoke-static {v3, v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getForegroundPaints(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setColorFilter(Ljava/util/List;Landroid/graphics/ColorFilter;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v2, v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->backgroundPaints:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    invoke-static/range {v17 .. v17}, Lcom/honeyspace/ui/common/taskScene/TaskSceneDataKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    iget-boolean v5, v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRunning:Z

    move/from16 v6, v23

    invoke-virtual {v1, v3, v5, v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getBackgroundPaintColor(Ljava/util/List;ZZ)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getBackgroundPaints(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setColorFilter(Ljava/util/List;Landroid/graphics/ColorFilter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/honeyspace/ui/common/R$color;->split_divider_background:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->sceneStateInfo:Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->needStagePaints(Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;)Z

    move-result v2

    if-nez v2, :cond_4

    move-object v4, v0

    :cond_4
    iput-object v4, v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->stagePaints:Landroid/graphics/Paint;

    move-object/from16 v0, p3

    iput-object v0, v1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->viewScaleEffect:Lum/a;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final setSceneStateInfo(Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->sceneStateInfo:Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    return-void
.end method

.method public final setSplitBounds(Lcom/honeyspace/ui/common/util/SplitBounds;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->splitBounds:Lcom/honeyspace/ui/common/util/SplitBounds;

    return-void
.end method

.method public final setViewScaleEffect(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->viewScaleEffect:Lum/a;

    return-void
.end method
