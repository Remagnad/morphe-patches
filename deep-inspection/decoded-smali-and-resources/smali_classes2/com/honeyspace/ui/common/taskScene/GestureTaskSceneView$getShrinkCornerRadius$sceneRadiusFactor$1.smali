.class final Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;->getShrinkCornerRadius(FLandroid/graphics/RectF;)Lum/a;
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
.field final synthetic $sceneCoordinate:Landroid/graphics/RectF;

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;Landroid/graphics/RectF;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1;->this$0:Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1;->$sceneCoordinate:Landroid/graphics/RectF;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Float;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1;->this$0:Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1;->this$0:Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;

    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v1

    mul-float/2addr v1, v0

    .line 3
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1;->$sceneCoordinate:Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p0

    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    div-float/2addr v1, p0

    .line 4
    :goto_1
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method
