.class public final Lcom/android/launcher3/SearchIndexProvider;
.super Lyh/a;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final r:Ljava/lang/String;

.field public static final s:Landroid/net/Uri;


# instance fields
.field public final l:Ljava/lang/String;

.field public final m:Landroid/net/Uri;

.field public final n:Lmm/j;

.field public final o:Lmm/j;

.field public final p:Lmm/j;

.field public final q:Lmm/j;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/launcher3/SearchIndexProvider;->r:Ljava/lang/String;

    const-string v0, "content://com.sec.android.app.launcher.settings/spaceChanged"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/launcher3/SearchIndexProvider;->s:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lyh/a;-><init>()V

    const-string v0, "SearchIndexProvider"

    iput-object v0, p0, Lcom/android/launcher3/SearchIndexProvider;->l:Ljava/lang/String;

    const-string v0, "content://com.samsung.android.settings.intelligence.search.provider.SettingSearchProvider"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "parse(\"content://$SETTING_SEARCH_PROVIDER_URL\")"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/launcher3/SearchIndexProvider;->m:Landroid/net/Uri;

    new-instance v0, Lt4/h;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lt4/h;-><init>(Lcom/android/launcher3/SearchIndexProvider;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/SearchIndexProvider;->n:Lmm/j;

    new-instance v0, Lt4/h;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lt4/h;-><init>(Lcom/android/launcher3/SearchIndexProvider;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/SearchIndexProvider;->o:Lmm/j;

    new-instance v0, Lt4/h;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lt4/h;-><init>(Lcom/android/launcher3/SearchIndexProvider;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/SearchIndexProvider;->p:Lmm/j;

    new-instance v0, Lt4/h;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lt4/h;-><init>(Lcom/android/launcher3/SearchIndexProvider;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/SearchIndexProvider;->q:Lmm/j;

    return-void
.end method


# virtual methods
.method public final call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 1

    const-string p2, "method"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p2

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result p3

    const/4 v0, 0x0

    if-eq p2, p3, :cond_0

    return-object v0

    :cond_0
    const-string p2, "requestSettingItemSearchIndexing"

    invoke-static {p2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p2, p0, Lcom/android/launcher3/SearchIndexProvider;->m:Landroid/net/Uri;

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->acquireContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object p1

    goto :goto_0

    :cond_1
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/android/launcher3/SearchIndexProvider;->n()V

    :cond_2
    return-object v0
.end method

.method public final f()Landroid/database/MatrixCursor;
    .locals 10

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v2, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-static {v0, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-interface {v0}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;->getHoneySpaceComponent()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v2, v3, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-class v4, Lq4/a0;

    invoke-static {v0, v4}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq4/a0;

    check-cast v0, Lgl/q;

    iget-object v0, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "queryNonIndexableKeys "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/launcher3/SearchIndexProvider;->n:Lmm/j;

    invoke-virtual {v4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v6, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getULTRA_POWER_SAVING_MODE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v7

    invoke-interface {v5, v7}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-eq v5, v3, :cond_1a

    :goto_0
    invoke-virtual {v4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getEMERGENCY_MODE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v7

    invoke-interface {v5, v7}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-nez v5, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-eq v5, v3, :cond_1a

    :goto_1
    invoke-virtual {v4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getMINIMAL_BATTERY_USE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-nez v4, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v3, :cond_4

    goto/16 :goto_7

    :cond_4
    :goto_2
    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {p0}, Lcom/android/launcher3/SearchIndexProvider;->m()Landroid/database/MatrixCursor;

    move-result-object p0

    return-object p0

    :cond_5
    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result v4

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v0

    sget-object v5, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v5

    iget-object v6, p0, Lcom/android/launcher3/SearchIndexProvider;->q:Lmm/j;

    invoke-virtual {v6}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v6, v2, v3, v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v6

    new-instance v7, Landroid/database/MatrixCursor;

    sget-object v8, Luh/a;->s:[Ljava/lang/String;

    invoke-direct {v7, v8}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    const-string v8, "pref_apps_screen_grid"

    if-eqz v4, :cond_6

    const-string v9, "pref_home_screen_grid"

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    const-string v8, "pref_home_screen_mode"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_3

    :cond_6
    if-eqz v0, :cond_7

    const-string v9, "pref_add_icon_to_home"

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    const-string v8, "pref_apps_button_setting"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_7
    :goto_3
    if-nez v0, :cond_8

    const-string v8, "pref_quick_access_finder_setting"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_8
    if-nez v0, :cond_9

    if-nez v4, :cond_9

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getAPPS_SUPPORT_DISCOVER_TAB()Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object v0, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-virtual {p0}, Landroid/content/ContentProvider;->requireContext()Landroid/content/Context;

    move-result-object v8

    const-string v9, "requireContext()"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "com.android.systemui.action.MONETIZE"

    invoke-virtual {v0, v8, v9}, Lcom/honeyspace/ui/common/util/PackageUtils;->isPluginPackageExist(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    :cond_9
    const-string v0, "pref_discover_enabled"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_a
    const-string v0, "pref_developer_options"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/knox/SemEnterpriseDeviceManager;->getInstance(Landroid/content/Context;)Lcom/samsung/android/knox/SemEnterpriseDeviceManager;

    move-result-object v0

    if-eqz v0, :cond_b

    const-string v1, "com.android.settings"

    invoke-virtual {v0, v1}, Lcom/samsung/android/knox/SemEnterpriseDeviceManager;->getApplicationRestrictions(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    :cond_b
    if-eqz v1, :cond_f

    invoke-virtual {v1}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "notification_badging"

    invoke-virtual {v1, v0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v8

    if-eqz v8, :cond_c

    const-string v9, "hide"

    invoke-virtual {v8, v9}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    goto :goto_4

    :cond_c
    move v8, v2

    :goto_4
    if-nez v8, :cond_e

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_d

    const-string v1, "grayout"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    goto :goto_5

    :cond_d
    move v0, v2

    :goto_5
    if-eqz v0, :cond_f

    :cond_e
    move v0, v3

    goto :goto_6

    :cond_f
    move v0, v2

    :goto_6
    if-eqz v0, :cond_10

    const-string v0, "pref_app_icon_badges"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_10
    if-nez v4, :cond_11

    if-nez v6, :cond_11

    if-eqz v5, :cond_12

    :cond_11
    const-string v0, "Folder.Grid"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_12
    if-nez v5, :cond_13

    if-eqz v6, :cond_14

    :cond_13
    const-string v0, "pref_support_landscape_mode"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_14
    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    if-nez v1, :cond_15

    const-string v1, "pref_cover_main_sync"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_15
    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result v0

    if-nez v0, :cond_17

    invoke-static {}, Landroid/os/UserHandle;->semGetCallingUserId()I

    move-result v0

    if-eqz v0, :cond_16

    move v2, v3

    :cond_16
    if-eqz v2, :cond_18

    :cond_17
    const-string v0, "pref_media_page_enabled"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_18
    sget-object v0, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/util/PackageUtils;->isSamsungMembersEnabled(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_19

    const-string p0, "pref_contact_us"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v7, p0}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_19
    return-object v7

    :cond_1a
    :goto_7
    invoke-virtual {p0}, Lcom/android/launcher3/SearchIndexProvider;->m()Landroid/database/MatrixCursor;

    move-result-object p0

    return-object p0
.end method

.method public final g()Landroid/database/Cursor;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/android/launcher3/SearchIndexProvider;->l:Ljava/lang/String;

    return-object p0
.end method

.method public final i()Landroid/database/Cursor;
    .locals 5

    const-string v0, "queryXmlResources"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Luh/a;->p:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/Object;

    const v2, 0x7f160029

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    sget-object v2, Lcom/android/launcher3/SearchIndexProvider;->r:Ljava/lang/String;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    const v3, 0x7f08017a

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x3

    aput-object v3, v1, v4

    const/4 v3, 0x4

    const-string v4, "com.sec.android.intent.action.SEC_APPLICATION_SETTINGS"

    aput-object v4, v1, v3

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const/4 v3, 0x5

    aput-object p0, v1, v3

    const/4 p0, 0x6

    aput-object v2, v1, p0

    invoke-virtual {v0, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    return-object v0
.end method

.method public final j()Ljava/lang/String;
    .locals 1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "getDefault().toString()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final m()Landroid/database/MatrixCursor;
    .locals 10

    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Luh/a;->s:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f160029

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v3

    const/4 v4, 0x1

    new-array v5, v4, [I

    const v6, 0x10101e8

    const/4 v7, 0x0

    aput v6, v5, v7

    :cond_0
    :goto_0
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v6

    const/4 v8, 0x3

    if-ne v6, v8, :cond_1

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v8

    if-le v8, v3, :cond_2

    :cond_1
    if-eq v6, v4, :cond_2

    const/4 v8, 0x2

    if-ne v6, v8, :cond_0

    invoke-static {v2}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v6

    invoke-virtual {p0, v6, v5}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v6

    const-string v8, "obtainStyledAttributes(\n\u2026                        )"

    invoke-static {v6, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v8, v4, [Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v7

    invoke-virtual {v0, v8}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    invoke-virtual {v6}, Landroid/content/res/TypedArray;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_2
    :try_start_2
    invoke-static {v2, v1}, Luh/a;->j(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-static {v2, p0}, Luh/a;->j(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_3
    :goto_1
    invoke-static {v0, v1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-object v0

    :catchall_2
    move-exception p0

    :try_start_5
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    move-exception v1

    invoke-static {v0, p0}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :catch_0
    invoke-static {v0, v1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-object v1
.end method

.method public final n()V
    .locals 5

    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "indexingType"

    const-string v2, "nonIndexableKeys"

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "authority"

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".searchindexprovider"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v3, p0, Lcom/android/launcher3/SearchIndexProvider;->m:Landroid/net/Uri;

    const-string v4, "requestIndexing"

    invoke-virtual {v1, v3, v4, v2, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-static {v2}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error while requestIndexing to search provider "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final onCreate()Z
    .locals 7

    iget-object v0, p0, Lcom/android/launcher3/SearchIndexProvider;->o:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lt4/i;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lt4/i;-><init>(Lcom/android/launcher3/SearchIndexProvider;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 p0, 0x1

    return p0
.end method
