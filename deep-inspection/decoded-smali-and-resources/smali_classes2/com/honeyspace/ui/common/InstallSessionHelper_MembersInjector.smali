.class public final Lcom/honeyspace/ui/common/InstallSessionHelper_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/ui/common/InstallSessionHelper;",
        ">;"
    }
.end annotation


# instance fields
.field private final honeySystemSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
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
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/InstallSessionHelper_MembersInjector;->honeySystemSourceProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/ui/common/InstallSessionHelper;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/InstallSessionHelper_MembersInjector;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/InstallSessionHelper_MembersInjector;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectHoneySystemSource(Lcom/honeyspace/ui/common/InstallSessionHelper;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/InstallSessionHelper;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/ui/common/InstallSessionHelper;)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/InstallSessionHelper_MembersInjector;->honeySystemSourceProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/InstallSessionHelper_MembersInjector;->injectHoneySystemSource(Lcom/honeyspace/ui/common/InstallSessionHelper;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/InstallSessionHelper;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/InstallSessionHelper_MembersInjector;->injectMembers(Lcom/honeyspace/ui/common/InstallSessionHelper;)V

    return-void
.end method
