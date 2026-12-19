.class final Lcom/honeyspace/ui/common/quickoption/NotificationManager$_updateQuickOptionPopup$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/NotificationManager;-><init>()V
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


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/quickoption/NotificationManager$_updateQuickOptionPopup$1;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/NotificationManager$_updateQuickOptionPopup$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/NotificationManager$_updateQuickOptionPopup$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/NotificationManager$_updateQuickOptionPopup$1;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/NotificationManager$_updateQuickOptionPopup$1;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Landroid/service/notification/StatusBarNotification;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/quickoption/NotificationManager$_updateQuickOptionPopup$1;->invoke(Landroid/service/notification/StatusBarNotification;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Landroid/service/notification/StatusBarNotification;)V
    .locals 0

    .line 1
    const-string p0, "it"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
