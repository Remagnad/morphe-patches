.class public final Lcom/honeyspace/common/utils/CoverSyncHelper_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/common/utils/CoverSyncHelper;",
        ">;"
    }
.end annotation


# instance fields
.field private final commonSettingsDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;"
        }
    .end annotation
.end field

.field private final deviceStatusSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/CoverSyncHelper_Factory;->commonSettingsDataSourceProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/common/utils/CoverSyncHelper_Factory;->deviceStatusSourceProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/common/utils/CoverSyncHelper_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            ">;)",
            "Lcom/honeyspace/common/utils/CoverSyncHelper_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/common/utils/CoverSyncHelper_Factory;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/common/utils/CoverSyncHelper_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;)Lcom/honeyspace/common/utils/CoverSyncHelper;
    .locals 1

    new-instance v0, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/common/utils/CoverSyncHelper;-><init>(Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/common/utils/CoverSyncHelper;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/common/utils/CoverSyncHelper_Factory;->commonSettingsDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object p0, p0, Lcom/honeyspace/common/utils/CoverSyncHelper_Factory;->deviceStatusSourceProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v0, p0}, Lcom/honeyspace/common/utils/CoverSyncHelper_Factory;->newInstance(Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;)Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/utils/CoverSyncHelper_Factory;->get()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object p0

    return-object p0
.end method
