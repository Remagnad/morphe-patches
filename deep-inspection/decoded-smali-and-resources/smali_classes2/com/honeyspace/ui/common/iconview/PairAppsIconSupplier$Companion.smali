.class public final Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$copyWithConfig(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->copyWithConfig(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getDefaultIcon(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Lcom/honeyspace/sdk/source/IconSource;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->getDefaultIcon(Lcom/honeyspace/sdk/source/IconSource;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getIconsWithComponents(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->getIconsWithComponents(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getSessionInfo(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Lcom/honeyspace/ui/common/InstallSessionHelper;Ljava/lang/String;)Landroid/content/pm/PackageInstaller$SessionInfo;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->getSessionInfo(Lcom/honeyspace/ui/common/InstallSessionHelper;Ljava/lang/String;)Landroid/content/pm/PackageInstaller$SessionInfo;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$updateChildrenInfo(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion;->updateChildrenInfo(Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;Ljava/lang/String;)V

    return-void
.end method

.method private final copyWithConfig(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .locals 1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eq p0, v0, :cond_1

    sget-object p0, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-eq p2, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {p1, p2, p0}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    const-string p0, "{\n                copy(t\u2026g.HARDWARE)\n            }"

    invoke-static {p1, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_1
    return-object p1
.end method

.method private final getDefaultIcon(Lcom/honeyspace/sdk/source/IconSource;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;
    .locals 1

    new-instance p0, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/IconSource;->getDefaultIcon()Landroid/graphics/Bitmap;

    move-result-object p1

    const-string v0, "-"

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;-><init>(Landroid/graphics/Bitmap;Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method private final getIconsWithComponents(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/sdk/source/entity/PairAppsItem;",
            "Lcom/honeyspace/sdk/source/IconSource;",
            ")",
            "Ljava/util/List<",
            "Lmm/f;",
            ">;"
        }
    .end annotation

    new-instance p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;

    const/4 v0, 0x0

    invoke-direct {p0, p2, p3, p1, v0}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$Companion$getIconsWithComponents$1;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    const/4 p1, 0x1

    invoke-static {v0, p0, p1, v0}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private final getSessionInfo(Lcom/honeyspace/ui/common/InstallSessionHelper;Ljava/lang/String;)Landroid/content/pm/PackageInstaller$SessionInfo;
    .locals 2

    if-nez p2, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/InstallSessionHelper;->getActiveSessions()Ljava/util/HashMap;

    move-result-object p0

    new-instance p1, Lcom/honeyspace/sdk/source/entity/PackageKey;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    const-string v1, "myUserHandle()"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, p2, v0}, Lcom/honeyspace/sdk/source/entity/PackageKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/PackageInstaller$SessionInfo;

    return-object p0
.end method

.method private final updateChildrenInfo(Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    const/4 v0, -0x1

    if-lt p0, v0, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le p0, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object p1

    new-instance v0, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p2

    invoke-direct {v0, p2, p3}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;-><init>(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/lang/String;)V

    invoke-interface {p1, p0, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method
