.class public final Lcom/honeyspace/ui/common/tips/TaskbarTips_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/tips/TaskbarTips;",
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

.field private final taskbarUtilProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/util/TaskbarUtil;",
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
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/util/TaskbarUtil;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips_Factory;->taskbarUtilProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/tips/TaskbarTips_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/util/TaskbarUtil;",
            ">;)",
            "Lcom/honeyspace/ui/common/tips/TaskbarTips_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/tips/TaskbarTips_Factory;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/ui/common/tips/TaskbarTips_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/tips/TaskbarTips;
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/tips/TaskbarTips;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/tips/TaskbarTips;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/honeyspace/ui/common/tips/TaskbarTips_Factory;->newInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/tips/TaskbarTips;

    move-result-object v0

    .line 3
    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips_Factory;->taskbarUtilProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-static {v0, p0}, Lcom/honeyspace/ui/common/tips/TaskbarTips_MembersInjector;->injectTaskbarUtil(Lcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tips/TaskbarTips_Factory;->get()Lcom/honeyspace/ui/common/tips/TaskbarTips;

    move-result-object p0

    return-object p0
.end method
