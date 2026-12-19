.class public final Lcom/honeyspace/gesture/repository/settings/SettingsRepository_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/repository/settings/SettingsRepository;",
        ">;"
    }
.end annotation


# instance fields
.field private final globalSettingsDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/settings/SettingsRepository_Factory;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Lcom/honeyspace/gesture/repository/settings/SettingsRepository_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;)",
            "Lcom/honeyspace/gesture/repository/settings/SettingsRepository_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/repository/settings/SettingsRepository_Factory;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/repository/settings/SettingsRepository_Factory;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)Lcom/honeyspace/gesture/repository/settings/SettingsRepository;
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/repository/settings/SettingsRepository;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/repository/settings/SettingsRepository;-><init>(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/repository/settings/SettingsRepository;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/repository/settings/SettingsRepository_Factory;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {p0}, Lcom/honeyspace/gesture/repository/settings/SettingsRepository_Factory;->newInstance(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)Lcom/honeyspace/gesture/repository/settings/SettingsRepository;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/repository/settings/SettingsRepository_Factory;->get()Lcom/honeyspace/gesture/repository/settings/SettingsRepository;

    move-result-object p0

    return-object p0
.end method
