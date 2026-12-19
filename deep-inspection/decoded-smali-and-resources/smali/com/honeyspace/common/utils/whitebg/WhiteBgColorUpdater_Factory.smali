.class public final Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;",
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

.field private final scopeProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;"
        }
    .end annotation
.end field

.field private final whiteBgColorChangerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;",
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
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater_Factory;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater_Factory;->whiteBgColorChangerProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;",
            ">;)",
            "Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater_Factory;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;)Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;
    .locals 1

    new-instance v0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater_Factory;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object p0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater_Factory;->whiteBgColorChangerProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;

    invoke-static {v0, v1, p0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater_Factory;->newInstance(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;)Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater_Factory;->get()Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    move-result-object p0

    return-object p0
.end method
