.class public final Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field private static final CSC_PATH:Ljava/lang/String; = "/system/csc"

.field public static final Companion:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser$Companion;

.field private static final INVALID_RES_ID:I


# instance fields
.field private appName:Ljava/lang/String;

.field private appPrevResFilePath:Ljava/lang/String;

.field private appPrevResId:I

.field private final context:Landroid/content/Context;

.field private mFileName:Ljava/lang/String;

.field private mSupportedByCSCFeature:Z

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->Companion:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->context:Landroid/content/Context;

    const-string p1, "MinusOnePageAppDataParser"

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->tag:Ljava/lang/String;

    const-string p1, ""

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appName:Ljava/lang/String;

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appPrevResFilePath:Ljava/lang/String;

    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_LAUNCHER_MINUS_ONE_PAGE()Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->mSupportedByCSCFeature:Z

    return-void
.end method

.method private final getAppTitle()Ljava/lang/String;
    .locals 0

    const-string p0, ""

    return-object p0
.end method

.method private final getFilePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->mFileName:Ljava/lang/String;

    const-string v0, "/"

    invoke-static {p1, v0, p0}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final getPreviewFilePathFromOmc()Ljava/lang/String;
    .locals 2

    const-string v0, "persist.sys.omc_etcpath"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "get(\"persist.sys.omc_etcpath\")"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->isImageExistInOMCPath(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "getFilePath from : "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->getFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->mFileName:Ljava/lang/String;

    const-string v0, "/system/csc"

    invoke-static {v0, p0}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final isImageExistInOMCPath(Ljava/lang/String;)Z
    .locals 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const-string v0, "persist.sys.omc_support"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "get(\"persist.sys.omc_support\")"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "true"

    invoke-static {v2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->isImageFileExist(Ljava/lang/String;)Z

    move-result v1

    :goto_0
    return v1
.end method

.method private final isImageFileExist(Ljava/lang/String;)Z
    .locals 2

    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->getFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->getFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "png exist : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private final needToShowPreservedPreview(Landroid/content/ComponentName;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->mSupportedByCSCFeature:Z

    return p0
.end method

.method private final parseData(Landroid/content/ComponentName;Landroid/content/pm/PackageManager;Landroid/content/pm/ActivityInfo;Landroid/content/res/XmlResourceParser;)V
    .locals 3

    .line 7
    invoke-interface {p4}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    .line 8
    :goto_0
    invoke-interface {p4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 9
    invoke-interface {p4}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v2

    if-le v2, v0, :cond_3

    :cond_0
    const/4 v2, 0x1

    if-eq v1, v2, :cond_3

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 10
    :cond_1
    iget-object v1, p3, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {p2, v1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Landroid/content/pm/ApplicationInfo;)Landroid/content/res/Resources;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_0

    .line 11
    :cond_2
    invoke-direct {p0, p4}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->setPreviewResourceId(Landroid/content/res/XmlResourceParser;)V

    .line 12
    invoke-direct {p0, p1, p2, p4, v1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->setAppName(Landroid/content/ComponentName;Landroid/content/pm/PackageManager;Landroid/content/res/XmlResourceParser;Landroid/content/res/Resources;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private final parseData(Landroid/content/ComponentName;)Z
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "context.packageManager"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0x280

    .line 2
    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v1

    const-string v2, "pm.getActivityInfo(\n    \u2026BLED_COMPONENTS\n        )"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "com.samsung.launcher.zeropage.metadata"

    .line 3
    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageItemInfo;->loadXmlMetaData(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/res/XmlResourceParser;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v1, "parser is null"

    .line 4
    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 5
    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->setResourcesWithoutMetadata(Landroid/content/ComponentName;Landroid/content/pm/PackageManager;)V

    const/4 p0, 0x0

    return p0

    .line 6
    :cond_0
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->parseData(Landroid/content/ComponentName;Landroid/content/pm/PackageManager;Landroid/content/pm/ActivityInfo;Landroid/content/res/XmlResourceParser;)V

    const/4 p0, 0x1

    return p0
.end method

.method private final setAppName(Landroid/content/ComponentName;Landroid/content/pm/PackageManager;Landroid/content/res/XmlResourceParser;Landroid/content/res/Resources;)V
    .locals 3

    const-string v0, "apptitle"

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 2
    invoke-interface {p3, v2, v0, v1}, Landroid/util/AttributeSet;->getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p3

    if-nez p3, :cond_0

    .line 3
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->setAppNameWithAppLabel(Landroid/content/ComponentName;Landroid/content/pm/PackageManager;)V

    return-void

    .line 4
    :cond_0
    invoke-virtual {p4, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "res.getString(appNameStrId)"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appName:Ljava/lang/String;

    return-void
.end method

.method private final setAppNameWithAppLabel(Landroid/content/ComponentName;Landroid/content/pm/PackageManager;)V
    .locals 1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    const-string v0, "pm.getApplicationInfo(co\u2026onentName.packageName, 0)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appName:Ljava/lang/String;

    return-void
.end method

.method private final setDefaultResources(Landroid/content/ComponentName;Z)V
    .locals 0

    if-eqz p2, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->needToShowPreservedPreview(Landroid/content/ComponentName;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->setPreviewImageFromCsc()V

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->getAppTitle()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appName:Ljava/lang/String;

    return-void
.end method

.method private final setPreviewImageFromCsc()V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->getPreviewFilePathFromOmc()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appPrevResFilePath:Ljava/lang/String;

    return-void
.end method

.method private final setPreviewResourceId(Landroid/content/res/XmlResourceParser;)V
    .locals 3

    const/4 v0, 0x0

    const-string v1, "preview.9"

    const/4 v2, 0x0

    invoke-interface {p1, v0, v1, v2}, Landroid/util/AttributeSet;->getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "preview"

    invoke-interface {p1, v0, v1, v2}, Landroid/util/AttributeSet;->getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    :cond_0
    if-eqz v1, :cond_1

    iput v1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appPrevResId:I

    :cond_1
    return-void
.end method

.method private final setResourcesWithoutMetadata(Landroid/content/ComponentName;Landroid/content/pm/PackageManager;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->setAppNameWithAppLabel(Landroid/content/ComponentName;Landroid/content/pm/PackageManager;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->needToShowPreservedPreview(Landroid/content/ComponentName;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->setPreviewImageFromCsc()V

    :cond_1
    const/4 p1, -0x1

    iput p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appPrevResId:I

    return-void
.end method


# virtual methods
.method public final getAppName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appName:Ljava/lang/String;

    return-object p0
.end method

.method public final getAppPrevResFilePath()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appPrevResFilePath:Ljava/lang/String;

    return-object p0
.end method

.method public final getAppPrevResId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appPrevResId:I

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final parseDataFromAppMetadata(Landroid/content/ComponentName;Z)V
    .locals 2

    const-string v0, "Exception on updateMinusOnePageAppMetadata : "

    const-string v1, "componentName"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->parseData(Landroid/content/ComponentName;)Z
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Minus one page app doesn\'t have metadata : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->setDefaultResources(Landroid/content/ComponentName;Z)V

    goto :goto_0

    :catch_1
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :catch_2
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :catch_3
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final setAppName(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appName:Ljava/lang/String;

    return-void
.end method

.method public final setAppPrevResFilePath(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appPrevResFilePath:Ljava/lang/String;

    return-void
.end method

.method public final setAppPrevResId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->appPrevResId:I

    return-void
.end method

.method public final setFileName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->mFileName:Ljava/lang/String;

    return-void
.end method
