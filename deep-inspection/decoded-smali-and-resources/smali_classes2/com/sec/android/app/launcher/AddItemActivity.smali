.class public final Lcom/sec/android/app/launcher/AddItemActivity;
.super Lgl/a0;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# static fields
.field public static final synthetic y:I


# instance fields
.field public generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final j:Ljava/lang/String;

.field public k:Lw8/h;

.field public l:Landroid/content/pm/LauncherApps$PinItemRequest;

.field public final m:Lmm/j;

.field public final n:Lmm/j;

.field public final o:Lmm/j;

.field public final p:Lmm/j;

.field public final q:Lmm/j;

.field public final r:Lmm/j;

.field public final s:Lmm/j;

.field public saLogging:Lcom/honeyspace/common/log/SALogging;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public samsungWidgetSupportedSpans:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final t:Lmm/j;

.field public final u:Lmm/j;

.field public final v:Lmm/j;

.field public final w:Lmm/j;

.field public x:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lgl/a0;-><init>()V

    const-string v0, "AddItemActivity"

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->j:Ljava/lang/String;

    new-instance v0, Lgl/b;

    invoke-direct {v0, p0}, Lgl/b;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->m:Lmm/j;

    new-instance v0, Lgl/e;

    const/4 v1, 0x6

    invoke-direct {v0, p0, v1}, Lgl/e;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->n:Lmm/j;

    new-instance v0, Lgl/e;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lgl/e;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->o:Lmm/j;

    new-instance v0, Lgl/e;

    const/16 v1, 0x9

    invoke-direct {v0, p0, v1}, Lgl/e;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->p:Lmm/j;

    new-instance v0, Lgl/e;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, Lgl/e;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->q:Lmm/j;

    new-instance v0, Lgl/e;

    const/4 v1, 0x5

    invoke-direct {v0, p0, v1}, Lgl/e;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->r:Lmm/j;

    new-instance v0, Lgl/e;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lgl/e;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->s:Lmm/j;

    new-instance v0, Lgl/e;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lgl/e;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->t:Lmm/j;

    new-instance v0, Lgl/e;

    const/4 v1, 0x7

    invoke-direct {v0, p0, v1}, Lgl/e;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->u:Lmm/j;

    new-instance v0, Lgl/e;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lgl/e;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->v:Lmm/j;

    new-instance v0, Lgl/e;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lgl/e;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->w:Lmm/j;

    const-string v0, ""

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->x:Ljava/lang/String;

    return-void
.end method

.method public static h(Lcom/sec/android/app/launcher/AddItemActivity;Landroid/appwidget/AppWidgetProviderInfo;Landroid/view/View;Landroid/view/View;)Z
    .locals 6

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$providerInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$widgetPreview"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->s:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->q()V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    :cond_0
    iget-object v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/sec/android/app/launcher/AddItemActivity;->m(Landroid/appwidget/AppWidgetProviderInfo;)[I

    move-result-object v2

    aget v2, v2, v1

    invoke-virtual {p0, p1}, Lcom/sec/android/app/launcher/AddItemActivity;->m(Landroid/appwidget/AppWidgetProviderInfo;)[I

    move-result-object v3

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-virtual {p1}, Landroid/appwidget/AppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result p1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ";"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Landroid/content/ClipData;

    new-array v2, v4, [Ljava/lang/String;

    aput-object p1, v2, v1

    new-instance p1, Landroid/content/ClipData$Item;

    const-string v1, ""

    invoke-direct {p1, v1}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;)V

    const-string v1, "add_widget_from_add_item_activity"

    invoke-direct {v0, v1, v2, p1}, Landroid/content/ClipData;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;Landroid/content/ClipData$Item;)V

    new-instance p1, Lob/a;

    const/4 v1, 0x4

    invoke-direct {p1, p2, v1}, Lob/a;-><init>(Landroid/view/View;I)V

    iget-object p2, p0, Lcom/sec/android/app/launcher/AddItemActivity;->t:Lmm/j;

    invoke-virtual {p2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->setClipDataView(Landroid/view/View;)V

    const-string p2, "it"

    invoke-static {p3, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p3, v0, p1}, Lcom/sec/android/app/launcher/AddItemActivity;->r(Landroid/view/View;Landroid/content/ClipData;Lob/a;)V

    invoke-virtual {p0, v4}, Lcom/sec/android/app/launcher/AddItemActivity;->n(Z)V

    move v1, v4

    :goto_0
    return v1
.end method

.method public static final j(Lcom/sec/android/app/launcher/AddItemActivity;)Lgl/g;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->m:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lgl/g;

    return-object p0
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final i(Landroid/os/Bundle;)V
    .locals 6

    iget-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->l:Landroid/content/pm/LauncherApps$PinItemRequest;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getRequestType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/android/app/launcher/AddItemActivity;->u:Lmm/j;

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2

    iget-object p1, p0, Lcom/sec/android/app/launcher/AddItemActivity;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    const-string v1, "shortcutDataSource"

    const/4 v4, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {v0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v5

    invoke-interface {p1, v5}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->addShortcutInfo(Landroid/content/pm/ShortcutInfo;)V

    iget-object p1, p0, Lcom/sec/android/app/launcher/AddItemActivity;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    if-eqz p1, :cond_0

    invoke-virtual {v0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->setPendingShortcutInfo(Landroid/content/pm/ShortcutInfo;)V

    invoke-virtual {v0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Add shortcut info: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;

    invoke-static {p0, v4, v3, v4}, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->acceptRequest$default(Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;Landroid/os/Bundle;ILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_2
    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->acceptRequest(Landroid/os/Bundle;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public final k()Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->q:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-object p0
.end method

.method public final l(Landroid/content/pm/ShortcutInfo;)Landroid/content/Intent;
    .locals 2

    new-instance p0, Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    invoke-direct {p0, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "com.android.launcher3.DEEP_SHORTCUT"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getPackage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    const/high16 v0, 0x10200000

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p0

    const-string v0, "shortcut_id"

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v0

    const-string v1, "userid"

    invoke-virtual {p0, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getActivity()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    const-string p1, "Intent(Intent.ACTION_MAI\u2026nt(shortcutInfo.activity)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final m(Landroid/appwidget/AppWidgetProviderInfo;)[I
    .locals 12

    iget-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->w:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/utils/CoverSyncHelper;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    sget-object v5, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v1, v5, :cond_1

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->k()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellXForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->k()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->k()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    :goto_0
    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v0, v2, v3, v4}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    if-ne v0, v5, :cond_3

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->k()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellYForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->k()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lcom/sec/android/app/launcher/AddItemActivity;->k()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :goto_1
    iget-object v5, p0, Lcom/sec/android/app/launcher/AddItemActivity;->samsungWidgetSupportedSpans:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    if-eqz v5, :cond_b

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v1, v0}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v5, p0, p1, v4}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;->loadSupportedSpans(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;Landroid/graphics/Point;)V

    sget-object v6, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->INSTANCE:Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;

    iget v8, p1, Landroid/appwidget/AppWidgetProviderInfo;->minWidth:I

    iget v9, p1, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v1, v0}, Landroid/graphics/Point;-><init>(II)V

    const/4 v11, 0x0

    move-object v7, p0

    invoke-virtual/range {v6 .. v11}, Lcom/honeyspace/ui/common/widget/WidgetSpanUtil;->getSpan(Landroid/content/Context;IILandroid/graphics/Point;Z)[I

    move-result-object p0

    aget v4, p0, v2

    aget p0, p0, v3

    iget v5, p1, Landroid/appwidget/AppWidgetProviderInfo;->targetCellWidth:I

    iget p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->targetCellHeight:I

    if-gt v4, v5, :cond_4

    if-gt v5, v1, :cond_4

    move v6, v3

    goto :goto_2

    :cond_4
    move v6, v2

    :goto_2
    const/4 v7, 0x2

    if-eqz v6, :cond_8

    if-gt p0, p1, :cond_5

    if-gt p1, v0, :cond_5

    move v6, v3

    goto :goto_3

    :cond_5
    move v6, v2

    :goto_3
    if-eqz v6, :cond_8

    new-array p0, v7, [I

    if-le v1, v5, :cond_6

    move v1, v5

    :cond_6
    aput v1, p0, v2

    if-le v0, p1, :cond_7

    move v0, p1

    :cond_7
    aput v0, p0, v3

    goto :goto_4

    :cond_8
    new-array p1, v7, [I

    if-le v1, v4, :cond_9

    move v1, v4

    :cond_9
    aput v1, p1, v2

    if-le v0, p0, :cond_a

    move v0, p0

    :cond_a
    aput v0, p1, v3

    move-object p0, p1

    :goto_4
    return-object p0

    :cond_b
    const-string p0, "samsungWidgetSupportedSpans"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method

.method public final n(Z)V
    .locals 10

    iget-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/sec/android/app/launcher/AddItemActivity;->l:Landroid/content/pm/LauncherApps$PinItemRequest;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/content/pm/LauncherApps$PinItemRequest;->getRequestType()I

    move-result v1

    if-ne v1, v2, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    const-string v1, "106"

    goto :goto_1

    :cond_1
    const-string v1, "107"

    :goto_1
    move-object v3, v1

    const-string v4, "1041"

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v2, 0x2

    :goto_2
    int-to-long v5, v2

    const/4 p1, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x30

    const/4 v9, 0x0

    move-object v1, p0

    move-object v2, v3

    move-object v3, v4

    move-wide v4, v5

    move-object v6, p1

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :cond_3
    const-string p0, "saLogging"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final o(Landroid/widget/Button;)V
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->fontScale:F

    invoke-virtual {p1}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    div-float/2addr v1, p0

    const p0, 0x3f99999a    # 1.2f

    cmpl-float v2, v0, p0

    if-lez v2, :cond_0

    move v0, p0

    :cond_0
    const/4 p0, 0x1

    mul-float/2addr v1, v0

    invoke-virtual {p1, p0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 28

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroidx/fragment/app/d0;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.content.pm.extra.PIN_ITEM_REQUEST"

    const-class v3, Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/LauncherApps$PinItemRequest;

    iput-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->l:Landroid/content/pm/LauncherApps$PinItemRequest;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_1
    const-string v1, "onCreate"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->u:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;

    iget-object v4, v0, Lcom/sec/android/app/launcher/AddItemActivity;->l:Landroid/content/pm/LauncherApps$PinItemRequest;

    invoke-virtual {v1, v4}, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;->setRequest(Landroid/content/pm/LauncherApps$PinItemRequest;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v4, 0x50

    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float v5, v5

    const/16 v6, 0xa0

    int-to-float v7, v6

    div-float/2addr v5, v7

    int-to-float v7, v4

    div-float/2addr v7, v5

    float-to-int v5, v7

    const/16 v7, 0x1df

    if-gt v5, v7, :cond_2

    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f09000f

    invoke-virtual {v5, v7, v4, v3}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v4

    float-to-int v4, v4

    goto :goto_1

    :cond_2
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f070044

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    :goto_1
    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-static {v1}, Lw8/h;->e(Landroid/view/LayoutInflater;)Lw8/h;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    iget-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->l:Landroid/content/pm/LauncherApps$PinItemRequest;

    const/4 v4, 0x0

    const-string v5, "binding"

    if-eqz v1, :cond_22

    invoke-virtual {v1}, Landroid/content/pm/LauncherApps$PinItemRequest;->getRequestType()I

    move-result v1

    if-eq v1, v3, :cond_1b

    const/4 v7, 0x2

    if-eq v1, v7, :cond_3

    goto/16 :goto_d

    :cond_3
    iget-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->l:Landroid/content/pm/LauncherApps$PinItemRequest;

    if-eqz v1, :cond_1f

    invoke-virtual {v1, v0}, Landroid/content/pm/LauncherApps$PinItemRequest;->getAppWidgetProviderInfo(Landroid/content/Context;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    if-nez v1, :cond_4

    goto/16 :goto_d

    :cond_4
    iget v8, v1, Landroid/appwidget/AppWidgetProviderInfo;->previewLayout:I

    if-eqz v8, :cond_5

    move v8, v3

    goto :goto_2

    :cond_5
    move v8, v2

    :goto_2
    if-nez v8, :cond_7

    iget v8, v1, Landroid/appwidget/AppWidgetProviderInfo;->previewImage:I

    if-nez v8, :cond_6

    goto :goto_3

    :cond_6
    :try_start_0
    invoke-virtual {v1, v0, v2}, Landroid/appwidget/AppWidgetProviderInfo;->loadPreviewImage(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    :cond_7
    :goto_3
    move-object v8, v4

    :goto_4
    if-eqz v8, :cond_9

    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v7, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v7, :cond_8

    iget-object v7, v7, Lw8/h;->l:Ljava/lang/Object;

    check-cast v7, Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto/16 :goto_c

    :cond_8
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_9
    new-instance v8, Lgl/f;

    invoke-direct {v8, v0}, Lgl/f;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;)V

    iget v9, v1, Landroid/appwidget/AppWidgetProviderInfo;->previewLayout:I

    iput v9, v1, Landroid/appwidget/AppWidgetProviderInfo;->initialLayout:I

    iget-object v9, v0, Lcom/sec/android/app/launcher/AddItemActivity;->l:Landroid/content/pm/LauncherApps$PinItemRequest;

    if-eqz v9, :cond_a

    invoke-virtual {v9}, Landroid/content/pm/LauncherApps$PinItemRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v9

    if-eqz v9, :cond_a

    const-string v10, "appWidgetPreview"

    invoke-virtual {v9, v10}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    instance-of v11, v11, Landroid/widget/RemoteViews;

    if-eqz v11, :cond_a

    invoke-virtual {v9, v10}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    const-string v10, "null cannot be cast to non-null type android.widget.RemoteViews"

    invoke-static {v9, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Landroid/widget/RemoteViews;

    goto :goto_5

    :cond_a
    move-object v9, v4

    :goto_5
    const/4 v10, -0x1

    invoke-virtual {v8, v10, v1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setAppWidget(ILandroid/appwidget/AppWidgetProviderInfo;)V

    invoke-virtual {v8, v9}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->updateAppWidget(Landroid/widget/RemoteViews;)V

    invoke-virtual {v8, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {v8, v2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    iget-object v9, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v9, :cond_1a

    iget-object v9, v9, Lw8/h;->l:Ljava/lang/Object;

    check-cast v9, Landroid/widget/LinearLayout;

    invoke-virtual {v9, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v9, v0, Lcom/sec/android/app/launcher/AddItemActivity;->p:Lmm/j;

    invoke-virtual {v9}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWorkspaceScreenSize()Landroid/graphics/Point;

    move-result-object v10

    sget-object v11, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->Companion:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$Companion;

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$Companion;->getEMPTY_SIZE()Landroid/graphics/Point;

    move-result-object v12

    invoke-static {v10, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_b

    const-string v10, "Workspace is not loaded. Use maximum screen size in AddItemActivity."

    invoke-static {v8, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v10

    iget v10, v10, Landroid/content/res/Configuration;->densityDpi:I

    div-int/2addr v10, v6

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->screenWidthDp:I

    mul-int/2addr v6, v10

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v12

    iget v12, v12, Landroid/content/res/Configuration;->screenHeightDp:I

    mul-int/2addr v12, v10

    new-instance v10, Landroid/graphics/Point;

    invoke-direct {v10, v6, v12}, Landroid/graphics/Point;-><init>(II)V

    :cond_b
    move-object/from16 v16, v10

    invoke-virtual {v9}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v6

    move-object v13, v6

    check-cast v13, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    invoke-virtual {v0, v1}, Lcom/sec/android/app/launcher/AddItemActivity;->m(Landroid/appwidget/AppWidgetProviderInfo;)[I

    move-result-object v6

    aget v14, v6, v2

    invoke-virtual {v0, v1}, Lcom/sec/android/app/launcher/AddItemActivity;->m(Landroid/appwidget/AppWidgetProviderInfo;)[I

    move-result-object v6

    aget v15, v6, v3

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$Companion;->getEMPTY_SIZE()Landroid/graphics/Point;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x10

    const/16 v20, 0x0

    invoke-static/range {v13 .. v20}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWidgetSizePx$default(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;IILandroid/graphics/Point;Landroid/graphics/Point;ZILjava/lang/Object;)Landroid/util/Size;

    move-result-object v6

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_18

    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v9

    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f07003f

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v10

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v11

    iget v11, v11, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr v11, v10

    iget-object v10, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v10, :cond_17

    iget-object v10, v10, Lw8/h;->l:Ljava/lang/Object;

    check-cast v10, Landroid/widget/LinearLayout;

    const-string v12, "binding.itemContainer"

    invoke-static {v10, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    instance-of v13, v10, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v13, :cond_c

    check-cast v10, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_6

    :cond_c
    move-object v10, v4

    :goto_6
    if-eqz v10, :cond_d

    iget v10, v10, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_7

    :cond_d
    move v10, v2

    :goto_7
    sub-int/2addr v11, v10

    iget-object v10, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v10, :cond_16

    iget-object v10, v10, Lw8/h;->l:Ljava/lang/Object;

    check-cast v10, Landroid/widget/LinearLayout;

    invoke-static {v10, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    instance-of v12, v10, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v12, :cond_e

    check-cast v10, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_8

    :cond_e
    move-object v10, v4

    :goto_8
    if-eqz v10, :cond_f

    iget v10, v10, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    goto :goto_9

    :cond_f
    move v10, v2

    :goto_9
    sub-int/2addr v11, v10

    iget-object v10, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v10, :cond_15

    iget-object v10, v10, Lw8/h;->l:Ljava/lang/Object;

    check-cast v10, Landroid/widget/LinearLayout;

    invoke-virtual {v10}, Landroid/view/View;->getPaddingLeft()I

    move-result v10

    sub-int/2addr v11, v10

    iget-object v10, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v10, :cond_14

    iget-object v10, v10, Lw8/h;->l:Ljava/lang/Object;

    check-cast v10, Landroid/widget/LinearLayout;

    invoke-virtual {v10}, Landroid/view/View;->getPaddingRight()I

    move-result v10

    sub-int/2addr v11, v10

    const/high16 v10, 0x3f800000    # 1.0f

    if-ge v11, v9, :cond_10

    int-to-float v11, v11

    int-to-float v9, v9

    div-float/2addr v11, v9

    goto :goto_a

    :cond_10
    move v11, v10

    :goto_a
    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v11

    float-to-int v9, v9

    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v11

    float-to-int v6, v6

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    iput v9, v11, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    iput v6, v11, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v8, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    if-eqz v11, :cond_18

    invoke-virtual {v8}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    const v13, 0x7f070061

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v12

    mul-int/2addr v12, v7

    sub-int/2addr v9, v12

    sub-int/2addr v6, v12

    if-ltz v9, :cond_18

    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    iget v7, v7, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ltz v7, :cond_18

    if-ltz v6, :cond_18

    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    iget v7, v7, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-gez v7, :cond_11

    goto :goto_b

    :cond_11
    int-to-float v7, v9

    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    iget v9, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v9, v9

    div-float/2addr v7, v9

    int-to-float v6, v6

    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    iget v9, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float v9, v9

    div-float/2addr v6, v9

    cmpl-float v9, v7, v6

    if-lez v9, :cond_12

    move v7, v6

    :cond_12
    cmpl-float v6, v10, v7

    if-lez v6, :cond_13

    move v10, v7

    :cond_13
    invoke-virtual {v11, v10}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v11, v10}, Landroid/view/View;->setScaleY(F)V

    goto :goto_b

    :cond_14
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_15
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_16
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_17
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_18
    :goto_b
    move-object v6, v8

    :goto_c
    iget-object v7, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v7, :cond_19

    iget-object v7, v7, Lw8/h;->l:Ljava/lang/Object;

    check-cast v7, Landroid/widget/LinearLayout;

    new-instance v8, Lcom/honeyspace/ui/common/quickoption/b;

    const/4 v9, 0x4

    invoke-direct {v8, v0, v1, v6, v9}, Lcom/honeyspace/ui/common/quickoption/b;-><init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/appwidget/AppWidgetProviderInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "providerInfo.loadLabel(packageManager)"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v0, Lcom/sec/android/app/launcher/AddItemActivity;->x:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/android/app/launcher/AddItemActivity;->m(Landroid/appwidget/AppWidgetProviderInfo;)[I

    move-result-object v7

    aget v7, v7, v2

    invoke-virtual {v0, v1}, Lcom/sec/android/app/launcher/AddItemActivity;->m(Landroid/appwidget/AppWidgetProviderInfo;)[I

    move-result-object v1

    aget v1, v1, v3

    invoke-virtual {v0, v7, v1, v6}, Lcom/sec/android/app/launcher/AddItemActivity;->p(IILjava/lang/String;)V

    goto/16 :goto_d

    :cond_19
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_1a
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_1b
    iget-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->l:Landroid/content/pm/LauncherApps$PinItemRequest;

    if-eqz v1, :cond_1f

    invoke-virtual {v1}, Landroid/content/pm/LauncherApps$PinItemRequest;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v1

    if-nez v1, :cond_1c

    goto/16 :goto_d

    :cond_1c
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f07005a

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    invoke-virtual {v1}, Landroid/content/pm/ShortcutInfo;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v0, Lcom/sec/android/app/launcher/AddItemActivity;->x:Ljava/lang/String;

    new-instance v8, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-direct {v8, v0, v4}, Lcom/honeyspace/ui/common/iconview/IconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance v9, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v8}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    iget-object v11, v0, Lcom/sec/android/app/launcher/AddItemActivity;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    if-eqz v11, :cond_1e

    invoke-interface {v11, v1}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->getShortcutIcon(Landroid/content/pm/ShortcutInfo;)Landroid/graphics/Bitmap;

    move-result-object v11

    invoke-direct {v9, v10, v11}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {v8, v9}, Lcom/honeyspace/ui/common/iconview/IconView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object v10, v6

    invoke-virtual {v8}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v11

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x7f7c

    const/16 v27, 0x0

    invoke-direct/range {v10 .. v27}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    invoke-virtual {v8, v6}, Lcom/honeyspace/ui/common/iconview/IconView;->setIconStyle(Lcom/honeyspace/sdk/source/entity/IconStyle;)V

    iget-object v6, v0, Lcom/sec/android/app/launcher/AddItemActivity;->x:Ljava/lang/String;

    invoke-virtual {v8, v6}, Lcom/honeyspace/ui/common/iconview/IconView;->setLabel(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v6, :cond_1d

    iget-object v6, v6, Lw8/h;->l:Ljava/lang/Object;

    check-cast v6, Landroid/widget/LinearLayout;

    invoke-virtual {v6, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v6, v0, Lcom/sec/android/app/launcher/AddItemActivity;->x:Ljava/lang/String;

    invoke-virtual {v0, v3, v3, v6}, Lcom/sec/android/app/launcher/AddItemActivity;->p(IILjava/lang/String;)V

    new-instance v6, Lcom/honeyspace/ui/common/quickoption/b;

    const/4 v7, 0x3

    invoke-direct {v6, v0, v8, v1, v7}, Lcom/honeyspace/ui/common/quickoption/b;-><init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v8, v6}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_d

    :cond_1d
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_1e
    const-string v0, "shortcutDataSource"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_1f
    :goto_d
    iget-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v1, :cond_21

    iget-object v1, v1, Lw8/h;->i:Ljava/lang/Object;

    check-cast v1, Landroid/widget/Button;

    const-string v6, "binding.addButton"

    invoke-static {v1, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/sec/android/app/launcher/AddItemActivity;->o(Landroid/widget/Button;)V

    iget-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v1, :cond_20

    iget-object v1, v1, Lw8/h;->k:Ljava/lang/Object;

    check-cast v1, Landroid/widget/Button;

    const-string v6, "binding.cancelButton"

    invoke-static {v1, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/sec/android/app/launcher/AddItemActivity;->o(Landroid/widget/Button;)V

    goto :goto_e

    :cond_20
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_21
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_22
    :goto_e
    iget-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Lw8/h;->d()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/a;->setContentView(Landroid/view/View;)V

    iget-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz v1, :cond_29

    sget-object v6, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getBUTTON_BACKGROUND_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v6

    invoke-interface {v1, v6}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_23

    goto :goto_f

    :cond_23
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_26

    :goto_f
    iget-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v1, :cond_25

    iget-object v1, v1, Lw8/h;->i:Ljava/lang/Object;

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1, v3}, Landroid/widget/Button;->semSetButtonShapeEnabled(Z)V

    iget-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v1, :cond_24

    iget-object v1, v1, Lw8/h;->k:Ljava/lang/Object;

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1, v3}, Landroid/widget/Button;->semSetButtonShapeEnabled(Z)V

    goto :goto_10

    :cond_24
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_25
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_26
    :goto_10
    iget-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v1, :cond_28

    iget-object v1, v1, Lw8/h;->i:Ljava/lang/Object;

    check-cast v1, Landroid/widget/Button;

    new-instance v6, Lgl/a;

    invoke-direct {v6, v0, v2}, Lgl/a;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V

    invoke-virtual {v1, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v1, :cond_27

    iget-object v1, v1, Lw8/h;->k:Ljava/lang/Object;

    check-cast v1, Landroid/widget/Button;

    new-instance v2, Lgl/a;

    invoke-direct {v2, v0, v3}, Lgl/a;-><init>(Lcom/sec/android/app/launcher/AddItemActivity;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_27
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_28
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_29
    const-string v0, "globalSettingsDataSource"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_2a
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method

.method public final p(IILjava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->k:Lw8/h;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lw8/h;->l:Ljava/lang/Object;

    check-cast v0, Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const/4 v2, 0x1

    new-array v2, v2, [I

    const v3, 0x1010036

    const/4 v4, 0x0

    aput v3, v2, v4

    invoke-virtual {p0, v2}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    const-string v2, "context.obtainStyledAttr\u2026lorPrimary)\n            )"

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    const/16 v3, 0x190

    invoke-static {v2, v3, v4}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p0, v4, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\n"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " x "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x4

    invoke-virtual {v1, p0}, Landroid/view/View;->setTextAlignment(I)V

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f070042

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    invoke-virtual {v1, v4, p0, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f070043

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v1, v4, p0}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_0
    const-string p0, "binding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final q()V
    .locals 5

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f130075

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "resources.getString(R.st\u2026ot_add_app_to_homescreen)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/sec/android/app/launcher/AddItemActivity;->x:Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(format, *args)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public final r(Landroid/view/View;Landroid/content/ClipData;Lob/a;)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.HOME"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "Intent(Intent.ACTION_MAI\u2026t.FLAG_ACTIVITY_NEW_TASK)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/16 v2, 0x300

    invoke-virtual {p1, p2, p3, v1, v2}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    iget-object p1, p0, Lcom/sec/android/app/launcher/AddItemActivity;->l:Landroid/content/pm/LauncherApps$PinItemRequest;

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/pm/LauncherApps$PinItemRequest;->getRequestType()I

    move-result p1

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    goto :goto_0

    :cond_0
    move p3, p2

    :goto_0
    if-eqz p3, :cond_1

    invoke-virtual {p0, v1}, Lcom/sec/android/app/launcher/AddItemActivity;->i(Landroid/os/Bundle;)V

    :cond_1
    const p1, 0x10a0001

    invoke-static {p0, p2, p1}, Landroid/app/ActivityOptions;->makeCustomAnimation(Landroid/content/Context;II)Landroid/app/ActivityOptions;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/sec/android/app/launcher/AddItemActivity;->r:Lmm/j;

    invoke-virtual {p1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object p2, Lcom/honeyspace/sdk/HomeScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

    invoke-interface {p1, p2}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method
