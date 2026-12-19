.class final Lcom/samsung/android/rubin/sdk/module/inferenceengine/commuting/RunestoneCommutingApi$registerCommutingTimeEventReceiver$1$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/rubin/sdk/module/inferenceengine/commuting/RunestoneCommutingApi;->registerCommutingTimeEventReceiver(Lcom/samsung/android/rubin/sdk/common/OnRunestoneEventReceiver;)Lcom/samsung/android/rubin/sdk/common/result/ApiResult;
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
.field final synthetic $onReceivedListener:Lcom/samsung/android/rubin/sdk/common/OnRunestoneEventReceiver;


# direct methods
.method public constructor <init>(Lcom/samsung/android/rubin/sdk/common/OnRunestoneEventReceiver;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/commuting/RunestoneCommutingApi$registerCommutingTimeEventReceiver$1$1;->$onReceivedListener:Lcom/samsung/android/rubin/sdk/common/OnRunestoneEventReceiver;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/commuting/RunestoneCommutingApi$registerCommutingTimeEventReceiver$1$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/commuting/RunestoneCommutingApi$registerCommutingTimeEventReceiver$1$1;->$onReceivedListener:Lcom/samsung/android/rubin/sdk/common/OnRunestoneEventReceiver;

    invoke-interface {p0}, Lcom/samsung/android/rubin/sdk/common/OnRunestoneEventReceiver;->onReceived()V

    return-void
.end method
