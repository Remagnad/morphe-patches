.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$taskChangerRepository$2;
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


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$taskChangerRepository$2;->$context:Landroid/content/Context;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;
    .locals 1

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$taskChangerRepository$2;->$context:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepositoryEntryPoint;

    .line 3
    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepositoryEntryPoint;

    .line 4
    invoke-interface {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepositoryEntryPoint;->getTaskChangerRepository()Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$taskChangerRepository$2;->invoke()Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    move-result-object p0

    return-object p0
.end method
