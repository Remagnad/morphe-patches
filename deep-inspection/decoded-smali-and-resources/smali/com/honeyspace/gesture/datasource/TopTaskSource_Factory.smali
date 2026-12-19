.class public final Lcom/honeyspace/gesture/datasource/TopTaskSource_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/datasource/TopTaskSource;",
        ">;"
    }
.end annotation


# instance fields
.field private final launcherStateSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/LauncherStateSource;",
            ">;"
        }
    .end annotation
.end field

.field private final recentsStateProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/RecentsStateSource;",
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
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/RecentsStateSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/LauncherStateSource;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource_Factory;->scopeProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource_Factory;->recentsStateProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource_Factory;->launcherStateSourceProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/datasource/TopTaskSource_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/RecentsStateSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/LauncherStateSource;",
            ">;)",
            "Lcom/honeyspace/gesture/datasource/TopTaskSource_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/datasource/TopTaskSource_Factory;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/gesture/datasource/TopTaskSource_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/datasource/RecentsStateSource;Lcom/honeyspace/gesture/datasource/LauncherStateSource;)Lcom/honeyspace/gesture/datasource/TopTaskSource;
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/gesture/datasource/TopTaskSource;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/datasource/RecentsStateSource;Lcom/honeyspace/gesture/datasource/LauncherStateSource;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/datasource/TopTaskSource;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource_Factory;->scopeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource_Factory;->recentsStateProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/datasource/RecentsStateSource;

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource_Factory;->launcherStateSourceProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/datasource/LauncherStateSource;

    invoke-static {v0, v1, p0}, Lcom/honeyspace/gesture/datasource/TopTaskSource_Factory;->newInstance(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/datasource/RecentsStateSource;Lcom/honeyspace/gesture/datasource/LauncherStateSource;)Lcom/honeyspace/gesture/datasource/TopTaskSource;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/datasource/TopTaskSource_Factory;->get()Lcom/honeyspace/gesture/datasource/TopTaskSource;

    move-result-object p0

    return-object p0
.end method
