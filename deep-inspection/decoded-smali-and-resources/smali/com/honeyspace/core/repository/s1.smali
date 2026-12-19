.class public final Lcom/honeyspace/core/repository/s1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public builtInPluginProver:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/HoneyPlugin;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Landroid/content/Context;

.field public final h:Ljava/lang/String;

.field public honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final i:Ljava/util/LinkedHashMap;

.field public j:Lcom/honeyspace/sdk/HoneyFactory;

.field public k:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public l:Lcom/honeyspace/sdk/HoneySystemSource;

.field public m:Lcom/honeyspace/sdk/HoneySystemController;

.field public final n:Landroid/content/pm/PackageManager;

.field public o:Lcom/honeyspace/core/repository/r1;

.field public p:Ljava/lang/ref/WeakReference;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "applicationContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/core/repository/s1;->e:Landroid/content/Context;

    const-string v0, "PluginManager"

    iput-object v0, p0, Lcom/honeyspace/core/repository/s1;->h:Ljava/lang/String;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/core/repository/s1;->i:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/core/repository/s1;->n:Landroid/content/pm/PackageManager;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/honeyspace/core/repository/s1;->p:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneyPlugin;
    .locals 24

    move-object/from16 v1, p0

    const/4 v0, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    invoke-static/range {p1 .. p1}, Ldn/n;->s0(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move v3, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v3, v0

    :goto_1
    iget-object v4, v1, Lcom/honeyspace/core/repository/s1;->e:Landroid/content/Context;

    if-eqz v3, :cond_2

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object/from16 v3, p1

    :goto_2
    iget-object v5, v1, Lcom/honeyspace/core/repository/s1;->i:Ljava/util/LinkedHashMap;

    invoke-virtual {v5, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/HoneyPlugin;

    if-nez v6, :cond_14

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6, v2}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    const-string v7, "honeySharedData"

    const-string v8, "honeySystemController"

    const-string v9, "honeySystemSource"

    const-string v10, "honeyDataSource"

    const-string v11, "honeyFactory"

    const/4 v12, 0x0

    if-eqz v6, :cond_b

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "applicationContext.packageName"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_a

    iget-object v2, v1, Lcom/honeyspace/core/repository/s1;->builtInPluginProver:Ljavax/inject/Provider;

    if-eqz v2, :cond_9

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcom/honeyspace/sdk/HoneyPlugin;

    iget-object v14, v1, Lcom/honeyspace/core/repository/s1;->e:Landroid/content/Context;

    iget-object v3, v1, Lcom/honeyspace/core/repository/s1;->p:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    if-nez v3, :cond_3

    move-object v15, v4

    goto :goto_3

    :cond_3
    move-object v15, v3

    :goto_3
    iget-object v3, v1, Lcom/honeyspace/core/repository/s1;->j:Lcom/honeyspace/sdk/HoneyFactory;

    if-eqz v3, :cond_8

    iget-object v4, v1, Lcom/honeyspace/core/repository/s1;->k:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz v4, :cond_7

    iget-object v6, v1, Lcom/honeyspace/core/repository/s1;->l:Lcom/honeyspace/sdk/HoneySystemSource;

    if-eqz v6, :cond_6

    iget-object v9, v1, Lcom/honeyspace/core/repository/s1;->m:Lcom/honeyspace/sdk/HoneySystemController;

    if-eqz v9, :cond_5

    iget-object v1, v1, Lcom/honeyspace/core/repository/s1;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    if-eqz v1, :cond_4

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v6

    move-object/from16 v19, v9

    move-object/from16 v20, v1

    invoke-interface/range {v13 .. v20}, Lcom/honeyspace/sdk/HoneyPlugin;->onCreate(Landroid/content/Context;Landroid/content/Context;Lcom/honeyspace/sdk/HoneyFactory;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneySharedData;)V

    const-string v1, "builtInPluginProver.get(\u2026          )\n            }"

    invoke-static {v2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/sdk/HoneyPlugin;

    invoke-interface {v5, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_4
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_5
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_6
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_7
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_8
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_9
    const-string v0, "builtInPluginProver"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_a
    :goto_4
    check-cast v2, Lcom/honeyspace/sdk/HoneyPlugin;

    return-object v2

    :cond_b
    new-instance v6, Landroid/content/Intent;

    const-string v13, "com.samsung.android.app.honeyspace.action.PLUGIN_HONEY"

    invoke-direct {v6, v13}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    const-wide/16 v13, 0x200

    invoke-static {v13, v14}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    move-result-object v13

    iget-object v14, v1, Lcom/honeyspace/core/repository/s1;->n:Landroid/content/pm/PackageManager;

    invoke-virtual {v14, v6, v13}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List;

    move-result-object v6

    const-string v13, "packageManager.queryInte\u2026  )\n                    )"

    invoke-static {v6, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v15, "get() packageName="

    invoke-direct {v13, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", result="

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    xor-int/2addr v3, v0

    if-eqz v3, :cond_13

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-eqz v3, :cond_13

    iget-object v6, v3, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v3, v3, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    const-wide/16 v15, 0x0

    :try_start_0
    invoke-static/range {v15 .. v16}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    move-result-object v13

    invoke-virtual {v14, v6, v13}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Landroid/content/pm/ApplicationInfo;

    move-result-object v13

    const-string v14, "packageManager.getApplic\u2026Flags.of(0)\n            )"

    invoke-static {v13, v14}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v14, Ldalvik/system/PathClassLoader;

    iget-object v13, v13, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/core/repository/s1;->b()Lcom/honeyspace/core/repository/r1;

    move-result-object v15

    invoke-direct {v14, v13, v15}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    new-instance v13, Lcom/honeyspace/common/plugin/PluginContextWrapper;

    invoke-virtual {v4, v6, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v2

    const-string v15, "applicationContext.createPackageContext(pkg, 0)"

    invoke-static {v2, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v13, v2, v4, v14}, Lcom/honeyspace/common/plugin/PluginContextWrapper;-><init>(Landroid/content/Context;Landroid/content/Context;Ljava/lang/ClassLoader;)V

    invoke-static {v3, v0, v14}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    const-class v2, Lcom/honeyspace/sdk/HoneyPlugin;

    invoke-virtual {v2, v0}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyPlugin;

    if-eqz v0, :cond_11

    const-string v2, "pkg"

    invoke-static {v6, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v5, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, v1, Lcom/honeyspace/core/repository/s1;->e:Landroid/content/Context;

    iget-object v3, v1, Lcom/honeyspace/core/repository/s1;->j:Lcom/honeyspace/sdk/HoneyFactory;

    if-eqz v3, :cond_10

    iget-object v4, v1, Lcom/honeyspace/core/repository/s1;->k:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz v4, :cond_f

    iget-object v5, v1, Lcom/honeyspace/core/repository/s1;->l:Lcom/honeyspace/sdk/HoneySystemSource;

    if-eqz v5, :cond_e

    iget-object v6, v1, Lcom/honeyspace/core/repository/s1;->m:Lcom/honeyspace/sdk/HoneySystemController;

    if-eqz v6, :cond_d

    iget-object v8, v1, Lcom/honeyspace/core/repository/s1;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    if-eqz v8, :cond_c

    move-object/from16 v16, v0

    move-object/from16 v17, v2

    move-object/from16 v18, v13

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    move-object/from16 v21, v5

    move-object/from16 v22, v6

    move-object/from16 v23, v8

    invoke-interface/range {v16 .. v23}, Lcom/honeyspace/sdk/HoneyPlugin;->onCreate(Landroid/content/Context;Landroid/content/Context;Lcom/honeyspace/sdk/HoneyFactory;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneySharedData;)V

    iget-object v2, v1, Lcom/honeyspace/core/repository/s1;->p:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    if-eqz v2, :cond_12

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/HoneyPlugin;->setUiContext(Landroid/content/Context;)V

    goto :goto_5

    :cond_c
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_d
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_e
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_f
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_10
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_11
    move-object v0, v12

    :cond_12
    :goto_5
    if-eqz v0, :cond_13

    return-object v0

    :cond_13
    const-string v0, "Plugin loading failed."

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v12

    :cond_14
    return-object v6
.end method

.method public final b()Lcom/honeyspace/core/repository/r1;
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/honeyspace/core/repository/s1;->o:Lcom/honeyspace/core/repository/r1;

    if-nez v1, :cond_1

    const-class v1, Lcom/honeyspace/core/repository/s1;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    if-eqz v1, :cond_0

    new-instance v2, Lcom/honeyspace/core/repository/r1;

    const-string v3, "com.honeyspace.sdk"

    const-string v4, "com.honeyspace.common"

    const-string v5, "com.honeyspace.ui.common.data."

    const-string v6, "com.honeyspace.ui.common.di."

    const-string v7, "com.honeyspace.ui.common.entity."

    const-string v8, "com.honeyspace.ui.common.quickoption."

    const-string v9, "com.honeyspace.ui.common.drag."

    const-string v10, "com.honeyspace.ui.common.iconview"

    const-string v11, "androidx.core.util"

    const-string v12, "androidx.lifecycle"

    const-string v13, "dagger.hilt"

    const-string v14, "javax.inject"

    const-string v15, "kotlin."

    const-string v16, "kotlinx."

    filled-new-array/range {v3 .. v16}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ltm/a;->s0([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Lcom/honeyspace/core/repository/r1;-><init>(Ljava/lang/ClassLoader;Ljava/util/Set;)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iput-object v2, v0, Lcom/honeyspace/core/repository/s1;->o:Lcom/honeyspace/core/repository/r1;

    :cond_1
    iget-object v0, v0, Lcom/honeyspace/core/repository/s1;->o:Lcom/honeyspace/core/repository/r1;

    return-object v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/s1;->h:Ljava/lang/String;

    return-object p0
.end method
