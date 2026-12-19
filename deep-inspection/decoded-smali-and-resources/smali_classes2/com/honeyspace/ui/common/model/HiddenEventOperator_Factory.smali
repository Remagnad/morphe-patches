.class public final Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/model/HiddenEventOperator<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field private final appItemCreatorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/AppItemCreator;",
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

.field private final honeyDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySpacePackageSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/HoneySpacePackageSource;",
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
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/HoneySpacePackageSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/AppItemCreator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;->honeyDataSourceProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;->honeySpacePackageSourceProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;->appItemCreatorProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;->coverSyncHelperProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/HoneySpacePackageSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/AppItemCreator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            ">;)",
            "Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/utils/CoverSyncHelper;)Lcom/honeyspace/ui/common/model/HiddenEventOperator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            "Lcom/honeyspace/sdk/source/HoneySpacePackageSource;",
            "Lcom/honeyspace/ui/common/model/AppItemCreator;",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            ")",
            "Lcom/honeyspace/ui/common/model/HiddenEventOperator<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/honeyspace/ui/common/model/HiddenEventOperator;-><init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/utils/CoverSyncHelper;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/model/HiddenEventOperator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/honeyspace/ui/common/model/HiddenEventOperator<",
            "TT;>;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;->honeyDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;->honeySpacePackageSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    iget-object v2, p0, Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;->appItemCreatorProvider:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/model/AppItemCreator;

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;->coverSyncHelperProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v0, v1, v2, p0}, Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;->newInstance(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/utils/CoverSyncHelper;)Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/HiddenEventOperator_Factory;->get()Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    move-result-object p0

    return-object p0
.end method
