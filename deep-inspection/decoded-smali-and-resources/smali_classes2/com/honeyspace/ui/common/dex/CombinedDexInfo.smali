.class public final Lcom/honeyspace/ui/common/dex/CombinedDexInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation


# instance fields
.field private final displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field private final isDexSpace:Z

.field private final isDockedTaskbar:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/DisplayHelper;)V
    .locals 7
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "spaceInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayHelper"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object p2, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p3, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

    const-string p4, "IsNewDex"

    invoke-static {p2, p4}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    if-eqz p2, :cond_0

    new-instance p4, Lcom/honeyspace/ui/common/dex/CombinedDexInfo$special$$inlined$map$1;

    invoke-direct {p4, p2, p0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo$special$$inlined$map$1;-><init>(Lkotlinx/coroutines/flow/Flow;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V

    sget-object v0, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->WhileSubscribed$default(Lkotlinx/coroutines/flow/SharingStarted$Companion;JJILjava/lang/Object;)Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object p2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->getFloatingTaskbarCondition()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p4, p3, p2, v0}, Lkotlinx/coroutines/flow/FlowKt;->stateIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;Ljava/lang/Object;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar:Lkotlinx/coroutines/flow/StateFlow;

    invoke-virtual {p1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDexSpace:Z

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Required value was null."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final synthetic access$getSpaceInfo$p(Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)Lcom/honeyspace/common/di/HoneySpaceInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    return-object p0
.end method

.method private final getFloatingTaskbarCondition()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "IsNewDex"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-nez v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {p0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :cond_2
    :goto_1
    return v1
.end method


# virtual methods
.method public final getPrimaryDisplay()Landroid/view/Display;
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDexSpace:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/DisplayHelper;->getClassicDexDisplay()Landroid/view/Display;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getBuiltInDisplay()Landroid/view/Display;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/DisplayHelper;->getBuiltInDisplay()Landroid/view/Display;

    move-result-object v0

    :cond_1
    :goto_0
    return-object v0
.end method

.method public final getPrimaryDisplayId()I
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->getPrimaryDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    return p0
.end method

.method public final isDexSpace()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDexSpace:Z

    return p0
.end method

.method public final isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method
