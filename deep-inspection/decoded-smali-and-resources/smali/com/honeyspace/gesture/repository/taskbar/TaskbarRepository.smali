.class public final Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field static final synthetic $$delegatedProperties:[Lbn/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lbn/o;"
        }
    .end annotation
.end field


# instance fields
.field private final _taskbarSize$delegate:Lxm/d;

.field private final overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/m;

    const-class v2, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;

    const-string v3, "_taskbarSize"

    const-string v4, "get_taskbarSize()I"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/m;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;->$$delegatedProperties:[Lbn/o;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/source/OverviewEventSource;)V
    .locals 6
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "applicationSingleDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "overviewEventSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;->overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

    const-string p3, "TaskbarRepository"

    iput-object p3, p0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;->tag:Ljava/lang/String;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository$1;

    const/4 p3, 0x0

    invoke-direct {v3, p0, p3}, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository$1;-><init>(Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v0, p1

    move-object v1, p2

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance p2, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository$special$$inlined$observable$1;

    invoke-direct {p2, p1, p0}, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository$special$$inlined$observable$1;-><init>(Ljava/lang/Object;Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;)V

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;->_taskbarSize$delegate:Lxm/d;

    return-void
.end method

.method public static final synthetic access$getOverviewEventSource$p(Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;)Lcom/honeyspace/sdk/source/OverviewEventSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;->overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

    return-object p0
.end method

.method public static final synthetic access$set_taskbarSize(Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;->set_taskbarSize(I)V

    return-void
.end method

.method private final get_taskbarSize()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;->_taskbarSize$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Lxm/c;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final set_taskbarSize(I)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;->_taskbarSize$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p0, v1, p1}, Lxm/d;->setValue(Ljava/lang/Object;Lbn/o;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTaskbarSize()I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;->get_taskbarSize()I

    move-result p0

    return p0
.end method
