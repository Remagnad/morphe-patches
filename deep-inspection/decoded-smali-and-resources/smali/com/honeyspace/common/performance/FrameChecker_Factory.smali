.class public final Lcom/honeyspace/common/performance/FrameChecker_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/common/performance/FrameChecker;",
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

    iput-object p1, p0, Lcom/honeyspace/common/performance/FrameChecker_Factory;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Lcom/honeyspace/common/performance/FrameChecker_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;)",
            "Lcom/honeyspace/common/performance/FrameChecker_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/common/performance/FrameChecker_Factory;

    invoke-direct {v0, p0}, Lcom/honeyspace/common/performance/FrameChecker_Factory;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance()Lcom/honeyspace/common/performance/FrameChecker;
    .locals 1

    new-instance v0, Lcom/honeyspace/common/performance/FrameChecker;

    invoke-direct {v0}, Lcom/honeyspace/common/performance/FrameChecker;-><init>()V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/common/performance/FrameChecker;
    .locals 1

    .line 2
    invoke-static {}, Lcom/honeyspace/common/performance/FrameChecker_Factory;->newInstance()Lcom/honeyspace/common/performance/FrameChecker;

    move-result-object v0

    .line 3
    iget-object p0, p0, Lcom/honeyspace/common/performance/FrameChecker_Factory;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v0, p0}, Lcom/honeyspace/common/performance/FrameChecker_MembersInjector;->injectGlobalSettingsDataSource(Lcom/honeyspace/common/performance/FrameChecker;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/performance/FrameChecker_Factory;->get()Lcom/honeyspace/common/performance/FrameChecker;

    move-result-object p0

    return-object p0
.end method
