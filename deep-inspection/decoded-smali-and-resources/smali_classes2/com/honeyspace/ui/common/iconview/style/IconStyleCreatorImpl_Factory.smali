.class public final Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;",
        ">;"
    }
.end annotation


# instance fields
.field private final contextProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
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


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_Factory;->generatedComponentManagerProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;>;)",
            "Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_Factory;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_Factory;->newInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;

    move-result-object v0

    .line 3
    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_Factory;->generatedComponentManagerProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {v0, p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_MembersInjector;->injectGeneratedComponentManager(Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_Factory;->get()Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;

    move-result-object p0

    return-object p0
.end method
