.class public final Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;",
        ">;"
    }
.end annotation


# instance fields
.field private final commonSettingsDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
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

.field private final dataParserProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySystemSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;"
        }
    .end annotation
.end field

.field private final scopeProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;->contextProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;->dataParserProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;->commonSettingsDataSourceProvider:Ljavax/inject/Provider;

    iput-object p5, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;->honeySystemSourceProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/CommonSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;)",
            "Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;"
        }
    .end annotation

    new-instance v6, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v6
.end method

.method public static newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/HoneySystemSource;)Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;
    .locals 7

    new-instance v6, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-object v6
.end method


# virtual methods
.method public get()Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;
    .locals 4

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;->dataParserProvider:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;

    iget-object v3, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;->commonSettingsDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;->honeySystemSourceProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;->newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/HoneySystemSource;)Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils_Factory;->get()Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    move-result-object p0

    return-object p0
.end method
