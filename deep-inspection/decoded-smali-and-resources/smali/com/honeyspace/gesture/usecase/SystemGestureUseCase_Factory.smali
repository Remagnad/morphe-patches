.class public final Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;",
        ">;"
    }
.end annotation


# instance fields
.field private final navigationRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;",
            ">;"
        }
    .end annotation
.end field

.field private final settingsRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/settings/SettingsRepository;",
            ">;"
        }
    .end annotation
.end field

.field private final systemUiRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;",
            ">;"
        }
    .end annotation
.end field

.field private final taskChangerRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;",
            ">;"
        }
    .end annotation
.end field

.field private final taskStackRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/task/TaskStackRepository;",
            ">;"
        }
    .end annotation
.end field

.field private final taskbarRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/settings/SettingsRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/task/TaskStackRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->systemUiRepositoryProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->settingsRepositoryProvider:Ljavax/inject/Provider;

    iput-object p3, p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->taskStackRepositoryProvider:Ljavax/inject/Provider;

    iput-object p4, p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->navigationRepositoryProvider:Ljavax/inject/Provider;

    iput-object p5, p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->taskbarRepositoryProvider:Ljavax/inject/Provider;

    iput-object p6, p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->taskChangerRepositoryProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/settings/SettingsRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/task/TaskStackRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;",
            ">;)",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;"
        }
    .end annotation

    new-instance v7, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v7
.end method

.method public static newInstance(Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;Lcom/honeyspace/gesture/repository/settings/SettingsRepository;Lcom/honeyspace/gesture/repository/task/TaskStackRepository;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;
    .locals 8

    new-instance v7, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;-><init>(Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;Lcom/honeyspace/gesture/repository/settings/SettingsRepository;Lcom/honeyspace/gesture/repository/task/TaskStackRepository;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)V

    return-object v7
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;
    .locals 7

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->systemUiRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    iget-object v0, p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->settingsRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/honeyspace/gesture/repository/settings/SettingsRepository;

    iget-object v0, p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->taskStackRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/gesture/repository/task/TaskStackRepository;

    iget-object v0, p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->navigationRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    iget-object v0, p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->taskbarRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->taskChangerRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v6, p0

    check-cast v6, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->newInstance(Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;Lcom/honeyspace/gesture/repository/settings/SettingsRepository;Lcom/honeyspace/gesture/repository/task/TaskStackRepository;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase_Factory;->get()Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    move-result-object p0

    return-object p0
.end method
