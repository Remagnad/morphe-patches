.class public final Lp8/w;
.super Lp8/y;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public honeySpaceComponentManager:Lq8/g;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final j:Lcom/honeyspace/common/plugin/HPlugInAutoBackup;

.field public final k:Lcom/honeyspace/sdk/IconStyleCreator;

.field public final l:Ljava/lang/String;

.field public final m:Lp8/d;

.field public final n:Lp8/e;

.field public final o:Lp8/d;

.field public final p:Lp8/d;

.field public final q:Lmm/j;

.field public final r:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;Lcom/honeyspace/common/plugin/HPlugInAutoBackup;Lcom/honeyspace/sdk/IconStyleCreator;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;",
            "Lcom/honeyspace/common/plugin/HPlugInAutoBackup;",
            "Lcom/honeyspace/sdk/IconStyleCreator;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "generatedComponentManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "autoBackup"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconStyleCreator"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lp8/y;-><init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iput-object p3, p0, Lp8/w;->j:Lcom/honeyspace/common/plugin/HPlugInAutoBackup;

    iput-object p4, p0, Lp8/w;->k:Lcom/honeyspace/sdk/IconStyleCreator;

    const-string p3, "HPluginCommonController"

    iput-object p3, p0, Lp8/w;->l:Ljava/lang/String;

    new-instance p3, Lp8/d;

    const/4 p4, 0x0

    invoke-direct {p3, p0, p4}, Lp8/d;-><init>(Lp8/w;I)V

    iput-object p3, p0, Lp8/w;->m:Lp8/d;

    new-instance p3, Lp8/e;

    invoke-direct {p3, p4, p0, p1}, Lp8/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object p3, p0, Lp8/w;->n:Lp8/e;

    new-instance p3, Lp8/d;

    const/4 v0, 0x1

    invoke-direct {p3, p0, v0}, Lp8/d;-><init>(Lp8/w;I)V

    iput-object p3, p0, Lp8/w;->o:Lp8/d;

    new-instance p3, Lp8/d;

    const/4 v0, 0x2

    invoke-direct {p3, p0, v0}, Lp8/d;-><init>(Lp8/w;I)V

    iput-object p3, p0, Lp8/w;->p:Lp8/d;

    new-instance p3, Lp8/t;

    invoke-direct {p3, p1, p0, p4, p2}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {p3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lp8/w;->q:Lmm/j;

    new-instance p1, Lg1/y;

    const/16 p2, 0x14

    invoke-direct {p1, p2, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lp8/w;->r:Lmm/j;

    return-void
.end method

.method public static final f(Lp8/w;)Lcom/honeyspace/sdk/database/HoneyDataSource;
    .locals 3

    invoke-virtual {p0}, Lp8/w;->g()Lq8/g;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {p0, v1, v2, v0}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final d(Lcom/sec/android/app/launcher/plugins/Plugin;)V
    .locals 6

    const-string v0, "plugin"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lp8/y;->d(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/AppsPageLoopingPlugin;

    iget-object v1, p0, Lp8/y;->i:Ljava/util/HashMap;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lp8/x;

    invoke-direct {v2, p1}, Lp8/x;-><init>(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Lcom/sec/android/app/launcher/plugins/apptray/AppsPageLoopingPlugin;

    iget-object p0, p0, Lp8/w;->m:Lp8/d;

    invoke-interface {p1, p0}, Lcom/sec/android/app/launcher/plugins/apptray/AppsPageLoopingPlugin;->setup(Ljava/util/function/Consumer;)V

    goto/16 :goto_1

    :cond_0
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/AppsListPlugin;

    if-eqz v0, :cond_1

    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lp8/x;

    invoke-direct {v2, p1}, Lp8/x;-><init>(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Lcom/sec/android/app/launcher/plugins/apptray/AppsListPlugin;

    iget-object p0, p0, Lp8/w;->n:Lp8/e;

    invoke-interface {p1, p0}, Lcom/sec/android/app/launcher/plugins/apptray/AppsListPlugin;->setupCustomAppList(Ljava/util/function/Consumer;)V

    goto/16 :goto_1

    :cond_1
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/icon/IconSettingProviderPlugin;

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lp8/x;

    invoke-direct {v2, p1}, Lp8/x;-><init>(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lp8/w;->r:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp8/m;

    :try_start_0
    move-object v1, p1

    check-cast v1, Lcom/sec/android/app/launcher/plugins/icon/IconSettingProviderPlugin;

    iget-object v2, v0, Lp8/m;->o:Lp8/k;

    invoke-interface {v1, v2}, Lcom/sec/android/app/launcher/plugins/icon/IconSettingProviderPlugin;->setUpLabelSettingCallback(Ljava/util/function/Consumer;)V

    check-cast p1, Lcom/sec/android/app/launcher/plugins/icon/IconSettingProviderPlugin;

    iget-object v1, v0, Lp8/m;->q:Lp8/k;

    iget-object v2, v0, Lp8/m;->r:Lp8/k;

    iget-object v4, v0, Lp8/m;->p:Lp8/k;

    new-instance v5, Lz4/a;

    invoke-direct {v5, v3, p0}, Lz4/a;-><init>(ILjava/lang/Object;)V

    invoke-interface {p1, v1, v2, v4, v5}, Lcom/sec/android/app/launcher/plugins/icon/IconSettingProviderPlugin;->setup(Ljava/util/function/Consumer;Ljava/util/function/Consumer;Ljava/util/function/Consumer;Ljava/util/function/Supplier;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {p0}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object p0

    :goto_0
    invoke-static {p0}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_7

    const-string p0, "icon plugin version mismatching"

    invoke-static {v0, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;

    if-eqz v0, :cond_3

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lp8/x;

    invoke-direct {v2, p1}, Lp8/x;-><init>(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;

    iget-object p0, p0, Lp8/w;->o:Lp8/d;

    invoke-interface {p1, p0}, Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;->setup(Ljava/util/function/Consumer;)V

    goto :goto_1

    :cond_3
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/home/BlurSettingPlugin;

    if-eqz v0, :cond_6

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v4, Lp8/x;

    invoke-direct {v4, p1}, Lp8/x;-><init>(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    invoke-virtual {v1, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Lcom/sec/android/app/launcher/plugins/home/BlurSettingPlugin;

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_REALTIME_BLUR()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CAPTURED_BLUR()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    move v2, v3

    :cond_5
    iget-object p0, p0, Lp8/w;->p:Lp8/d;

    invoke-interface {p1, p0, v2}, Lcom/sec/android/app/launcher/plugins/home/BlurSettingPlugin;->setup(Ljava/util/function/Consumer;Z)V

    goto :goto_1

    :cond_6
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;

    if-eqz v0, :cond_7

    const/4 v0, 0x4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v3, Lp8/x;

    invoke-direct {v3, p1}, Lp8/x;-><init>(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    invoke-virtual {v1, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lp8/w;->q:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lp8/j;

    check-cast p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;

    iget-object v0, p0, Lp8/j;->l:Lp8/f;

    iget-object v1, p0, Lp8/j;->m:Lp8/f;

    iget-object p0, p0, Lp8/j;->o:Lp8/g;

    invoke-interface {p1, v0, v1, p0, v2}, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;->setup(Ljava/util/function/Consumer;Ljava/util/function/Consumer;Ljava/util/function/Consumer;Z)V

    :cond_7
    :goto_1
    return-void
.end method

.method public final e(Lcom/sec/android/app/launcher/plugins/Plugin;)V
    .locals 2

    const-string v0, "plugin"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/AppsPageLoopingPlugin;

    iget-object v1, p0, Lp8/y;->i:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/AppsListPlugin;

    if-eqz v0, :cond_1

    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/icon/IconSettingProviderPlugin;

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;

    if-eqz v0, :cond_3

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;

    if-eqz v0, :cond_4

    const/4 v0, 0x4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    :goto_0
    invoke-super {p0, p1}, Lp8/y;->e(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    return-void
.end method

.method public final g()Lq8/g;
    .locals 0

    iget-object p0, p0, Lp8/w;->honeySpaceComponentManager:Lq8/g;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeySpaceComponentManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lp8/w;->l:Ljava/lang/String;

    return-object p0
.end method
