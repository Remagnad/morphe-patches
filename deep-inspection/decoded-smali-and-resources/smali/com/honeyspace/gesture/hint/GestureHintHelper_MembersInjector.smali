.class public final Lcom/honeyspace/gesture/hint/GestureHintHelper_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/gesture/hint/GestureHintHelper;",
        ">;"
    }
.end annotation


# instance fields
.field private final systemUiProxyProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/systemui/SystemUiProxy;",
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
            "Lcom/honeyspace/sdk/systemui/SystemUiProxy;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper_MembersInjector;->systemUiProxyProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/systemui/SystemUiProxy;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/gesture/hint/GestureHintHelper;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/gesture/hint/GestureHintHelper_MembersInjector;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/hint/GestureHintHelper_MembersInjector;-><init>(Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectSystemUiProxy(Lcom/honeyspace/gesture/hint/GestureHintHelper;Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/gesture/hint/GestureHintHelper;)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/hint/GestureHintHelper_MembersInjector;->systemUiProxyProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-static {p1, p0}, Lcom/honeyspace/gesture/hint/GestureHintHelper_MembersInjector;->injectSystemUiProxy(Lcom/honeyspace/gesture/hint/GestureHintHelper;Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/gesture/hint/GestureHintHelper;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/hint/GestureHintHelper_MembersInjector;->injectMembers(Lcom/honeyspace/gesture/hint/GestureHintHelper;)V

    return-void
.end method
