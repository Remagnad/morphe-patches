.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$addViewList$2$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView;->addViewList(Ljava/util/List;)V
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
.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$addViewList$2$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;
    .locals 1

    .line 2
    new-instance v0, Lcom/honeyspace/ui/common/taskScene/GestureSlimTaskSceneView;

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$addViewList$2$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getWindowContext(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/taskScene/GestureSlimTaskSceneView;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$addViewList$2$1;->invoke()Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;

    move-result-object p0

    return-object p0
.end method
