.class public final Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$Data;
    }
.end annotation


# instance fields
.field private final deviceState:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/gesture/entity/DeviceState;",
            ">;"
        }
    .end annotation
.end field

.field private final displayRepository:Lcom/honeyspace/gesture/repository/display/DisplayRepository;

.field private final naviData:Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$Data<",
            "Lcom/honeyspace/sdk/NaviMode;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation
.end field

.field private final navigationRepository:Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final tag:Ljava/lang/String;

.field private final taskChangerRepository:Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/repository/display/DisplayRepository;Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)V
    .locals 7
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "navigationRepository"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayRepository"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskChangerRepository"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->navigationRepository:Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    iput-object p3, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->displayRepository:Lcom/honeyspace/gesture/repository/display/DisplayRepository;

    iput-object p4, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->taskChangerRepository:Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    const-string p3, "DeviceStateUseCase"

    iput-object p3, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->tag:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->getMode()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p3

    invoke-virtual {p2}, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->getSize()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p4

    invoke-virtual {p2}, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->getHint()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-virtual {p2}, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->getTransparentHint()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    new-instance v1, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$naviData$1;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$naviData$1;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {p3, p4, v0, p2, v1}, Lkotlinx/coroutines/flow/FlowKt;->combine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/h;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->naviData:Lkotlinx/coroutines/flow/Flow;

    new-instance p2, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;

    invoke-direct {p2, p0, v2}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;-><init>(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lkotlin/coroutines/Continuation;)V

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    new-instance p3, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$2;

    invoke-direct {p3, p0, v2}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$2;-><init>(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lkotlin/coroutines/Continuation;)V

    invoke-static {p2, p3}, Lkotlinx/coroutines/flow/FlowKt;->onStart(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    sget-object v0, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->WhileSubscribed$default(Lkotlinx/coroutines/flow/SharingStarted$Companion;JJILjava/lang/Object;)Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object p3

    sget-object p4, Lcom/honeyspace/gesture/entity/DeviceState;->Companion:Lcom/honeyspace/gesture/entity/DeviceState$Companion;

    invoke-virtual {p4}, Lcom/honeyspace/gesture/entity/DeviceState$Companion;->getDEFAULT()Lcom/honeyspace/gesture/entity/DeviceState;

    move-result-object p4

    invoke-static {p2, p1, p3, p4}, Lkotlinx/coroutines/flow/FlowKt;->stateIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;Ljava/lang/Object;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->deviceState:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method private final DeviceState(Lcom/honeyspace/sdk/NaviMode;IZZLcom/honeyspace/gesture/entity/DisplayInfo;Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;Z)Lcom/honeyspace/gesture/entity/DeviceState;
    .locals 14

    new-instance v13, Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual/range {p5 .. p5}, Lcom/honeyspace/gesture/entity/DisplayInfo;->getRotation()I

    move-result v5

    invoke-virtual/range {p5 .. p5}, Lcom/honeyspace/gesture/entity/DisplayInfo;->getDisplayId()I

    move-result v6

    invoke-virtual/range {p5 .. p5}, Lcom/honeyspace/gesture/entity/DisplayInfo;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v7

    invoke-virtual/range {p5 .. p5}, Lcom/honeyspace/gesture/entity/DisplayInfo;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v8

    invoke-virtual/range {p5 .. p5}, Lcom/honeyspace/gesture/entity/DisplayInfo;->isNavCanMove()Z

    move-result v9

    invoke-virtual/range {p5 .. p5}, Lcom/honeyspace/gesture/entity/DisplayInfo;->isTablet()Z

    move-result v10

    move-object v0, v13

    move-object v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v11, p6

    move/from16 v12, p7

    invoke-direct/range {v0 .. v12}, Lcom/honeyspace/gesture/entity/DeviceState;-><init>(Lcom/honeyspace/sdk/NaviMode;IZZIILandroid/graphics/Point;Landroid/view/DisplayCutout;ZZLcom/honeyspace/gesture/entity/ExtraDisplayInfo;Z)V

    return-object v13
.end method

.method public static final synthetic access$DeviceState(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lcom/honeyspace/sdk/NaviMode;IZZLcom/honeyspace/gesture/entity/DisplayInfo;Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;Z)Lcom/honeyspace/gesture/entity/DeviceState;
    .locals 0

    invoke-direct/range {p0 .. p7}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->DeviceState(Lcom/honeyspace/sdk/NaviMode;IZZLcom/honeyspace/gesture/entity/DisplayInfo;Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;Z)Lcom/honeyspace/gesture/entity/DeviceState;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getDisplayRepository$p(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;)Lcom/honeyspace/gesture/repository/display/DisplayRepository;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->displayRepository:Lcom/honeyspace/gesture/repository/display/DisplayRepository;

    return-object p0
.end method

.method public static final synthetic access$getNaviData$p(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;)Lkotlinx/coroutines/flow/Flow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->naviData:Lkotlinx/coroutines/flow/Flow;

    return-object p0
.end method

.method public static final synthetic access$getNavigationRepository$p(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;)Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->navigationRepository:Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    return-object p0
.end method

.method public static final synthetic access$getTaskChangerRepository$p(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;)Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->taskChangerRepository:Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    return-object p0
.end method


# virtual methods
.method public final getDeviceState()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/gesture/entity/DeviceState;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->deviceState:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->tag:Ljava/lang/String;

    return-object p0
.end method
