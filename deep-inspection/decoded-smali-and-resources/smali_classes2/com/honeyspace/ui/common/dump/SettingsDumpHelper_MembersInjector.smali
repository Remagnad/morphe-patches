.class public final Lcom/honeyspace/ui/common/dump/SettingsDumpHelper_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;",
        ">;"
    }
.end annotation


# instance fields
.field private final commonSettingsProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;"
        }
    .end annotation
.end field

.field private final generatedComponentManagerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;>;"
        }
    .end annotation
.end field

.field private final globalSettingsProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper_MembersInjector;->commonSettingsProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper_MembersInjector;->globalSettingsProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper_MembersInjector;->generatedComponentManagerProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;>;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper_MembersInjector;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper_MembersInjector;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectCommonSettings(Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;->commonSettings:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-void
.end method

.method public static injectGeneratedComponentManager(Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    return-void
.end method

.method public static injectGlobalSettings(Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;->globalSettings:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper_MembersInjector;->commonSettingsProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper_MembersInjector;->injectCommonSettings(Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper_MembersInjector;->globalSettingsProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper_MembersInjector;->injectGlobalSettings(Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    .line 4
    iget-object p0, p0, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper_MembersInjector;->generatedComponentManagerProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper_MembersInjector;->injectGeneratedComponentManager(Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper_MembersInjector;->injectMembers(Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;)V

    return-void
.end method
