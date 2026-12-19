.class final Lcom/honeyspace/ui/common/FastRecyclerViewModel$updateCoverSetting$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/FastRecyclerViewModel;-><init>(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneyScreenManager;Lkotlinx/coroutines/CoroutineScope;)V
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
.field final synthetic $coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field final synthetic $deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field final synthetic this$0:Lcom/honeyspace/ui/common/FastRecyclerViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/FastRecyclerViewModel;Lcom/honeyspace/common/utils/CoverSyncHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$updateCoverSetting$2;->$deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object p2, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$updateCoverSetting$2;->this$0:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    iput-object p3, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$updateCoverSetting$2;->$coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Boolean;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$updateCoverSetting$2;->$deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$updateCoverSetting$2;->this$0:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->isPreview()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$updateCoverSetting$2;->$coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    .line 3
    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$updateCoverSetting$2;->this$0:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->isPreview()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    .line 4
    invoke-virtual {v0, p0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay(Z)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$updateCoverSetting$2;->invoke()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
