.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowContext$2;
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
.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowContext$2;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/content/Context;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowContext$2;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$createWindowContext(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$windowContext$2;->invoke()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method
