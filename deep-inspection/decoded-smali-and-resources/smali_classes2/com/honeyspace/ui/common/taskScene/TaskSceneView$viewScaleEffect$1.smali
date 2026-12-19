.class final Lcom/honeyspace/ui/common/taskScene/TaskSceneView$viewScaleEffect$1;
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


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/taskScene/TaskSceneView$viewScaleEffect$1;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$viewScaleEffect$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$viewScaleEffect$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$viewScaleEffect$1;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/TaskSceneView$viewScaleEffect$1;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/graphics/PointF;
    .locals 1

    .line 1
    new-instance p0, Landroid/graphics/PointF;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0, v0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView$viewScaleEffect$1;->invoke()Landroid/graphics/PointF;

    move-result-object p0

    return-object p0
.end method
