.class public final Lcom/honeyspace/gesture/session/AnimationSession_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/gesture/session/AnimationSession;",
        ">;"
    }
.end annotation


# instance fields
.field private final taskListUseCaseProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TaskListUseCase;",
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
            "Lcom/honeyspace/gesture/usecase/TaskListUseCase;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession_MembersInjector;->taskListUseCaseProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TaskListUseCase;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/gesture/session/AnimationSession;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/session/AnimationSession_MembersInjector;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/session/AnimationSession_MembersInjector;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectTaskListUseCase(Lcom/honeyspace/gesture/session/AnimationSession;Lcom/honeyspace/gesture/usecase/TaskListUseCase;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskListUseCase:Lcom/honeyspace/gesture/usecase/TaskListUseCase;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/gesture/session/AnimationSession;)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession_MembersInjector;->taskListUseCaseProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/usecase/TaskListUseCase;

    invoke-static {p1, p0}, Lcom/honeyspace/gesture/session/AnimationSession_MembersInjector;->injectTaskListUseCase(Lcom/honeyspace/gesture/session/AnimationSession;Lcom/honeyspace/gesture/usecase/TaskListUseCase;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/session/AnimationSession_MembersInjector;->injectMembers(Lcom/honeyspace/gesture/session/AnimationSession;)V

    return-void
.end method
