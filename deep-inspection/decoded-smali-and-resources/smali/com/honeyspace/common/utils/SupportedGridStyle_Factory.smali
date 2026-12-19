.class public final Lcom/honeyspace/common/utils/SupportedGridStyle_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/common/utils/SupportedGridStyle;",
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

.field private final coverSyncHelperProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            ">;"
        }
    .end annotation
.end field

.field private final deviceStatusSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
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
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/SupportedGridStyle_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/common/utils/SupportedGridStyle_Factory;->coverSyncHelperProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/common/utils/SupportedGridStyle_Factory;->deviceStatusSourceProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/common/utils/SupportedGridStyle_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            ">;)",
            "Lcom/honeyspace/common/utils/SupportedGridStyle_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/common/utils/SupportedGridStyle_Factory;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/common/utils/SupportedGridStyle_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Landroid/content/Context;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;)Lcom/honeyspace/common/utils/SupportedGridStyle;
    .locals 1

    new-instance v0, Lcom/honeyspace/common/utils/SupportedGridStyle;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/common/utils/SupportedGridStyle;-><init>(Landroid/content/Context;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/common/utils/SupportedGridStyle;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/common/utils/SupportedGridStyle_Factory;->coverSyncHelperProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object p0, p0, Lcom/honeyspace/common/utils/SupportedGridStyle_Factory;->deviceStatusSourceProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v0, v1, p0}, Lcom/honeyspace/common/utils/SupportedGridStyle_Factory;->newInstance(Landroid/content/Context;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;)Lcom/honeyspace/common/utils/SupportedGridStyle;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/utils/SupportedGridStyle_Factory;->get()Lcom/honeyspace/common/utils/SupportedGridStyle;

    move-result-object p0

    return-object p0
.end method
