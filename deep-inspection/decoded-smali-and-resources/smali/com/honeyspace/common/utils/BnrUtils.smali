.class public final Lcom/honeyspace/common/utils/BnrUtils;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/utils/BnrUtils$Action;,
        Lcom/honeyspace/common/utils/BnrUtils$BnrResult;
    }
.end annotation


# static fields
.field private static final ACTION:Ljava/lang/String; = "com.sec.android.intent.action."

.field public static final APPS_VIEW_TYPE_ALPHABETIC:Ljava/lang/String; = "ALPHABETIC"

.field public static final APPS_VIEW_TYPE_CUSTOM:Ljava/lang/String; = "CUSTOM"

.field public static final AUTO_BACKUP_ACTION:Ljava/lang/String; = "com.sec.android.app.launcher.action.AUTO_BACKUP"

.field public static final AUTO_BACKUP_FILE:Ljava/lang/String; = "AutoBackupFile"

.field public static final AUTO_BACKUP_SOURCE:Ljava/lang/String; = "HomeStar"

.field public static final BACKUP_PREVIEW:Ljava/lang/String; = "Preview"

.field public static final BACKUP_RESTORE_RESULT:Ljava/lang/String; = "backup_restore_result"

.field public static final BACKUP_TIME:Ljava/lang/String; = "backupTime"

.field public static final BNR_ERROR_CODE_INVALID_DATA:I = 0x3

.field public static final BNR_ERROR_CODE_PERMISSION_DENIED:I = 0x4

.field public static final BNR_ERROR_CODE_STORAGE_FULL:I = 0x2

.field public static final BNR_ERROR_CODE_SUCCESS:I = 0x0

.field public static final BNR_ERROR_CODE_TRANSFER_FAIL:I = 0x6

.field public static final BNR_ERROR_CODE_UNKNOWN:I = 0x1

.field public static final BNR_RESULT_FAIL:I = 0x1

.field public static final BNR_RESULT_OK:I = 0x0

.field public static final FILE_PATH:Ljava/lang/String; = "filePath"

.field public static final INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

.field private static final INTENT_EXTRA_FIRST_RESTORE:Ljava/lang/String; = "FIRST_RESTORE"

.field private static final INTENT_EXTRA_RESTORE_STATE_KEY:Ljava/lang/String; = "EXTRA_RESTORE_STEP"

.field private static final INTENT_EXTRA_SECOND_RESTORE:Ljava/lang/String; = "SECOND_RESTORE"

.field public static final IOS_HOME_MODE_KEY:Ljava/lang/String; = "ios_home_mode"

.field public static final KEEP_DUMMY_PREF_KEY:Ljava/lang/String; = "keep_dummy_pref_key"

.field public static final KEY_DEBUG_LEVEL:Ljava/lang/String; = "DEBUG_LEVEL"

.field public static final KEY_EXPORT_SESSION_TIME:Ljava/lang/String; = "EXPORT_SESSION_TIME"

.field public static final KEY_SAVE_PATH_URIS:Ljava/lang/String; = "SAVE_PATH_URIS"

.field public static final KEY_SECURITY_LEVEL:Ljava/lang/String; = "SECURITY_LEVEL"

.field public static final KEY_SESSION_KEY:Ljava/lang/String; = "SESSION_KEY"

.field public static final KEY_SOURCE:Ljava/lang/String; = "SOURCE"

.field private static final KNOX_SECURE_FOLDER:Ljava/lang/String; = "com.samsung.knox.securefolder."

.field public static final MAKE_PREVIEW_URI:Ljava/lang/String; = "content://com.sec.android.app.launcher.grid_control/preview"

.field public static final METHOD_MAKE_PREVIEW:Ljava/lang/String; = "make_preview"

.field public static final NO_SPACE:I = 0x0

.field public static final POST_FIX_FRONT:Ljava/lang/String; = "_front"

.field public static final POST_POSITION_PREFERENCES:Ljava/lang/String; = "com.sec.android.app.launcher.prefs.PostPosition"

.field public static final RECENTS_SHARED_PREF_KEY:Ljava/lang/String; = "com.honeyspace.recents.data.prefs"

.field public static final REQUEST_BACKUP_HOMESCREEN:Ljava/lang/String; = "com.sec.android.intent.action.REQUEST_BACKUP_HOMELAYOUT"

.field public static final REQUEST_BACKUP_HOMESCREEN_FOR_SECURE_FOLDER:Ljava/lang/String; = "com.samsung.knox.securefolder.REQUEST_BACKUP_HOMESCREEN_LAYOUT"

.field public static final REQUEST_REBUILD_HOMESCREEN:Ljava/lang/String; = "com.sec.android.intent.action.REQUEST_REBUILD_HOMELAYOUT"

.field public static final REQUEST_RESTORE_HOMESCREEN:Ljava/lang/String; = "com.sec.android.intent.action.REQUEST_RESTORE_HOMELAYOUT"

.field public static final REQUEST_RESTORE_HOMESCREEN_FOR_SECURE_FOLDER:Ljava/lang/String; = "com.samsung.knox.securefolder.REQUEST_RESTORE_HOMESCREEN_LAYOUT"

.field public static final RESPONSE_BACKUP_HOMESCREEN:Ljava/lang/String; = "com.sec.android.intent.action.RESPONSE_BACKUP_HOMELAYOUT"

.field public static final RESPONSE_BACKUP_HOMESCREEN_FOR_SECURE_FOLDER:Ljava/lang/String; = "com.samsung.knox.securefolder.RESPONSE_BACKUP_HOMESCREEN_LAYOUT"

.field public static final RESPONSE_RESTORE_HOMESCREEN:Ljava/lang/String; = "com.sec.android.intent.action.RESPONSE_RESTORE_HOMELAYOUT"

.field public static final RESPONSE_RESTORE_HOMESCREEN_FOR_SECURE_FOLDER:Ljava/lang/String; = "com.samsung.knox.securefolder.RESPONSE_RESTORE_HOMESCREEN_LAYOUT"

.field public static final RESTORED_FROM_IOS:Ljava/lang/String; = "restored_from_ios"

.field public static final RESTORED_SS_HOME_APPS_MODE:I = 0x3

.field public static final RESTORED_SS_HOME_ONLY_MODE:I = 0x4

.field public static final RESTORED_SUW_HOME_APPS_MODE:I = 0x1

.field public static final RESTORED_SUW_HOME_ONLY_MODE:I = 0x2

.field public static final RESTORE_FILE_EXTENSION:Ljava/lang/String; = ".exml"

.field public static final RESTORE_STATE_PREFERENCE_KEY:Ljava/lang/String; = "restore_state_pref_key"

.field public static final SCLOUD_DIR_PATH:Ljava/lang/String; = "/BackupRestore"

.field public static final SCLOUD_RESTORE_PATH:Ljava/lang/String; = "/restore"

.field public static final SCLOUD_SOURCE:Ljava/lang/String; = "SCLOUD"

.field private static final SMARTSWITCH_KEEP_DUMMY_KEY:Ljava/lang/String; = "EXTRA_KEEP_DUMMY_ITEM"

.field private static final SMARTSWITCH_RESTORE_COVER_TO_BAR:Ljava/lang/String; = "RESTORE_TYPE_COVER"

.field private static final SMARTSWITCH_RESTORE_HIDDEN:Ljava/lang/String; = "RESTORE_HIDDEN_VALUE"

.field private static final SMARTSWITCH_RESTORE_HOMEUP_KEY:Ljava/lang/String; = "EXTRA_RESTORE_HOMEUP"

.field private static final SMARTSWITCH_RESTORE_SCREEN_KEY:Ljava/lang/String; = "EXTRA_RESTORE_VALUE"

.field public static final SMART_SWITCH_BNR:Ljava/lang/String; = "SmartSwitchBnr"

.field public static final SMART_SWITCH_RESTORE_START_KEY:Ljava/lang/String; = "smart_switch_restore_start"

.field public static final START_SMART_SWITCH_RESTORE:Ljava/lang/String; = "com.samsung.android.intent.action.SMART_SWITCH_RESTORE_START"

.field public static final TSS_PREFERENCES_KEY:Ljava/lang/String; = "com.sec.android.app.launcher.prefs.TrueSingleSKU"

.field private static appsGrid:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static homeGrid:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static isFoldableToBarCoverRestore:Z

.field private static isRunning:Z

.field private static keepDummyList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static needToRestoreDefaultGrid:Z

.field private static needToRestoreHomeup:Z

.field private static needToSetHomeOnly:Z

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/utils/BnrUtils;

    invoke-direct {v0}, Lcom/honeyspace/common/utils/BnrUtils;-><init>()V

    sput-object v0, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    const-string v0, "BnrUtils"

    sput-object v0, Lcom/honeyspace/common/utils/BnrUtils;->tag:Ljava/lang/String;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/honeyspace/common/utils/BnrUtils;->needToRestoreDefaultGrid:Z

    sget-object v0, Lnm/o;->e:Lnm/o;

    sput-object v0, Lcom/honeyspace/common/utils/BnrUtils;->homeGrid:Ljava/util/List;

    sput-object v0, Lcom/honeyspace/common/utils/BnrUtils;->appsGrid:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final checkIfRestoreDeviceIsWider(Ljava/util/List;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/Point;",
            ">;I)Z"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/BnrUtils;->findMaxSizeGrid(Ljava/util/List;)[I

    move-result-object p1

    const/4 v0, 0x0

    aget p1, p1, v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "current max grid: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  former max grid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-lt p1, p2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private final findMaxSizeGrid(Ljava/util/List;)[I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/Point;",
            ">;)[I"
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Point;

    :try_start_0
    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x0

    aget v4, v0, v3

    const/4 v5, 0x1

    if-lt v4, v2, :cond_1

    if-ne v4, v2, :cond_0

    aget v4, v0, v5

    if-ge v4, v1, :cond_0

    :cond_1
    aput v2, v0, v3

    aput v1, v0, v5

    goto :goto_0

    :catch_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "findMaxSizeGrid, invalid parse."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    return-object v0

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method private final initDummyList(Landroid/content/Context;)V
    .locals 1

    const-string p0, "com.honeyspace.data.prefs"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sget-object p1, Lnm/q;->e:Lnm/q;

    const-string v0, "keep_dummy_pref_key"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    goto :goto_0

    :cond_0
    sget-object p0, Lnm/o;->e:Lnm/o;

    :goto_0
    sput-object p0, Lcom/honeyspace/common/utils/BnrUtils;->keepDummyList:Ljava/util/List;

    return-void
.end method

.method private final isSupportedGridSize(Ljava/util/List;II)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;II)Z"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    new-instance v1, Ldn/f;

    const-string v2, "x"

    invoke-direct {v1, v2}, Ldn/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ldn/f;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_3

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {p1, v1}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2

    move v3, v2

    goto :goto_0

    :cond_2
    move v3, v0

    :goto_0
    if-nez v3, :cond_1

    invoke-interface {v1}, Ljava/util/ListIterator;->nextIndex()I

    move-result v1

    add-int/2addr v1, v2

    invoke-static {p1, v1}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    goto :goto_1

    :cond_3
    sget-object p1, Lnm/o;->e:Lnm/o;

    :goto_1
    new-array v1, v0, [Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    array-length v1, p1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    aget-object v0, p1, v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    aget-object p1, p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-ne v0, p2, :cond_0

    if-ne p1, p3, :cond_0

    return v2

    :cond_4
    return v0
.end method

.method private final resetRestoreStateValues(Landroid/content/Context;)V
    .locals 1

    const-string p0, "com.honeyspace.data.prefs"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "context.getSharedPrefere\u2026text.MODE_PRIVATE).edit()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "restore_state_pref_key"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method


# virtual methods
.method public final getAppsGrid()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/common/utils/BnrUtils;->appsGrid:Ljava/util/List;

    return-object p0
.end method

.method public final getHomeGrid()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/common/utils/BnrUtils;->homeGrid:Ljava/util/List;

    return-object p0
.end method

.method public final getNeedToRestoreHomeup()Z
    .locals 0

    sget-boolean p0, Lcom/honeyspace/common/utils/BnrUtils;->needToRestoreHomeup:Z

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/common/utils/BnrUtils;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isFirstRestore(Landroid/content/Context;)Z
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "com.honeyspace.data.prefs"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string p1, "restore_state_pref_key"

    const-string v0, ""

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "FIRST_RESTORE"

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final isFoldableToBarCoverRestore()Z
    .locals 0

    sget-boolean p0, Lcom/honeyspace/common/utils/BnrUtils;->isFoldableToBarCoverRestore:Z

    return p0
.end method

.method public final isNeededToRestoreHomeUpGrid(Ljava/util/List;IILcom/honeyspace/sdk/database/field/DisplayType;Z)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/Point;",
            ">;II",
            "Lcom/honeyspace/sdk/database/field/DisplayType;",
            "Z)Z"
        }
    .end annotation

    const-string v0, "supportedGridList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayType"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v1, 0x0

    if-eq p4, v0, :cond_0

    return v1

    :cond_0
    if-eqz p5, :cond_1

    sget-object p4, Lcom/honeyspace/common/utils/BnrUtils;->homeGrid:Ljava/util/List;

    goto :goto_0

    :cond_1
    sget-object p4, Lcom/honeyspace/common/utils/BnrUtils;->appsGrid:Ljava/util/List;

    :goto_0
    new-instance p5, Ljava/util/ArrayList;

    invoke-direct {p5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v4, Ldn/f;

    const-string v5, "x"

    invoke-direct {v4, v5}, Ldn/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ldn/f;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v2, v4}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v4

    :cond_3
    invoke-interface {v4}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_4

    move v5, v3

    goto :goto_2

    :cond_4
    move v5, v1

    :goto_2
    if-nez v5, :cond_3

    invoke-interface {v4}, Ljava/util/ListIterator;->nextIndex()I

    move-result v4

    add-int/2addr v4, v3

    invoke-static {v2, v4}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    goto :goto_3

    :cond_5
    sget-object v2, Lnm/o;->e:Lnm/o;

    :goto_3
    new-array v4, v1, [Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    array-length v4, v2

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2

    :try_start_0
    aget-object v4, v2, v1

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    aget-object v2, v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v4, v2}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {p5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_6
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return v1

    :cond_7
    invoke-direct {p0, p4, p2, p3}, Lcom/honeyspace/common/utils/BnrUtils;->isSupportedGridSize(Ljava/util/List;II)Z

    move-result p2

    invoke-direct {p0, p5}, Lcom/honeyspace/common/utils/BnrUtils;->findMaxSizeGrid(Ljava/util/List;)[I

    move-result-object p3

    aget p3, p3, v1

    invoke-direct {p0, p1, p3}, Lcom/honeyspace/common/utils/BnrUtils;->checkIfRestoreDeviceIsWider(Ljava/util/List;I)Z

    move-result p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "isBackupGridSupported: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p4, "  isRestoreToSameOrWiderDevice: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-nez p2, :cond_8

    if-eqz p1, :cond_8

    move v1, v3

    :cond_8
    return v1
.end method

.method public final isRunning()Z
    .locals 0

    sget-boolean p0, Lcom/honeyspace/common/utils/BnrUtils;->isRunning:Z

    return p0
.end method

.method public final isSecondRestore(Landroid/content/Context;)Z
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "com.honeyspace.data.prefs"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string p1, "restore_state_pref_key"

    const-string v0, ""

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "SECOND_RESTORE"

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final isSmartSwitchRestoring(Landroid/content/Context;)Z
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "com.honeyspace.data.prefs"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string p1, "smart_switch_restore_start"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public final needKeepDummyItem(Landroid/content/Context;Landroid/content/ComponentName;)Z
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    .line 2
    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    sget-object v1, Lcom/honeyspace/common/utils/BnrUtils;->keepDummyList:Ljava/util/List;

    if-nez v1, :cond_1

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/BnrUtils;->initDummyList(Landroid/content/Context;)V

    .line 4
    :cond_1
    sget-object p0, Lcom/honeyspace/common/utils/BnrUtils;->keepDummyList:Ljava/util/List;

    if-eqz p0, :cond_2

    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    :cond_2
    :goto_0
    return v0
.end method

.method public final needKeepDummyItem(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 1
    sget-object p0, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-static {p2}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/BnrUtils;->needKeepDummyItem(Landroid/content/Context;Landroid/content/ComponentName;)Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final needToChangeSpace(Z)Z
    .locals 3

    sget-boolean v0, Lcom/honeyspace/common/utils/BnrUtils;->needToSetHomeOnly:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "needToChangeSpace - currentHomeOnly : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", needToSetHomeOnly : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-boolean p0, Lcom/honeyspace/common/utils/BnrUtils;->needToSetHomeOnly:Z

    if-eq p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final needToRestoreHidden(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "com.honeyspace.data.prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "RESTORE_HIDDEN_VALUE"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "needToRestoreHidden : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return p1
.end method

.method public final needToSetDefaultGrid(Lcom/honeyspace/sdk/database/field/DisplayType;)Z
    .locals 1

    const-string p0, "displayType"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-eq p1, v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    sget-boolean p0, Lcom/honeyspace/common/utils/BnrUtils;->needToRestoreDefaultGrid:Z

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final onCompleted()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/honeyspace/common/utils/BnrUtils;->isRunning:Z

    const-string v0, "onCompleted"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final onPrepared()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/honeyspace/common/utils/BnrUtils;->isRunning:Z

    const-string v0, "onPrepared"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final resetKeepDummyList(Landroid/content/Context;)V
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "com.honeyspace.data.prefs"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "context.getSharedPrefere\u2026text.MODE_PRIVATE).edit()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "keep_dummy_pref_key"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p0, 0x0

    sput-object p0, Lcom/honeyspace/common/utils/BnrUtils;->keepDummyList:Ljava/util/List;

    return-void
.end method

.method public final resetRestoreHidden(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "com.honeyspace.data.prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "context.getSharedPrefere\u2026text.MODE_PRIVATE).edit()"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "RESTORE_HIDDEN_VALUE"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p1, "resetRestoreHidden"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final resetSmartSwitchStartKey(Landroid/content/Context;)V
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "com.honeyspace.data.prefs"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "context.getSharedPrefere\u2026text.MODE_PRIVATE).edit()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "smart_switch_restore_start"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final secondRestoreCompleted(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/honeyspace/common/utils/BnrUtils;->isRunning:Z

    const-string v1, "com.honeyspace.data.prefs"

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "context.getSharedPrefere\u2026xt.MODE_PRIVATE\n        )"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "restore_state_pref_key"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p1, "onCompleted(2nd restore)"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final setAppsGrid(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string p0, "<set-?>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p1, Lcom/honeyspace/common/utils/BnrUtils;->appsGrid:Ljava/util/List;

    return-void
.end method

.method public final setFoldableToBarCoverRestore(Z)V
    .locals 0

    sput-boolean p1, Lcom/honeyspace/common/utils/BnrUtils;->isFoldableToBarCoverRestore:Z

    return-void
.end method

.method public final setHomeGrid(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string p0, "<set-?>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p1, Lcom/honeyspace/common/utils/BnrUtils;->homeGrid:Ljava/util/List;

    return-void
.end method

.method public final setKeepDummyList(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/BnrUtils;->isFirstRestore(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "com.honeyspace.data.prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "context.getSharedPrefere\u2026text.MODE_PRIVATE).edit()"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "EXTRA_KEEP_DUMMY_ITEM"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p2

    sput-object p2, Lcom/honeyspace/common/utils/BnrUtils;->keepDummyList:Ljava/util/List;

    if-eqz p2, :cond_1

    invoke-static {p2}, Lnm/m;->a1(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p2

    goto :goto_0

    :cond_1
    sget-object p2, Lnm/q;->e:Lnm/q;

    :goto_0
    const-string v0, "keep_dummy_pref_key"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object p1, Lcom/honeyspace/common/utils/BnrUtils;->keepDummyList:Ljava/util/List;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "setKeepDummyList : "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final setNeedToRestoreHomeup(Z)V
    .locals 0

    sput-boolean p1, Lcom/honeyspace/common/utils/BnrUtils;->needToRestoreHomeup:Z

    return-void
.end method

.method public final setRestoreHidden(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "com.honeyspace.data.prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "context.getSharedPrefere\u2026text.MODE_PRIVATE).edit()"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "RESTORE_HIDDEN_VALUE"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p1, "setRestoreHidden"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final setRestoreHomeup(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "intent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "EXTRA_RESTORE_HOMEUP"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    sput-boolean p1, Lcom/honeyspace/common/utils/BnrUtils;->needToRestoreHomeup:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setRestoreHomeup : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final setRestoreState(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "EXTRA_RESTORE_STEP"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/BnrUtils;->resetRestoreStateValues(Landroid/content/Context;)V

    const-string p1, "Restore state extra doesn\'t exist"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "FIRST_RESTORE"

    invoke-static {p2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "SECOND_RESTORE"

    invoke-static {p2, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "com.honeyspace.data.prefs"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "context.getSharedPrefere\u2026text.MODE_PRIVATE).edit()"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "restore_state_pref_key"

    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Is SUW first restore : "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, "  is SUW second restore : "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final setRestoreTargetScreen(Landroid/content/Intent;)V
    .locals 1

    const-string p0, "intent"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "EXTRA_RESTORE_VALUE"

    invoke-virtual {p1, p0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, p1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-nez v0, :cond_2

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "RESTORE_TYPE_COVER"

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    sput-boolean p0, Lcom/honeyspace/common/utils/BnrUtils;->isFoldableToBarCoverRestore:Z

    :cond_2
    return-void
.end method

.method public final setRestoredDefaultGrid(Z)V
    .locals 0

    sput-boolean p1, Lcom/honeyspace/common/utils/BnrUtils;->needToRestoreDefaultGrid:Z

    return-void
.end method

.method public final setRestoredSpace(Z)V
    .locals 0

    sput-boolean p1, Lcom/honeyspace/common/utils/BnrUtils;->needToSetHomeOnly:Z

    return-void
.end method

.method public final setSmartSwitchStartKey(Landroid/content/Context;)V
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "com.honeyspace.data.prefs"

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "context.getSharedPrefere\u2026text.MODE_PRIVATE).edit()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "smart_switch_restore_start"

    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
