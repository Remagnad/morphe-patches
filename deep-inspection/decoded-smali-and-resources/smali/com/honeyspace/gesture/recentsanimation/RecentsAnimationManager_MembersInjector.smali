.class public final Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;",
        ">;"
    }
.end annotation


# instance fields
.field private final pipProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/android/wm/shell/pip/d;",
            ">;"
        }
    .end annotation
.end field

.field private final roleComponentObserverProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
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
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/android/wm/shell/pip/d;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;->roleComponentObserverProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;->pipProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/android/wm/shell/pip/d;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectPip(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lcom/android/wm/shell/pip/d;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->pip:Lcom/android/wm/shell/pip/d;

    return-void
.end method

.method public static injectRoleComponentObserverProvider(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->roleComponentObserverProvider:Ljavax/inject/Provider;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;->roleComponentObserverProvider:Ljavax/inject/Provider;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;->injectRoleComponentObserverProvider(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Ljavax/inject/Provider;)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;->pipProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wm/shell/pip/d;

    invoke-static {p1, p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;->injectPip(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lcom/android/wm/shell/pip/d;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;->injectMembers(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)V

    return-void
.end method
