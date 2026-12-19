.class public final Lcom/honeyspace/ui/common/tips/TaskbarTips_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/ui/common/tips/TaskbarTips;",
        ">;"
    }
.end annotation


# instance fields
.field private final taskbarUtilProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/util/TaskbarUtil;",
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
            "Lcom/honeyspace/ui/common/util/TaskbarUtil;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips_MembersInjector;->taskbarUtilProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/util/TaskbarUtil;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/ui/common/tips/TaskbarTips;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/tips/TaskbarTips_MembersInjector;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/tips/TaskbarTips_MembersInjector;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectTaskbarUtil(Lcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips;->taskbarUtil:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/ui/common/tips/TaskbarTips;)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/tips/TaskbarTips_MembersInjector;->taskbarUtilProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/tips/TaskbarTips_MembersInjector;->injectTaskbarUtil(Lcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/tips/TaskbarTips;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/tips/TaskbarTips_MembersInjector;->injectMembers(Lcom/honeyspace/ui/common/tips/TaskbarTips;)V

    return-void
.end method
