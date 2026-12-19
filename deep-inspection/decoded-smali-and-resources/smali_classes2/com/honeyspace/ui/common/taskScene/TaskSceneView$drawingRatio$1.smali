.class final Lcom/honeyspace/ui/common/taskScene/TaskSceneView$drawingRatio$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskScene/TaskSceneView;-><init>(Landroid/content/Context;)V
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
.field final synthetic this$0:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$drawingRatio$1;->this$0:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Float;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$drawingRatio$1;->this$0:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$drawingRatio$1;->this$0:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v1

    mul-float/2addr v1, v0

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$drawingRatio$1;->this$0:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$drawingRatio$1;->this$0:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result p0

    mul-float/2addr p0, v0

    div-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$drawingRatio$1;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method
