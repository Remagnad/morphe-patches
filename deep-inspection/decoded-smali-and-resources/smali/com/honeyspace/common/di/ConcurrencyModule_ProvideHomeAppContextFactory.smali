.class public final Lcom/honeyspace/common/di/ConcurrencyModule_ProvideHomeAppContextFactory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Landroid/content/Context;",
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

.field private final module:Lcom/honeyspace/common/di/ConcurrencyModule;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/di/ConcurrencyModule;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/di/ConcurrencyModule;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/di/ConcurrencyModule_ProvideHomeAppContextFactory;->module:Lcom/honeyspace/common/di/ConcurrencyModule;

    iput-object p2, p0, Lcom/honeyspace/common/di/ConcurrencyModule_ProvideHomeAppContextFactory;->contextProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Lcom/honeyspace/common/di/ConcurrencyModule;Ljavax/inject/Provider;)Lcom/honeyspace/common/di/ConcurrencyModule_ProvideHomeAppContextFactory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/di/ConcurrencyModule;",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;)",
            "Lcom/honeyspace/common/di/ConcurrencyModule_ProvideHomeAppContextFactory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/common/di/ConcurrencyModule_ProvideHomeAppContextFactory;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/common/di/ConcurrencyModule_ProvideHomeAppContextFactory;-><init>(Lcom/honeyspace/common/di/ConcurrencyModule;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static provideHomeAppContext(Lcom/honeyspace/common/di/ConcurrencyModule;Landroid/content/Context;)Landroid/content/Context;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/di/ConcurrencyModule;->provideHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public get()Landroid/content/Context;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/common/di/ConcurrencyModule_ProvideHomeAppContextFactory;->module:Lcom/honeyspace/common/di/ConcurrencyModule;

    iget-object p0, p0, Lcom/honeyspace/common/di/ConcurrencyModule_ProvideHomeAppContextFactory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    invoke-static {v0, p0}, Lcom/honeyspace/common/di/ConcurrencyModule_ProvideHomeAppContextFactory;->provideHomeAppContext(Lcom/honeyspace/common/di/ConcurrencyModule;Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/di/ConcurrencyModule_ProvideHomeAppContextFactory;->get()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method
