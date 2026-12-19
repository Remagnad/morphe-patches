.class public final Lcom/honeyspace/ui/common/model/StatusLoggingHelper_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/model/StatusLoggingHelper;",
        ">;"
    }
.end annotation


# instance fields
.field private final honeyDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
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
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/StatusLoggingHelper_Factory;->honeyDataSourceProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/model/StatusLoggingHelper_Factory;->spaceInfoProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/model/StatusLoggingHelper_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;)",
            "Lcom/honeyspace/ui/common/model/StatusLoggingHelper_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/model/StatusLoggingHelper_Factory;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/ui/common/model/StatusLoggingHelper_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;)Lcom/honeyspace/ui/common/model/StatusLoggingHelper;
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/model/StatusLoggingHelper;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/ui/common/model/StatusLoggingHelper;-><init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/model/StatusLoggingHelper;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/model/StatusLoggingHelper_Factory;->honeyDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/StatusLoggingHelper_Factory;->spaceInfoProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {v0, p0}, Lcom/honeyspace/ui/common/model/StatusLoggingHelper_Factory;->newInstance(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;)Lcom/honeyspace/ui/common/model/StatusLoggingHelper;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/StatusLoggingHelper_Factory;->get()Lcom/honeyspace/ui/common/model/StatusLoggingHelper;

    move-result-object p0

    return-object p0
.end method
