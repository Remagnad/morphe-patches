.class public final Lo8/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/PluginListener;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public appscreenController:Lp8/c;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public commonController:Lp8/w;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public coroutineScope:Lkotlinx/coroutines/CoroutineScope;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Ljava/lang/String;

.field public folderController:Lp8/i0;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final h:Lcom/android/systemui/shared/condition/d;

.field public hPluginManagerImpl:Lo8/d;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public homescreenController:Lp8/u0;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public i:Z


# direct methods
.method public constructor <init>()V
    .locals 2
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "HPluginHomeUpController"

    iput-object v0, p0, Lo8/b;->e:Ljava/lang/String;

    new-instance v0, Lcom/android/systemui/shared/condition/d;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Lcom/android/systemui/shared/condition/d;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lo8/b;->h:Lcom/android/systemui/shared/condition/d;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    invoke-virtual {p0}, Lo8/b;->b()Lo8/d;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    const/4 v2, 0x1

    invoke-virtual {v0, p0, v1, v2}, Lo8/d;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    invoke-virtual {p0}, Lo8/b;->b()Lo8/d;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;

    invoke-virtual {v0, p0, v1, v2}, Lo8/d;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    invoke-virtual {p0}, Lo8/b;->b()Lo8/d;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;

    invoke-virtual {v0, p0, v1, v2}, Lo8/d;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    invoke-virtual {p0}, Lo8/b;->b()Lo8/d;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;

    invoke-virtual {v0, p0, v1, v2}, Lo8/d;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    invoke-virtual {p0}, Lo8/b;->b()Lo8/d;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/launcher/plugins/folder/FolderLayoutInfo;

    invoke-virtual {v0, p0, v1, v2}, Lo8/d;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    invoke-virtual {p0}, Lo8/b;->b()Lo8/d;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin;

    invoke-virtual {v0, p0, v1, v2}, Lo8/d;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    invoke-virtual {p0}, Lo8/b;->b()Lo8/d;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;

    invoke-virtual {v0, p0, v1, v2}, Lo8/d;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    invoke-virtual {p0}, Lo8/b;->b()Lo8/d;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/launcher/plugins/apptray/AppsPageLoopingPlugin;

    invoke-virtual {v0, p0, v1, v2}, Lo8/d;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    invoke-virtual {p0}, Lo8/b;->b()Lo8/d;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/launcher/plugins/apptray/AppsListPlugin;

    invoke-virtual {v0, p0, v1, v2}, Lo8/d;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    invoke-virtual {p0}, Lo8/b;->b()Lo8/d;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;

    invoke-virtual {v0, p0, v1, v2}, Lo8/d;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    invoke-virtual {p0}, Lo8/b;->b()Lo8/d;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/launcher/plugins/home/BlurSettingPlugin;

    invoke-virtual {v0, p0, v1, v2}, Lo8/d;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    invoke-virtual {p0}, Lo8/b;->b()Lo8/d;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/launcher/plugins/icon/IconSettingProviderPlugin;

    invoke-virtual {v0, p0, v1, v2}, Lo8/d;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    invoke-virtual {p0}, Lo8/b;->b()Lo8/d;

    move-result-object v0

    const-class v1, Lcom/sec/android/app/launcher/plugins/finderaccess/FinderAccessPlugin;

    invoke-virtual {v0, p0, v1, v2}, Lo8/d;->addPluginListener(Lcom/sec/android/app/launcher/plugins/PluginListener;Ljava/lang/Class;Z)V

    return-void
.end method

.method public final b()Lo8/d;
    .locals 0

    iget-object p0, p0, Lo8/b;->hPluginManagerImpl:Lo8/d;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "hPluginManagerImpl"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final c()Lp8/u0;
    .locals 0

    iget-object p0, p0, Lo8/b;->homescreenController:Lp8/u0;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "homescreenController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lo8/b;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onPackageRemoved(Lcom/sec/android/app/launcher/plugins/Plugin;)V
    .locals 4

    const-string v0, "plugin"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onPackageRemoved "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    instance-of v2, p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;

    :goto_0
    if-eqz v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    instance-of v2, p1, Lcom/sec/android/app/launcher/plugins/finderaccess/FinderAccessPlugin;

    :goto_1
    const/4 v3, 0x0

    if-eqz v2, :cond_3

    if-eqz v0, :cond_2

    iget-object p1, p0, Lo8/b;->h:Lcom/android/systemui/shared/condition/d;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lcom/android/systemui/shared/condition/d;->accept(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lo8/b;->c()Lp8/u0;

    move-result-object p1

    iput-object v3, p1, Lp8/u0;->p:Ljava/util/function/Consumer;

    :cond_2
    invoke-virtual {p0}, Lo8/b;->c()Lp8/u0;

    move-result-object p0

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v0, p0, Lp8/u0;->q:Lp8/j0;

    invoke-virtual {v0, p1}, Lp8/j0;->accept(Ljava/lang/Object;)V

    iget-object v0, p0, Lp8/u0;->r:Lp8/j0;

    invoke-virtual {v0, p1}, Lp8/j0;->accept(Ljava/lang/Object;)V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Lp8/u0;->s:Lp8/k0;

    invoke-virtual {p0, p1, v0}, Lp8/k0;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_3
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;

    if-eqz v0, :cond_5

    iget-object p0, p0, Lo8/b;->appscreenController:Lp8/c;

    if-eqz p0, :cond_4

    goto/16 :goto_7

    :cond_4
    const-string p0, "appscreenController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_5
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/folder/FolderControllable;

    if-eqz v0, :cond_7

    iget-object p0, p0, Lo8/b;->folderController:Lp8/i0;

    if-eqz p0, :cond_6

    iget-object p1, p0, Lp8/i0;->l:Lp8/z;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lp8/z;->accept(Ljava/lang/Object;)V

    new-instance p1, Lp8/d0;

    invoke-direct {p1}, Lp8/d0;-><init>()V

    iget-object v0, p0, Lp8/i0;->m:Lp8/z;

    invoke-virtual {v0, p1}, Lp8/z;->accept(Ljava/lang/Object;)V

    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Lp8/i0;->f(I)V

    goto/16 :goto_7

    :cond_6
    const-string p0, "folderController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_7
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/AppsPageLoopingPlugin;

    if-eqz v0, :cond_8

    move v0, v1

    goto :goto_2

    :cond_8
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/AppsListPlugin;

    :goto_2
    if-eqz v0, :cond_9

    move v0, v1

    goto :goto_3

    :cond_9
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/icon/IconSettingProviderPlugin;

    :goto_3
    if-eqz v0, :cond_a

    move v0, v1

    goto :goto_4

    :cond_a
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;

    :goto_4
    if-eqz v0, :cond_b

    move v0, v1

    goto :goto_5

    :cond_b
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/home/BlurSettingPlugin;

    :goto_5
    if-eqz v0, :cond_c

    goto :goto_6

    :cond_c
    instance-of v1, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;

    :goto_6
    if-eqz v1, :cond_e

    iget-object p0, p0, Lo8/b;->commonController:Lp8/w;

    if-eqz p0, :cond_d

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v0, p0, Lp8/w;->m:Lp8/d;

    invoke-virtual {v0, p1}, Lp8/d;->accept(Ljava/lang/Object;)V

    iget-object v0, p0, Lp8/w;->p:Lp8/d;

    invoke-virtual {v0, p1}, Lp8/d;->accept(Ljava/lang/Object;)V

    iget-object v0, p0, Lp8/w;->o:Lp8/d;

    invoke-virtual {v0, p1}, Lp8/d;->accept(Ljava/lang/Object;)V

    iget-object p0, p0, Lp8/w;->r:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lp8/m;

    iget-object v0, p0, Lp8/m;->o:Lp8/k;

    invoke-virtual {v0, p1}, Lp8/k;->accept(Ljava/lang/Object;)V

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v0, p0, Lp8/m;->q:Lp8/k;

    invoke-virtual {v0, p1}, Lp8/k;->accept(Ljava/lang/Object;)V

    iget-object v0, p0, Lp8/m;->r:Lp8/k;

    invoke-virtual {v0, p1}, Lp8/k;->accept(Ljava/lang/Object;)V

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iget-object p0, p0, Lp8/m;->p:Lp8/k;

    invoke-virtual {p0, p1}, Lp8/k;->accept(Ljava/lang/Object;)V

    goto :goto_7

    :cond_d
    const-string p0, "commonController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_e
    :goto_7
    return-void
.end method

.method public final onPluginConnected(Lcom/sec/android/app/launcher/plugins/Plugin;Landroid/content/Context;)V
    .locals 2

    const-string p2, "plugin"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "onPluginConnected "

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lo8/b;->i:Z

    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    if-eqz v0, :cond_0

    move v1, p2

    goto :goto_0

    :cond_0
    instance-of v1, p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;

    :goto_0
    if-eqz v1, :cond_1

    move v1, p2

    goto :goto_1

    :cond_1
    instance-of v1, p1, Lcom/sec/android/app/launcher/plugins/finderaccess/FinderAccessPlugin;

    :goto_1
    if-eqz v1, :cond_3

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lo8/b;->c()Lp8/u0;

    move-result-object p2

    iget-object v0, p0, Lo8/b;->h:Lcom/android/systemui/shared/condition/d;

    iput-object v0, p2, Lp8/u0;->p:Ljava/util/function/Consumer;

    :cond_2
    invoke-virtual {p0}, Lo8/b;->c()Lp8/u0;

    move-result-object p0

    invoke-virtual {p0, p1}, Lp8/u0;->d(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    goto :goto_7

    :cond_3
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    iget-object p0, p0, Lo8/b;->appscreenController:Lp8/c;

    if-eqz p0, :cond_4

    invoke-virtual {p0, p1}, Lp8/c;->d(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    goto :goto_7

    :cond_4
    const-string p0, "appscreenController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/folder/FolderControllable;

    if-eqz v0, :cond_7

    iget-object p0, p0, Lo8/b;->folderController:Lp8/i0;

    if-eqz p0, :cond_6

    invoke-virtual {p0, p1}, Lp8/i0;->d(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    goto :goto_7

    :cond_6
    const-string p0, "folderController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/AppsPageLoopingPlugin;

    if-eqz v0, :cond_8

    move v0, p2

    goto :goto_2

    :cond_8
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/AppsListPlugin;

    :goto_2
    if-eqz v0, :cond_9

    move v0, p2

    goto :goto_3

    :cond_9
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/icon/IconSettingProviderPlugin;

    :goto_3
    if-eqz v0, :cond_a

    move v0, p2

    goto :goto_4

    :cond_a
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;

    :goto_4
    if-eqz v0, :cond_b

    move v0, p2

    goto :goto_5

    :cond_b
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/home/BlurSettingPlugin;

    :goto_5
    if-eqz v0, :cond_c

    goto :goto_6

    :cond_c
    instance-of p2, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;

    :goto_6
    if-eqz p2, :cond_e

    iget-object p0, p0, Lo8/b;->commonController:Lp8/w;

    if-eqz p0, :cond_d

    invoke-virtual {p0, p1}, Lp8/w;->d(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    goto :goto_7

    :cond_d
    const-string p0, "commonController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_e
    :goto_7
    return-void
.end method

.method public final onPluginDisconnected(Lcom/sec/android/app/launcher/plugins/Plugin;)V
    .locals 4

    const-string v0, "plugin"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onPluginDisconnected "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lo8/b;->i:Z

    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    instance-of v2, p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;

    :goto_0
    if-eqz v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    instance-of v2, p1, Lcom/sec/android/app/launcher/plugins/finderaccess/FinderAccessPlugin;

    :goto_1
    const/4 v3, 0x0

    if-eqz v2, :cond_3

    if-eqz v0, :cond_2

    iget-object v0, p0, Lo8/b;->h:Lcom/android/systemui/shared/condition/d;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lcom/android/systemui/shared/condition/d;->accept(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lo8/b;->c()Lp8/u0;

    move-result-object v0

    iput-object v3, v0, Lp8/u0;->p:Ljava/util/function/Consumer;

    :cond_2
    invoke-virtual {p0}, Lo8/b;->c()Lp8/u0;

    move-result-object p0

    invoke-virtual {p0, p1}, Lp8/u0;->e(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    goto :goto_7

    :cond_3
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;

    if-eqz v0, :cond_5

    iget-object p0, p0, Lo8/b;->appscreenController:Lp8/c;

    if-eqz p0, :cond_4

    invoke-virtual {p0, p1}, Lp8/c;->e(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    goto :goto_7

    :cond_4
    const-string p0, "appscreenController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_5
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/folder/FolderControllable;

    if-eqz v0, :cond_7

    iget-object p0, p0, Lo8/b;->folderController:Lp8/i0;

    if-eqz p0, :cond_6

    invoke-virtual {p0, p1}, Lp8/i0;->e(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    goto :goto_7

    :cond_6
    const-string p0, "folderController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_7
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/AppsPageLoopingPlugin;

    if-eqz v0, :cond_8

    move v0, v1

    goto :goto_2

    :cond_8
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/AppsListPlugin;

    :goto_2
    if-eqz v0, :cond_9

    move v0, v1

    goto :goto_3

    :cond_9
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/icon/IconSettingProviderPlugin;

    :goto_3
    if-eqz v0, :cond_a

    move v0, v1

    goto :goto_4

    :cond_a
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;

    :goto_4
    if-eqz v0, :cond_b

    move v0, v1

    goto :goto_5

    :cond_b
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/home/BlurSettingPlugin;

    :goto_5
    if-eqz v0, :cond_c

    goto :goto_6

    :cond_c
    instance-of v1, p1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;

    :goto_6
    if-eqz v1, :cond_e

    iget-object p0, p0, Lo8/b;->commonController:Lp8/w;

    if-eqz p0, :cond_d

    invoke-virtual {p0, p1}, Lp8/w;->e(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    goto :goto_7

    :cond_d
    const-string p0, "commonController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_e
    :goto_7
    return-void
.end method
