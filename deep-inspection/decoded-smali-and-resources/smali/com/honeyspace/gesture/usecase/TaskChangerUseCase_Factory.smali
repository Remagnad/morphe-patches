.class public final Lcom/honeyspace/gesture/usecase/TaskChangerUseCase_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;",
        ">;"
    }
.end annotation


# instance fields
.field private final taskChangerRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;",
            ">;"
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
            "Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase_Factory;->taskChangerRepositoryProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase_Factory;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/TaskChangerUseCase_Factory;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase_Factory;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase_Factory;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static newInstance(Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;-><init>(Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase_Factory;->taskChangerRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    invoke-static {p0}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase_Factory;->newInstance(Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase_Factory;->get()Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    move-result-object p0

    return-object p0
.end method
