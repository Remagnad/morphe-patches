.class public final Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;",
        ">;"
    }
.end annotation


# instance fields
.field private final containerDataRetrieverProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/ContainerDataRetriever;",
            ">;"
        }
    .end annotation
.end field

.field private final coverSyncHelperProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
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

.field private final honeySharedDataProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ">;"
        }
    .end annotation
.end field

.field private final preferenceDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/PreferenceDataSource;",
            ">;"
        }
    .end annotation
.end field

.field private final supportedGridStyleProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/SupportedGridStyle;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/PreferenceDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/ContainerDataRetriever;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/SupportedGridStyle;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->honeySharedDataProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->preferenceDataSourceProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->coverSyncHelperProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->deviceStatusSourceProvider:Ljavax/inject/Provider;

    iput-object p5, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->containerDataRetrieverProvider:Ljavax/inject/Provider;

    iput-object p6, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->supportedGridStyleProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/PreferenceDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/ContainerDataRetriever;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/SupportedGridStyle;",
            ">;)",
            "Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;"
        }
    .end annotation

    new-instance v7, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v7
.end method

.method public static newInstance(Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;Lcom/honeyspace/common/utils/SupportedGridStyle;)Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;
    .locals 8

    new-instance v7, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;-><init>(Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;Lcom/honeyspace/common/utils/SupportedGridStyle;)V

    return-object v7
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;
    .locals 7

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->honeySharedDataProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->preferenceDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->coverSyncHelperProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->deviceStatusSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->containerDataRetrieverProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->supportedGridStyleProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v6, p0

    check-cast v6, Lcom/honeyspace/common/utils/SupportedGridStyle;

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->newInstance(Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;Lcom/honeyspace/common/utils/SupportedGridStyle;)Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil_Factory;->get()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    move-result-object p0

    return-object p0
.end method
