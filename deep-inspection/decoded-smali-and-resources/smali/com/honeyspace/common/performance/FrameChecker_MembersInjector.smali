.class public final Lcom/honeyspace/common/performance/FrameChecker_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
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

    iput-object p1, p0, Lcom/honeyspace/common/performance/FrameChecker_MembersInjector;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/common/performance/FrameChecker;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/common/performance/FrameChecker_MembersInjector;

    invoke-direct {v0, p0}, Lcom/honeyspace/common/performance/FrameChecker_MembersInjector;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectGlobalSettingsDataSource(Lcom/honeyspace/common/performance/FrameChecker;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/performance/FrameChecker;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/common/performance/FrameChecker;)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/common/performance/FrameChecker_MembersInjector;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {p1, p0}, Lcom/honeyspace/common/performance/FrameChecker_MembersInjector;->injectGlobalSettingsDataSource(Lcom/honeyspace/common/performance/FrameChecker;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/common/performance/FrameChecker;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/performance/FrameChecker_MembersInjector;->injectMembers(Lcom/honeyspace/common/performance/FrameChecker;)V

    return-void
.end method
