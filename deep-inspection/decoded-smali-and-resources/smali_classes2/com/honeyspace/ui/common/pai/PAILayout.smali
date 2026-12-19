.class public final Lcom/honeyspace/ui/common/pai/PAILayout;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;
    }
.end annotation


# instance fields
.field private paiResource:Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "PAILayout"

    iput-object v0, p0, Lcom/honeyspace/ui/common/pai/PAILayout;->tag:Ljava/lang/String;

    return-void
.end method

.method private final findSystemApk(Landroid/content/pm/PackageManager;)Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;
    .locals 5

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.autoinstalls.config.action.PLAY_AUTO_INSTALL"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x100000

    invoke-virtual {p1, v0, v1}, Landroid/content/pm/PackageManager;->queryBroadcastReceivers(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    :try_start_0
    invoke-virtual {p1, v1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "packageName "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "resource "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v3, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;

    invoke-direct {v3, v1, v2}, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;-><init>(Ljava/lang/String;Landroid/content/res/Resources;)V

    iput-object v3, p0, Lcom/honeyspace/ui/common/pai/PAILayout;->paiResource:Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    :catch_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to find resources for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final get(Landroid/content/pm/PackageManager;)Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;
    .locals 2

    const-string v0, "pm"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/pai/PAILayout;->findSystemApk(Landroid/content/pm/PackageManager;)Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object p1

    :cond_1
    const-string p1, "apkInfo is null"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v0
.end method

.method public final getPAIParser(Ljava/lang/String;)Landroid/content/res/XmlResourceParser;
    .locals 5

    const-string v0, "fileName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/pai/PAILayout;->paiResource:Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;

    const-string v1, "paiResource"

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/honeyspace/ui/common/pai/PAILayout;->paiResource:Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "xml"

    invoke-virtual {v0, p1, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-gtz v0, :cond_0

    const-string v0, " layout file does not exist"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v2

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/pai/PAILayout;->paiResource:Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pai/PAILayout;->tag:Ljava/lang/String;

    return-object p0
.end method
