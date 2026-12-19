.class public final Lic/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lic/a;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/ui/common/tips/TaskbarTips;

.field public final h:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/tips/TaskbarTips;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lic/u;->e:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    const-string p1, "HotseatOnTaskbarDragOperator"

    iput-object p1, p0, Lic/u;->h:Ljava/lang/String;

    return-void
.end method

.method public static c(Landroid/view/View;)Lcom/honeyspace/sdk/source/entity/IconItem;
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lfc/i;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lfc/i;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move-object v2, v0

    goto :goto_3

    :cond_2
    :goto_1
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Lyc/g;

    if-eqz v0, :cond_3

    check-cast p0, Lyc/g;

    goto :goto_2

    :cond_3
    move-object p0, v2

    :goto_2
    if-eqz p0, :cond_4

    iget-object v2, p0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    :cond_4
    :goto_3
    return-object v2
.end method


# virtual methods
.method public final a(Landroid/view/DragEvent;)Z
    .locals 0

    const-string p0, "event"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public final b(Landroid/view/View;ILandroid/graphics/PointF;)Z
    .locals 5

    const-string p2, "view"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lic/u;->c(Landroid/view/View;)Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p2

    instance-of p3, p2, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v0, 0x0

    if-nez p3, :cond_0

    instance-of p3, p2, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-nez p3, :cond_0

    return v0

    :cond_0
    new-instance p3, Landroid/content/Intent;

    invoke-direct {p3}, Landroid/content/Intent;-><init>()V

    invoke-static {p1}, Lic/u;->c(Landroid/view/View;)Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/high16 v3, 0x4000000

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-static {v2, v0, v4, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    const-string v2, "{\n                Pendin\u2026          )\n            }"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    const-string v4, "{\n                Pendin\u2026_IMMUTABLE)\n            }"

    if-eqz v2, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-static {v2, v0, v1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    invoke-static {v1, v0, v2, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    const-string v2, "android.intent.extra.PENDING_INTENT"

    invoke-virtual {p3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.USER"

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {p3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-static {p1}, Lic/u;->c(Landroid/view/View;)Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    const-string v3, ""

    if-eqz v2, :cond_3

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "{\n                item.c\u2026packageName\n            }"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v2, :cond_4

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5

    :cond_4
    move-object v1, v3

    :cond_5
    :goto_1
    const-string v2, "android.intent.extra.PACKAGE_NAME"

    invoke-virtual {p3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p1}, Lic/u;->c(Landroid/view/View;)Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v2, :cond_6

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getShortcutId()Ljava/lang/String;

    move-result-object v3

    :cond_6
    const-string v1, "android.intent.extra.shortcut.ID"

    invoke-virtual {p3, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "taskbar"

    invoke-static {p3, v1}, Lcom/honeyspace/common/utils/IntentExtensionKt;->putExtraForDnDSaLogging(Landroid/content/Intent;Ljava/lang/String;)V

    new-instance v1, Lob/a;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lob/a;-><init>(Landroid/view/View;I)V

    new-instance v3, Landroid/content/ClipDescription;

    invoke-interface {p2}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    instance-of p2, p2, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz p2, :cond_7

    new-array p2, v2, [Ljava/lang/String;

    sget-object v2, Lcom/android/systemui/shared/launcher/ClipDescriptionCompat;->MIMETYPE_APPLICATION_ACTIVITY:Ljava/lang/String;

    aput-object v2, p2, v0

    goto :goto_2

    :cond_7
    new-array p2, v2, [Ljava/lang/String;

    sget-object v2, Lcom/android/systemui/shared/launcher/ClipDescriptionCompat;->MIMETYPE_APPLICATION_SHORTCUT:Ljava/lang/String;

    aput-object v2, p2, v0

    :goto_2
    invoke-direct {v3, v4, p2}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    new-instance p2, Landroid/content/ClipData;

    new-instance v0, Landroid/content/ClipData$Item;

    invoke-direct {v0, p3}, Landroid/content/ClipData$Item;-><init>(Landroid/content/Intent;)V

    invoke-direct {p2, v3, v0}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    const/4 p3, 0x0

    const/16 v0, 0xb00

    invoke-virtual {p1, p2, v1, p3, v0}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result p2

    iget-object p0, p0, Lic/u;->e:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tips/TaskbarTips;->hide()V

    if-eqz p2, :cond_8

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_8
    return p2
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lic/u;->h:Ljava/lang/String;

    return-object p0
.end method
