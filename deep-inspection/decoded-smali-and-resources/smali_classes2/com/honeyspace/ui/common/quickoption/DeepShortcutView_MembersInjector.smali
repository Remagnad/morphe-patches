.class public final Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;",
        ">;"
    }
.end annotation


# instance fields
.field private final commonDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;"
        }
    .end annotation
.end field

.field private final deepShortcutProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/quickoption/DeepShortcut;",
            ">;"
        }
    .end annotation
.end field

.field private final saLoggingProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/log/SALogging;",
            ">;"
        }
    .end annotation
.end field

.field private final shortcutDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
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
            "Lcom/honeyspace/sdk/quickoption/DeepShortcut;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/log/SALogging;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->deepShortcutProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->commonDataSourceProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->shortcutDataSourceProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->saLoggingProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/quickoption/DeepShortcut;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/log/SALogging;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectCommonDataSource(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->commonDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-void
.end method

.method public static injectDeepShortcut(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/sdk/quickoption/DeepShortcut;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->deepShortcut:Lcom/honeyspace/sdk/quickoption/DeepShortcut;

    return-void
.end method

.method public static injectSaLogging(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/common/log/SALogging;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->saLogging:Lcom/honeyspace/common/log/SALogging;

    return-void
.end method

.method public static injectShortcutDataSource(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/sdk/source/ShortcutDataSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->deepShortcutProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/quickoption/DeepShortcut;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->injectDeepShortcut(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/sdk/quickoption/DeepShortcut;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->commonDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->injectCommonDataSource(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;)V

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->shortcutDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->injectShortcutDataSource(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/sdk/source/ShortcutDataSource;)V

    .line 5
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->saLoggingProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->injectSaLogging(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;Lcom/honeyspace/common/log/SALogging;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutView_MembersInjector;->injectMembers(Lcom/honeyspace/ui/common/quickoption/DeepShortcutView;)V

    return-void
.end method
