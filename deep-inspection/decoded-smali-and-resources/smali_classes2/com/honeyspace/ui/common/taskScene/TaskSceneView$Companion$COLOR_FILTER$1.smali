.class public final Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion$COLOR_FILTER$1;
.super Landroid/util/FloatProperty;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/taskScene/TaskSceneView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/FloatProperty<",
        "Lcom/honeyspace/ui/common/taskScene/TaskSceneView;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "colorFilter"

    invoke-direct {p0, v0}, Landroid/util/FloatProperty;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public get(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)Ljava/lang/Float;
    .locals 0

    const-string p0, "object"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getColorFilter()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion$COLOR_FILTER$1;->get(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public setValue(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;F)V
    .locals 0

    const-string p0, "object"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setColorFilter(F)V

    return-void
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;F)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$Companion$COLOR_FILTER$1;->setValue(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;F)V

    return-void
.end method
