.class final Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$1$1;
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
.field final synthetic $sceneRadius:F

.field final synthetic $sceneRadiusFactor:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(FLum/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Lum/a;",
            ")V"
        }
    .end annotation

    iput p1, p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$1$1;->$sceneRadius:F

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$1$1;->$sceneRadiusFactor:Lum/a;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Float;
    .locals 1

    .line 1
    iget v0, p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$1$1;->$sceneRadius:F

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$1$1;->$sceneRadiusFactor:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$1$1;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method
