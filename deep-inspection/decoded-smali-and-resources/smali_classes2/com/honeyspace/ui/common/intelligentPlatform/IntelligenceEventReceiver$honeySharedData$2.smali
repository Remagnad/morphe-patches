.class final Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventReceiver$honeySharedData$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventReceiver;-><init>()V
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
.field final synthetic this$0:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventReceiver;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventReceiver;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventReceiver$honeySharedData$2;->this$0:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventReceiver;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/sdk/HoneySharedData;
    .locals 3

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventReceiver$honeySharedData$2;->this$0:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventReceiver;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventReceiver;->getGeneratedComponentManager()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/honeyspace/ui/common/intelligentPlatform/HoneySpaceScopeEntryPoint;

    .line 3
    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/intelligentPlatform/HoneySpaceScopeEntryPoint;

    .line 4
    invoke-interface {p0}, Lcom/honeyspace/ui/common/intelligentPlatform/HoneySpaceScopeEntryPoint;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligenceEventReceiver$honeySharedData$2;->invoke()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    return-object p0
.end method
