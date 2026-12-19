.class public final Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
        "Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;",
        ">;"
    }
.end annotation


# instance fields
.field private final quickOptionColorUtilsProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;",
            ">;"
        }
    .end annotation
.end field

.field private final saLoggingProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/log/SALogging;",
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
            "Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/log/SALogging;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup_MembersInjector;->quickOptionColorUtilsProvider:Ljavax/inject/Provider;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup_MembersInjector;->saLoggingProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/log/SALogging;",
            ">;)",
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup_MembersInjector;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup_MembersInjector;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v0
.end method

.method public static injectQuickOptionColorUtils(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionColorUtils:Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;

    return-void
.end method

.method public static injectSaLogging(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/common/log/SALogging;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->saLogging:Lcom/honeyspace/common/log/SALogging;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup_MembersInjector;->quickOptionColorUtilsProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup_MembersInjector;->injectQuickOptionColorUtils(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup_MembersInjector;->saLoggingProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup_MembersInjector;->injectSaLogging(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/common/log/SALogging;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup_MembersInjector;->injectMembers(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)V

    return-void
.end method
