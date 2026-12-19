.class public final Lcom/honeyspace/ui/common/quickoption/StartActivityHelper;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final context:Landroid/content/Context;

.field private final launcherApps:Landroid/content/pm/LauncherApps;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/StartActivityHelper;->context:Landroid/content/Context;

    const-class v0, Landroid/content/pm/LauncherApps;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.content.pm.LauncherApps"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/content/pm/LauncherApps;

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/StartActivityHelper;->launcherApps:Landroid/content/pm/LauncherApps;

    return-void
.end method


# virtual methods
.method public final startDetailsActivityForInfo(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/graphics/Rect;Landroid/os/Bundle;)V
    .locals 6

    const-string v0, "App isn\'t installed."

    const-string v1, "info"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v2}, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->getComponentName(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Z)Landroid/content/ComponentName;

    move-result-object v3

    const/4 v4, 0x0

    :try_start_0
    iget-object v5, p0, Lcom/honeyspace/ui/common/quickoption/StartActivityHelper;->launcherApps:Landroid/content/pm/LauncherApps;

    invoke-virtual {v1, p1, v2}, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->getUserHandle(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Z)Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {v5, v3, p1, p2, p3}, Landroid/content/pm/LauncherApps;->startAppDetailsActivity(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/graphics/Rect;Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/StartActivityHelper;->context:Landroid/content/Context;

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :catch_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/StartActivityHelper;->context:Landroid/content/Context;

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
