.class final Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$populateAndShow$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->populateAndShow(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/entity/HoneyPot;Lum/a;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZLcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/ui/common/quickoption/NotificationManager;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/BackgroundUtils;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic $honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field final synthetic this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$populateAndShow$1;->this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$populateAndShow$1;->$honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/service/notification/StatusBarNotification;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$populateAndShow$1;->invoke(Landroid/service/notification/StatusBarNotification;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Landroid/service/notification/StatusBarNotification;)V
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$populateAndShow$1;->this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$populateAndShow$1;->$honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0, p1, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->showNextNotification(Landroid/service/notification/StatusBarNotification;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    return-void
.end method
