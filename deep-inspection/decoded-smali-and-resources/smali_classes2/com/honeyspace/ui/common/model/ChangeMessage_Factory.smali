.class public final Lcom/honeyspace/ui/common/model/ChangeMessage_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/model/ChangeMessage;",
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

.field private final contextProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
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
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/ContainerDataRetriever;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/ChangeMessage_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/model/ChangeMessage_Factory;->spaceInfoProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/ui/common/model/ChangeMessage_Factory;->containerDataRetrieverProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/model/ChangeMessage_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/model/ContainerDataRetriever;",
            ">;)",
            "Lcom/honeyspace/ui/common/model/ChangeMessage_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/model/ChangeMessage_Factory;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/ui/common/model/ChangeMessage_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;)Lcom/honeyspace/ui/common/model/ChangeMessage;
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/ui/common/model/ChangeMessage;-><init>(Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/model/ChangeMessage;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/ChangeMessage_Factory;->spaceInfoProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/ChangeMessage_Factory;->containerDataRetrieverProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    invoke-static {v0, v1, p0}, Lcom/honeyspace/ui/common/model/ChangeMessage_Factory;->newInstance(Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;)Lcom/honeyspace/ui/common/model/ChangeMessage;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/ChangeMessage_Factory;->get()Lcom/honeyspace/ui/common/model/ChangeMessage;

    move-result-object p0

    return-object p0
.end method
