.class public final Lcom/honeyspace/core/repository/d1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/OpenThemeDataSource;
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final t:Landroid/net/Uri;

.field public static final u:Landroid/net/Uri;

.field public static final v:Ljava/lang/String;

.field public static final w:Ljava/lang/String;

.field public static final x:[Ljava/lang/String;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lkotlinx/coroutines/CoroutineScope;

.field public final i:Ljava/lang/String;

.field public final j:Lmm/j;

.field public final k:[Ljava/lang/String;

.field public l:Ljava/lang/Integer;

.field public m:Ljava/lang/Integer;

.field public n:Ljava/lang/Integer;

.field public o:Ljava/lang/Integer;

.field public p:Ljava/lang/Integer;

.field public q:Landroid/graphics/drawable/Drawable;

.field public r:Landroid/graphics/drawable/Drawable;

.field public final s:Lkotlinx/coroutines/flow/SharedFlow;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    const-string v0, "current_sec_active_themepackage"

    invoke-static {v0}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    sput-object v1, Lcom/honeyspace/core/repository/d1;->t:Landroid/net/Uri;

    const-string v1, "current_sec_appicon_theme_package"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    sput-object v2, Lcom/honeyspace/core/repository/d1;->u:Landroid/net/Uri;

    const-string v2, "/data/overlays/main_packages/"

    sput-object v2, Lcom/honeyspace/core/repository/d1;->v:Ljava/lang/String;

    const-string v2, ".apk"

    sput-object v2, Lcom/honeyspace/core/repository/d1;->w:Ljava/lang/String;

    const-string v2, "current_sec_home_theme_package"

    const-string v3, "current_sec_eventhome_theme_package"

    const-string v4, ""

    filled-new-array {v4, v2, v1, v3, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/core/repository/d1;->x:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 8
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/core/repository/d1;->e:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/core/repository/d1;->h:Lkotlinx/coroutines/CoroutineScope;

    const-string p1, "OpenThemeDataSourceImpl"

    iput-object p1, p0, Lcom/honeyspace/core/repository/d1;->i:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/core/repository/y0;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/honeyspace/core/repository/y0;-><init>(Lcom/honeyspace/core/repository/d1;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/core/repository/d1;->j:Lmm/j;

    const-string p1, ""

    filled-new-array {p1, p1, p1, p1, p1}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/core/repository/d1;->k:[Ljava/lang/String;

    new-instance v2, Lcom/honeyspace/core/repository/c1;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/honeyspace/core/repository/c1;-><init>(Lcom/honeyspace/core/repository/d1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    sget-object v3, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    invoke-virtual {v3}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->getEagerly()Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object v3

    invoke-static {v2, p2, v3, v0}, Lkotlinx/coroutines/flow/FlowKt;->shareIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;I)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/core/repository/d1;->s:Lkotlinx/coroutines/flow/SharedFlow;

    const/4 p2, 0x1

    :goto_0
    const/4 v2, 0x5

    if-ge p2, v2, :cond_2

    :try_start_0
    iget-object v2, p0, Lcom/honeyspace/core/repository/d1;->e:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/core/repository/d1;->x:[Ljava/lang/String;

    aget-object v3, v3, p2

    invoke-static {v2, v3}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    move-object v2, p1

    :cond_0
    aput-object v2, v1, p2

    const/4 v3, 0x4

    if-ne p2, v3, :cond_1

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    aget-object v2, v1, p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".common"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, p2
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v2, "SecurityException when loading theme package names"

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    if-ge v0, v2, :cond_4

    aget-object p1, v1, v0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/core/repository/d1;->j:Lmm/j;

    invoke-virtual {p1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string p2, "launcherPackageName"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    aput-object p1, v1, v0

    :cond_3
    aget-object p1, v1, v0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v3, "load theme package name, index: "

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " - "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/core/repository/d1;->isDefaultTheme()Z

    move-result p1

    if-eqz p1, :cond_5

    goto/16 :goto_4

    :cond_5
    sget-object p1, Lcom/honeyspace/sdk/source/entity/ThemeItem;->HOME_TITLE_COLOR:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/d1;->f(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/core/repository/d1;->l:Ljava/lang/Integer;

    sget-object p1, Lcom/honeyspace/sdk/source/entity/ThemeItem;->BADGE_BG_COLOR:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/d1;->f(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/core/repository/d1;->m:Ljava/lang/Integer;

    sget-object p1, Lcom/honeyspace/sdk/source/entity/ThemeItem;->BADGE_TEXT_COLOR:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/d1;->f(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/core/repository/d1;->n:Ljava/lang/Integer;

    sget-object p1, Lcom/honeyspace/sdk/source/entity/ThemeItem;->ENABLE_TEXT_SHADOW:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/d1;->loadBoolean(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Ljava/lang/Boolean;

    move-result-object p1

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    sget-object p2, Lcom/honeyspace/sdk/source/entity/ThemeItem;->TEXT_SHADOW_COLOR:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-virtual {p0, p2}, Lcom/honeyspace/core/repository/d1;->f(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    goto :goto_3

    :cond_6
    const p2, 0x1ffffff

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :goto_3
    iput-object p2, p0, Lcom/honeyspace/core/repository/d1;->o:Ljava/lang/Integer;

    sget-object p2, Lcom/honeyspace/sdk/source/entity/ThemeItem;->EXTERNAL_APPS_INPUT_PRIMARY_COLOR:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-virtual {p0, p2}, Lcom/honeyspace/core/repository/d1;->f(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/core/repository/d1;->p:Ljava/lang/Integer;

    sget-object p2, Lcom/honeyspace/sdk/source/entity/ThemeItem;->TITLE_BACKGROUND:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-virtual {p0, p2}, Lcom/honeyspace/core/repository/d1;->g(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/core/repository/d1;->q:Landroid/graphics/drawable/Drawable;

    sget-object p2, Lcom/honeyspace/sdk/source/entity/ThemeItem;->COUNTER_BUBBLE:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-virtual {p0, p2}, Lcom/honeyspace/core/repository/d1;->g(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/core/repository/d1;->r:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/honeyspace/core/repository/d1;->e:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/core/repository/d1;->h:Lkotlinx/coroutines/CoroutineScope;

    iget-object p2, p0, Lcom/honeyspace/core/repository/d1;->l:Ljava/lang/Integer;

    iget-object v0, p0, Lcom/honeyspace/core/repository/d1;->m:Ljava/lang/Integer;

    iget-object v3, p0, Lcom/honeyspace/core/repository/d1;->n:Ljava/lang/Integer;

    iget-object v4, p0, Lcom/honeyspace/core/repository/d1;->q:Landroid/graphics/drawable/Drawable;

    iget-object v5, p0, Lcom/honeyspace/core/repository/d1;->o:Ljava/lang/Integer;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Preload result - homeTitleColor: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", badgeBackgroundColor: "

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", badgeTextColor: "

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", titleBackground: "

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", isShadowEnabled: "

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", textShadowColor: "

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    :goto_4
    return-void
.end method

.method public static final synthetic a(Lcom/honeyspace/core/repository/d1;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/d1;->e:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public final b(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    :try_start_0
    invoke-virtual {p1, p2, p3, p4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "RuntimeException in getIdentifier, "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final c(Ljava/lang/String;)Landroid/content/res/Resources;
    .locals 5

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "context.resources"

    iget-object v2, p0, Lcom/honeyspace/core/repository/d1;->e:Landroid/content/Context;

    if-eqz v0, :cond_0

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :cond_0
    :try_start_0
    sget-object v0, Lcom/honeyspace/core/repository/d1;->v:Ljava/lang/String;

    sget-object v3, Lcom/honeyspace/core/repository/d1;->w:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v3}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v3, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iput-object p1, v3, Landroid/content/pm/ApplicationInfo;->publicSourceDir:Ljava/lang/String;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "context.packageManager.g\u2026(archive.applicationInfo)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const-string p1, "NameNotFoundException when finding resources"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final d(Lcom/honeyspace/sdk/source/entity/ThemeItem;Ljava/lang/String;)Lmm/f;
    .locals 4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ThemeItem;->getPackageType()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/core/repository/d1;->e(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/core/repository/d1;->c(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ThemeItem;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2, p2, v0}, Lcom/honeyspace/core/repository/d1;->b(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/core/repository/d1;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "context.resources"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ThemeItem;->getKey()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/honeyspace/core/repository/d1;->k:[Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {p0, v1, p1, p2, v2}, Lcom/honeyspace/core/repository/d1;->b(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    new-instance p1, Lmm/f;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Lmm/f;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-direct {p1, v1, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-object p1
.end method

.method public final e(I)Ljava/lang/String;
    .locals 1

    if-ltz p1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/core/repository/d1;->k:[Ljava/lang/String;

    array-length v0, p0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    aget-object p0, p0, p1

    goto :goto_1

    :cond_1
    :goto_0
    const-string p0, ""

    :goto_1
    return-object p0
.end method

.method public final f(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I
    .locals 4

    const-string v0, "color"

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/core/repository/d1;->d(Lcom/honeyspace/sdk/source/entity/ThemeItem;Ljava/lang/String;)Lmm/f;

    move-result-object v0

    iget-object v1, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Landroid/content/res/Resources;

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const v2, 0x1ffffff

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {v1, v0, v3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move v2, p0

    goto :goto_0

    :catch_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ThemeItem;->getKey()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NotFoundException when loading color: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return v2
.end method

.method public final g(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;
    .locals 3

    const-string v0, "drawable"

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/core/repository/d1;->d(Lcom/honeyspace/sdk/source/entity/ThemeItem;Ljava/lang/String;)Lmm/f;

    move-result-object v0

    iget-object v1, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Landroid/content/res/Resources;

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {v1, v0, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, p0

    goto :goto_0

    :catch_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ThemeItem;->getKey()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NotFoundException when loading drawable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-object v2
.end method

.method public final getIconPackage()Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/honeyspace/core/repository/d1;->e(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/honeyspace/core/repository/d1;->e(I)Ljava/lang/String;

    move-result-object p0

    const-string v1, "|"

    invoke-static {v0, v1, p0}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/d1;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final getThemeUpdateEvent()Lkotlinx/coroutines/flow/Flow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/d1;->s:Lkotlinx/coroutines/flow/SharedFlow;

    return-object p0
.end method

.method public final isDefaultIconTheme()Z
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/core/repository/d1;->j:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/honeyspace/core/repository/d1;->e(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final isDefaultTheme()Z
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/core/repository/d1;->j:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/honeyspace/core/repository/d1;->e(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final isFromThemeResources(Lcom/honeyspace/sdk/source/entity/ThemeItem;Ljava/lang/String;)Z
    .locals 2

    const-string v0, "themeItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ThemeItem;->getPackageType()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/core/repository/d1;->e(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/core/repository/d1;->c(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ThemeItem;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1, p2, v0}, Lcom/honeyspace/core/repository/d1;->b(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final loadBoolean(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Ljava/lang/Boolean;
    .locals 3

    const-string v0, "themeItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bool"

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/core/repository/d1;->d(Lcom/honeyspace/sdk/source/entity/ThemeItem;Ljava/lang/String;)Lmm/f;

    move-result-object v0

    iget-object v1, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Landroid/content/res/Resources;

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, p0

    goto :goto_0

    :catch_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ThemeItem;->getKey()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NotFoundException when loading integer: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-object v2
.end method

.method public final loadColor(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I
    .locals 2

    const-string v0, "themeItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/core/repository/x0;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/core/repository/d1;->p:Ljava/lang/Integer;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/core/repository/d1;->o:Ljava/lang/Integer;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/core/repository/d1;->n:Ljava/lang/Integer;

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/core/repository/d1;->m:Ljava/lang/Integer;

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/core/repository/d1;->l:Ljava/lang/Integer;

    :goto_0
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_5
    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/d1;->f(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result p0

    return p0
.end method

.method public final loadDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;
    .locals 2

    const-string v0, "themeItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/core/repository/x0;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    const/4 v1, 0x7

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/d1;->g(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/core/repository/d1;->r:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/core/repository/d1;->q:Landroid/graphics/drawable/Drawable;

    :goto_0
    return-object p0
.end method

.method public final loadInteger(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I
    .locals 3

    const-string v0, "themeItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "integer"

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/core/repository/d1;->d(Lcom/honeyspace/sdk/source/entity/ThemeItem;Ljava/lang/String;)Lmm/f;

    move-result-object v0

    iget-object v1, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Landroid/content/res/Resources;

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v2, -0x1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move v2, p0

    goto :goto_0

    :catch_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ThemeItem;->getKey()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NotFoundException when loading integer: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return v2
.end method
