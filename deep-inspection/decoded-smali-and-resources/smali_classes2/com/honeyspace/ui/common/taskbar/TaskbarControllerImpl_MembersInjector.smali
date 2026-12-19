.class public final Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;",
        ">;"
    }
.end annotation


# instance fields
.field private final honeySpaceManagerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySpaceManager;",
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
            "Lcom/honeyspace/sdk/HoneySpaceManager;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl_MembersInjector;->honeySpaceManagerProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySpaceManager;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl_MembersInjector;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl_MembersInjector;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectHoneySpaceManager(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lcom/honeyspace/sdk/HoneySpaceManager;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->honeySpaceManager:Lcom/honeyspace/sdk/HoneySpaceManager;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl_MembersInjector;->honeySpaceManagerProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySpaceManager;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl_MembersInjector;->injectHoneySpaceManager(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lcom/honeyspace/sdk/HoneySpaceManager;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl_MembersInjector;->injectMembers(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)V

    return-void
.end method
