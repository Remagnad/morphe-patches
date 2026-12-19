.class final Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt$isWiderThan$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isWiderThan(FLandroid/graphics/RectF;)Lum/a;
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
.field final synthetic $compare:Landroid/graphics/RectF;

.field final synthetic $this_isWiderThan:F


# direct methods
.method public constructor <init>(FLandroid/graphics/RectF;)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt$isWiderThan$2;->$this_isWiderThan:F

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt$isWiderThan$2;->$compare:Landroid/graphics/RectF;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Boolean;
    .locals 1

    .line 1
    iget v0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt$isWiderThan$2;->$this_isWiderThan:F

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt$isWiderThan$2;->$compare:Landroid/graphics/RectF;

    invoke-static {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Landroid/graphics/RectF;)F

    move-result p0

    cmpl-float p0, v0, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt$isWiderThan$2;->invoke()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
