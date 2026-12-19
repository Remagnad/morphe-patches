.class public final Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/dex/CombinedDexInfo;",
        ">;"
    }
.end annotation


# instance fields
.field private final displayHelperProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/DisplayHelper;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySharedDataProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ">;"
        }
    .end annotation
.end field

.field private final scopeProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;"
        }
    .end annotation
.end field

.field private final spaceInfoProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/DisplayHelper;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;->spaceInfoProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;->honeySharedDataProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;->displayHelperProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/DisplayHelper;",
            ">;)",
            "Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/DisplayHelper;)Lcom/honeyspace/ui/common/dex/CombinedDexInfo;
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;-><init>(Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/DisplayHelper;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/dex/CombinedDexInfo;
    .locals 3

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;->spaceInfoProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v1, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;->honeySharedDataProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v2, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;->displayHelperProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/DisplayHelper;

    invoke-static {v0, v1, v2, p0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;->newInstance(Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/DisplayHelper;)Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo_Factory;->get()Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    move-result-object p0

    return-object p0
.end method
