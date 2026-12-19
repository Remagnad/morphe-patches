.class public final Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory;",
        ">;"
    }
.end annotation


# instance fields
.field private final viewModelMapProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/ViewModel;",
            ">;>;>;"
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
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/ViewModel;",
            ">;>;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory_Factory;->viewModelMapProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/ViewModel;",
            ">;>;>;)",
            "Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory_Factory;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory_Factory;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Ljava/util/Map;)Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljavax/inject/Provider<",
            "Landroidx/lifecycle/ViewModel;",
            ">;>;)",
            "Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory;-><init>(Ljava/util/Map;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory_Factory;->viewModelMapProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    invoke-static {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory_Factory;->newInstance(Ljava/util/Map;)Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory_Factory;->get()Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory;

    move-result-object p0

    return-object p0
.end method
