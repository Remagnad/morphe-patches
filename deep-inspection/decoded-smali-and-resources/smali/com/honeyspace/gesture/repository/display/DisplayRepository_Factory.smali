.class public final Lcom/honeyspace/gesture/repository/display/DisplayRepository_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/repository/display/DisplayRepository;",
        ">;"
    }
.end annotation


# instance fields
.field private final displaySourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/DisplaySource;",
            ">;"
        }
    .end annotation
.end field

.field private final extraDisplaySourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;",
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
            "Lcom/honeyspace/gesture/datasource/DisplaySource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository_Factory;->displaySourceProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository_Factory;->extraDisplaySourceProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/repository/display/DisplayRepository_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/DisplaySource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;",
            ">;)",
            "Lcom/honeyspace/gesture/repository/display/DisplayRepository_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/repository/display/DisplayRepository_Factory;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/gesture/repository/display/DisplayRepository_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lcom/honeyspace/gesture/datasource/DisplaySource;Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)Lcom/honeyspace/gesture/repository/display/DisplayRepository;
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/repository/display/DisplayRepository;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/gesture/repository/display/DisplayRepository;-><init>(Lcom/honeyspace/gesture/datasource/DisplaySource;Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/repository/display/DisplayRepository;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository_Factory;->displaySourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/datasource/DisplaySource;

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/display/DisplayRepository_Factory;->extraDisplaySourceProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-static {v0, p0}, Lcom/honeyspace/gesture/repository/display/DisplayRepository_Factory;->newInstance(Lcom/honeyspace/gesture/datasource/DisplaySource;Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)Lcom/honeyspace/gesture/repository/display/DisplayRepository;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/repository/display/DisplayRepository_Factory;->get()Lcom/honeyspace/gesture/repository/display/DisplayRepository;

    move-result-object p0

    return-object p0
.end method
