.class final Lcom/honeyspace/ui/common/parser/DataParser$isKnoxMode$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/parser/DataParser;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;Lcom/honeyspace/ui/common/InstallSessionHelper;Lcom/honeyspace/common/omc/OMCLayout;Lcom/honeyspace/ui/common/pai/PAILayout;Lcom/honeyspace/common/omc/OMCConfigOperator;Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/database/DataSanitizer;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneySharedData;)V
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


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/parser/DataParser$isKnoxMode$2;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser$isKnoxMode$2;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/parser/DataParser$isKnoxMode$2;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/parser/DataParser$isKnoxMode$2;->INSTANCE:Lcom/honeyspace/ui/common/parser/DataParser$isKnoxMode$2;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Boolean;
    .locals 0

    .line 1
    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result p0

    invoke-static {p0}, Lcom/samsung/android/knox/SemPersonaManager;->isKnoxId(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/parser/DataParser$isKnoxMode$2;->invoke()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
