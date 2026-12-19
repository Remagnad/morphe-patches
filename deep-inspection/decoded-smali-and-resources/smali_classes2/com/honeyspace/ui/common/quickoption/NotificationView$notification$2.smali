.class final Lcom/honeyspace/ui/common/quickoption/NotificationView$notification$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/NotificationView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/quickoption/NotificationView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/quickoption/NotificationView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/NotificationView$notification$2;->this$0:Lcom/honeyspace/ui/common/quickoption/NotificationView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/service/notification/StatusBarNotification;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/NotificationView$notification$2;->this$0:Lcom/honeyspace/ui/common/quickoption/NotificationView;

    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/NotificationView;->access$getBinding(Lcom/honeyspace/ui/common/quickoption/NotificationView;)Lcom/honeyspace/ui/common/databinding/QuickoptionNotificationBinding;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/databinding/QuickoptionNotificationBinding;->getNotification()Landroid/service/notification/StatusBarNotification;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/NotificationView$notification$2;->invoke()Landroid/service/notification/StatusBarNotification;

    move-result-object p0

    return-object p0
.end method
