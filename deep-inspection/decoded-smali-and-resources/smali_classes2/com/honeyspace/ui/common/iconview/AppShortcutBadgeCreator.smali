.class public final Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator$CheckDrawable;
    }
.end annotation


# static fields
.field private static final CHINA_REMOVABLE_SHORTCUT:Ljava/lang/String; = "com.samsung.android.chn.removable_app.shortcut_badge"

.field public static final INSTANCE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

.field private static final badgeAppliedUsers:Landroid/util/SparseBooleanArray;

.field private static final cache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            "Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;",
            ">;"
        }
    .end annotation
.end field

.field private static final chinaRemovableShortcutList:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

.field private static final secureFolderIdList:Landroid/util/SparseBooleanArray;

.field private static final separatedAppsFolderIdList:Landroid/util/SparseBooleanArray;

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->INSTANCE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

    const-string v0, "BadgeIconDecoratorCreator"

    sput-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->tag:Ljava/lang/String;

    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->badgeAppliedUsers:Landroid/util/SparseBooleanArray;

    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->secureFolderIdList:Landroid/util/SparseBooleanArray;

    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->separatedAppsFolderIdList:Landroid/util/SparseBooleanArray;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->chinaRemovableShortcutList:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->cache:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final isBadgeAppliedUser(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z
    .locals 1

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->isDualApp(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator$CheckDrawable;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator$CheckDrawable;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/content/pm/PackageManager;->getUserBadgedIcon(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    :goto_0
    return v0
.end method

.method private final isDenyListApp(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z
    .locals 2

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getDenyIconDataSource()Lcom/honeyspace/sdk/database/DenyIconDataSource;

    move-result-object v0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->isPackageExist(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "componentKey.componentName.flattenToShortString()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, p0}, Lcom/honeyspace/sdk/database/DenyIconDataSource;->getDenyIconData(Ljava/lang/String;)Lcom/honeyspace/sdk/database/entity/DenyIconData;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isDualApp(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z
    .locals 0

    sget-object p0, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/SemWrapper;->isDualAppId(I)Z

    move-result p0

    return p0
.end method

.method private final isInstantApp(Landroid/content/pm/ApplicationInfo;)Z
    .locals 0

    new-instance p0, Lcom/android/systemui/shared/launcher/ApplicationInfoCompat;

    invoke-direct {p0, p1}, Lcom/android/systemui/shared/launcher/ApplicationInfoCompat;-><init>(Landroid/content/pm/ApplicationInfo;)V

    invoke-virtual {p0}, Lcom/android/systemui/shared/launcher/ApplicationInfoCompat;->isInstantApp()Z

    move-result p0

    return p0
.end method

.method private final isPackageExist(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z
    .locals 3

    sget-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    if-nez v0, :cond_0

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p1, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p1}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->setHoneySystemSource(Lcom/honeyspace/sdk/HoneySystemSource;)V

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object p0

    instance-of p1, p0, Ljava/util/Collection;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    move p1, v2

    goto :goto_0

    :cond_3
    move p1, v0

    :goto_0
    if-eqz p1, :cond_2

    move v0, v2

    :cond_4
    :goto_1
    return v0
.end method

.method private final isSecureFolderId(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z
    .locals 1

    sget-object p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->secureFolderIdList:Landroid/util/SparseBooleanArray;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->hashCode()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v0

    invoke-static {v0}, Lcom/samsung/android/knox/SemPersonaManager;->isSecureFolderId(I)Z

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->hashCode()I

    move-result p1

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseBooleanArray;->put(IZ)V

    return v0
.end method

.method private final isSeparatedAppsFolderId(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z
    .locals 2

    sget-object p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->separatedAppsFolderIdList:Landroid/util/SparseBooleanArray;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->hashCode()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v0

    invoke-static {v0}, Lcom/samsung/android/knox/SemPersonaManager;->isKnoxId(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v0, "persist.sys.knox.device_owner"

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->hashCode()I

    move-result p1

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseBooleanArray;->put(IZ)V

    return v1
.end method


# virtual methods
.method public final create(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;
    .locals 9

    const-string v0, "showBadgeIcon - user: "

    const-string v1, "context"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "componentKey"

    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->isDenyListApp(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    sget-object p2, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;->DENY_LIST_APP:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;)V

    return-object p0

    :cond_0
    sget-object v1, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/UserHandleWrapper;->getIdentifier(Landroid/os/UserHandle;)I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/UserHandleWrapper;->getMyUserId()I

    move-result v1

    const/16 v3, 0x80

    const-string v4, "NameNotFoundException "

    const/4 v5, 0x0

    if-ne v2, v1, :cond_4

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->chinaRemovableShortcutList:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    const-string v6, "com.samsung.android.chn.removable_app.shortcut_badge"

    invoke-virtual {v1, v6, v3}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    :cond_1
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    :goto_0
    sget-object p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->chinaRemovableShortcutList:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    new-instance p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    sget-object p2, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;->CHINA_REMOVABLE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;)V

    return-object p0

    :cond_3
    return-object v5

    :cond_4
    :try_start_1
    sget-object v1, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->badgeAppliedUsers:Landroid/util/SparseBooleanArray;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/UserHandle;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseBooleanArray;->indexOfKey(I)I

    move-result v2

    if-ltz v2, :cond_5

    invoke-virtual {v1, v2}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v0

    goto :goto_1

    :cond_5
    sget-object v2, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->INSTANCE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

    invoke-direct {v2, p1, p2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->isBadgeAppliedUser(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v6

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " | "

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->hashCode()I

    move-result v0

    invoke-virtual {v1, v0, v6}, Landroid/util/SparseBooleanArray;->put(IZ)V

    move v0, v6

    :goto_1
    if-eqz v0, :cond_6

    sget-object v1, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->cache:Ljava/util/HashMap;

    invoke-virtual {v1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;

    if-eqz v1, :cond_6

    new-instance v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    invoke-direct {v0, p1, v1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;)V

    return-object v0

    :cond_6
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    const-string v2, "applicationInfo"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->isInstantApp(Landroid/content/pm/ApplicationInfo;)Z

    move-result v1

    if-eqz v1, :cond_7

    sget-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->cache:Ljava/util/HashMap;

    sget-object v1, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;->INSTANT_APP:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    invoke-direct {v0, p1, v1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;)V

    return-object v0

    :cond_7
    if-nez v0, :cond_8

    sget-object p1, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->cache:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_8
    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->isSecureFolderId(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->cache:Ljava/util/HashMap;

    sget-object v1, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;->SECURE_FOLDER:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    invoke-direct {v0, p1, v1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;)V

    :goto_2
    move-object v5, v0

    goto :goto_3

    :cond_9
    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->isSeparatedAppsFolderId(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v0

    if-eqz v0, :cond_a

    return-object v5

    :cond_a
    sget-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->cache:Ljava/util/HashMap;

    sget-object v1, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;->WORK_APP:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    invoke-direct {v0, p1, v1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;)V
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :goto_3
    return-object v5

    :catch_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v5
.end method

.method public final getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeySystemSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final setHoneySystemSource(Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 0

    const-string p0, "<set-?>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p1, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    return-void
.end method
