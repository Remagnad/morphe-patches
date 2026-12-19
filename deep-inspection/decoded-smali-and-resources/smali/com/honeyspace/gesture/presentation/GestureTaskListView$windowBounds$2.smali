.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowBounds$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView;-><init>(Landroid/content/Context;Landroid/graphics/RectF;Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;IZZLcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;Landroid/graphics/Point;ZLcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)V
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
.field final synthetic $context:Landroid/content/Context;

.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowBounds$2;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowBounds$2;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowBounds$2;->$context:Landroid/content/Context;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 3
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowBounds$2;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$getWindowContext(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Landroid/content/Context;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowBounds$2;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0
.end method
