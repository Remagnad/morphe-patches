.class final Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$styler$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V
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
.field final synthetic $sessionScope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic this$0:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$styler$2;->this$0:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    iput-object p2, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$styler$2;->$sessionScope:Lkotlinx/coroutines/CoroutineScope;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 3

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$styler$2;->this$0:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-static {v0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->access$getContext$p(Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;

    .line 3
    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;

    .line 4
    invoke-interface {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;->getRecentStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$styler$2;->$sessionScope:Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$styler$2;->this$0:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    .line 5
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    invoke-static {p0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->access$getWindowContext(Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0, v2, v1, p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->setRecentStyleData(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$styler$2;->invoke()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0
.end method
