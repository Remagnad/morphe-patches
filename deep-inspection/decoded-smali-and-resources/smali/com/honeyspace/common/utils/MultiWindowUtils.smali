.class public final Lcom/honeyspace/common/utils/MultiWindowUtils;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

.field private static final MULTIWINDOW_MODE_FREEFORM:I = 0x1

.field private static final MULTIWINDOW_MODE_SPLIT_SCREEN:I = 0x2

.field private static final MULTI_INSTANCE_META_DATA:Ljava/lang/String; = "com.samsung.android.multiwindow.activity.alias.targetactivity"

.field private static multiWindowUtils:Lcom/honeyspace/common/reflection/MultiWindowUtilsReflection;

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-direct {v0}, Lcom/honeyspace/common/utils/MultiWindowUtils;-><init>()V

    sput-object v0, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    const-string v0, "MultiWindowUtils"

    sput-object v0, Lcom/honeyspace/common/utils/MultiWindowUtils;->tag:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final getMultiWindowUtils()Lcom/honeyspace/common/reflection/MultiWindowUtilsReflection;
    .locals 0

    sget-object p0, Lcom/honeyspace/common/utils/MultiWindowUtils;->multiWindowUtils:Lcom/honeyspace/common/reflection/MultiWindowUtilsReflection;

    if-nez p0, :cond_0

    new-instance p0, Lcom/honeyspace/common/reflection/MultiWindowUtilsReflection;

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/MultiWindowUtilsReflection;-><init>()V

    sput-object p0, Lcom/honeyspace/common/utils/MultiWindowUtils;->multiWindowUtils:Lcom/honeyspace/common/reflection/MultiWindowUtilsReflection;

    :cond_0
    sget-object p0, Lcom/honeyspace/common/utils/MultiWindowUtils;->multiWindowUtils:Lcom/honeyspace/common/reflection/MultiWindowUtilsReflection;

    return-object p0
.end method

.method private final getResolveInfo(Landroid/content/Context;Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;
    .locals 1

    .line 10
    sget-object p0, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    .line 11
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v0, "context.packageManager"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0xc0080

    .line 12
    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/honeyspace/common/utils/SemWrapper;->semQueryIntentActivitiesAsUser(Landroid/content/pm/PackageManager;Landroid/content/Intent;II)Ljava/util/List;

    move-result-object p0

    .line 13
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/ResolveInfo;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private final getResolveInfo(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/pm/ResolveInfo;
    .locals 2

    .line 1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2
    invoke-virtual {v0, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "android.intent.category.LAUNCHER"

    .line 3
    invoke-virtual {v0, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 4
    invoke-direct {p0, p1, v0, p3}, Lcom/honeyspace/common/utils/MultiWindowUtils;->getResolveInfo(Landroid/content/Context;Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    .line 5
    :cond_0
    invoke-virtual {v0, p2}, Landroid/content/Intent;->removeCategory(Ljava/lang/String;)V

    const-string p2, "android.intent.category.INFO"

    .line 6
    invoke-virtual {v0, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 7
    invoke-direct {p0, p1, v0, p3}, Lcom/honeyspace/common/utils/MultiWindowUtils;->getResolveInfo(Landroid/content/Context;Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    .line 8
    :cond_1
    invoke-virtual {v0, p2}, Landroid/content/Intent;->removeCategory(Ljava/lang/String;)V

    .line 9
    invoke-direct {p0, p1, v0, p3}, Lcom/honeyspace/common/utils/MultiWindowUtils;->getResolveInfo(Landroid/content/Context;Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/common/utils/MultiWindowUtils;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isMultiInstanceComponent(Landroid/content/Context;Landroid/content/ComponentName;)Z
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/16 v2, 0x80

    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {v1, p2, v2}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v1

    const-string v2, "pm.getActivityInfo(name,\u2026ageManager.GET_META_DATA)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;

    if-nez v1, :cond_1

    return v0

    :cond_1
    const-string v2, "com.samsung.android.multiwindow.activity.alias.targetactivity"

    invoke-virtual {v1, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_2

    return v3

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "isMultiInstanceComponent() "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    invoke-direct {p0}, Lcom/honeyspace/common/utils/MultiWindowUtils;->getMultiWindowUtils()Lcom/honeyspace/common/reflection/MultiWindowUtilsReflection;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Lcom/honeyspace/common/reflection/MultiWindowUtilsReflection;->isSingleInstancePerTask(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-ne p1, v3, :cond_3

    move p1, v3

    goto :goto_0

    :cond_3
    move p1, v0

    :goto_0
    if-eqz p1, :cond_4

    const-string p1, "isMultiInstanceComponent() isSingleInstancePerTask = true"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v3

    :cond_4
    return v0
.end method

.method public final isSplitShowing()Z
    .locals 0

    new-instance p0, Lcom/samsung/android/app/SemMultiWindowManager;

    invoke-direct {p0}, Lcom/samsung/android/app/SemMultiWindowManager;-><init>()V

    invoke-virtual {p0}, Lcom/samsung/android/app/SemMultiWindowManager;->getMode()I

    move-result p0

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isSupportMultiSplit()Z
    .locals 0

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_THREE_SPLIT_MODE()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance p0, Lcom/honeyspace/common/reflection/MultiWindowManagerReflection;

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/MultiWindowManagerReflection;-><init>()V

    invoke-virtual {p0}, Lcom/honeyspace/common/reflection/MultiWindowManagerReflection;->supportMultiSplitAppMinimumSize()Z

    move-result p0

    :goto_0
    return p0
.end method

.method public final isSupportMultiWindow(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "componentKey"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result p2

    invoke-virtual {p0, p1, v0, p2}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiWindow(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public final isSupportMultiWindow(Landroid/content/Context;Ljava/lang/String;I)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pkg"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/common/utils/MultiWindowUtils;->getResolveInfo(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/pm/ResolveInfo;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiWindow(Landroid/content/pm/ResolveInfo;)Z

    move-result p0

    return p0
.end method

.method public final isSupportMultiWindow(Landroid/content/pm/ResolveInfo;)Z
    .locals 1

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return p0

    .line 3
    :cond_0
    new-instance v0, Lcom/samsung/android/app/SemMultiWindowManager;

    invoke-direct {v0}, Lcom/samsung/android/app/SemMultiWindowManager;-><init>()V

    invoke-virtual {v0, p1}, Lcom/samsung/android/app/SemMultiWindowManager;->getSupportedModes(Landroid/content/pm/ResolveInfo;)I

    move-result p1

    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-eqz p1, :cond_1

    move p0, v0

    :cond_1
    return p0
.end method
