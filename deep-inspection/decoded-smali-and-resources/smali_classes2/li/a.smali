.class public final Lli/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lmi/e;

.field public final i:Lgi/a;

.field public final j:Ljava/lang/String;

.field public k:Z

.field public l:Z

.field public m:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lmi/e;Lgi/a;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reflectionContainer"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appLauncher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lli/a;->e:Landroid/content/Context;

    iput-object p2, p0, Lli/a;->h:Lmi/e;

    iput-object p3, p0, Lli/a;->i:Lgi/a;

    const-string p1, "AppsEdge.Multi"

    iput-object p1, p0, Lli/a;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/source/entity/ComponentKey;Z)Landroid/content/ClipData;
    .locals 20

    move-object/from16 v1, p0

    move/from16 v0, p2

    const/4 v2, 0x0

    iput-boolean v2, v1, Lli/a;->k:Z

    iput-boolean v0, v1, Lli/a;->l:Z

    const-string v3, "check_main_activity"

    const-string v4, "application/octet-stream"

    const-string v5, "from_apps_edge"

    const/4 v6, 0x1

    if-nez p1, :cond_0

    new-instance v0, Landroid/content/ClipData$Item;

    invoke-direct {v0, v5}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;)V

    new-instance v1, Landroid/content/ClipData;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v5, v2, v0}, Landroid/content/ClipData;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;Landroid/content/ClipData$Item;)V

    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    const-string v2, "com.samsung.android.content.clipdescription.extra.IGNORE_LEFT_EDGE"

    invoke-virtual {v0, v2, v6}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v2, "com.samsung.android.content.clipdescription.extra.IGNORE_RIGHT_EDGE"

    invoke-virtual {v0, v2, v6}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {v0, v3, v6}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {v1}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/ClipDescription;->setExtras(Landroid/os/PersistableBundle;)V

    return-object v1

    :cond_0
    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7}, Landroid/content/Intent;-><init>()V

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v8

    invoke-virtual {v8, v2}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    sget-object v9, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v10

    iget-object v11, v1, Lli/a;->e:Landroid/content/Context;

    invoke-virtual {v9, v11, v10}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isMultiInstanceComponent(Landroid/content/Context;Landroid/content/ComponentName;)Z

    move-result v9

    if-eqz v9, :cond_1

    new-instance v9, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {v9}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    invoke-virtual {v9, v8, v6}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setStartedFromWindowTypeLauncher(Ljava/lang/Object;Z)V

    :cond_1
    iget-object v9, v1, Lli/a;->h:Lmi/e;

    iget-object v10, v9, Lmi/e;->e:Lmi/b;

    const/4 v12, 0x4

    if-nez v10, :cond_2

    new-instance v10, Lmi/b;

    invoke-direct {v10, v12}, Lmi/b;-><init>(I)V

    iput-object v10, v9, Lmi/e;->e:Lmi/b;

    :cond_2
    iget-object v10, v9, Lmi/e;->e:Lmi/b;

    invoke-static {v10}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v13

    iget-object v14, v1, Lli/a;->i:Lgi/a;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v14, "cn"

    invoke-static {v13, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v13, v6}, Lgi/a;->a(Landroid/content/ComponentName;Z)Landroid/content/Intent;

    move-result-object v13

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v14

    const-string v15, "context"

    invoke-static {v11, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "userHandle"

    invoke-static {v14, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v15, 0x6

    new-array v12, v15, [Ljava/lang/Class;

    const-class v17, Landroid/content/Context;

    aput-object v17, v12, v2

    sget-object v17, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v17, v12, v6

    const/4 v6, 0x2

    const-class v18, Landroid/content/Intent;

    aput-object v18, v12, v6

    const/16 v18, 0x3

    aput-object v17, v12, v18

    const-class v17, Landroid/os/Bundle;

    const/16 v16, 0x4

    aput-object v17, v12, v16

    const-class v17, Landroid/os/UserHandle;

    const/16 v19, 0x5

    aput-object v17, v12, v19

    new-array v15, v15, [Ljava/lang/Object;

    aput-object v11, v15, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v17, 0x1

    aput-object v11, v15, v17

    aput-object v13, v15, v6

    const/high16 v11, 0xa000000

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v15, v18

    const/4 v11, 0x0

    const/4 v13, 0x4

    aput-object v11, v15, v13

    aput-object v14, v15, v19

    const-string v13, "getActivityAsUser"

    invoke-virtual {v10, v13, v12, v15}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeStaticMethod(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/app/PendingIntent;

    const-string v12, "android.intent.extra.PENDING_INTENT"

    invoke-virtual {v7, v12, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v10, "android.intent.extra.USER"

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v12

    invoke-virtual {v7, v10, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v10, "android.intent.extra.ACTIVITY_OPTIONS"

    invoke-virtual {v8}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v8

    invoke-virtual {v7, v10, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    const-string v8, "appsedge"

    invoke-static {v7, v8}, Lcom/honeyspace/common/utils/IntentExtensionKt;->putExtraForDnDSaLogging(Landroid/content/Intent;Ljava/lang/String;)V

    if-eqz v0, :cond_7

    iget-object v0, v9, Lmi/e;->f:Lmi/b;

    if-nez v0, :cond_3

    new-instance v0, Lmi/b;

    const/4 v8, 0x1

    invoke-direct {v0, v8}, Lmi/b;-><init>(I)V

    iput-object v0, v9, Lmi/e;->f:Lmi/b;

    :cond_3
    iget-object v8, v9, Lmi/e;->f:Lmi/b;

    invoke-static {v8}, Lgi/k;->j(Ljava/lang/Object;)V

    const-string v10, "getDragAndDropHelper() "

    invoke-virtual {v8}, Lmi/b;->getBaseClassName()Ljava/lang/String;

    move-result-object v0

    const-string v12, "$Builder"

    invoke-virtual {v0, v12}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v12, v0

    invoke-virtual {v12}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v0, v11

    :goto_0
    if-nez v0, :cond_4

    goto/16 :goto_1

    :cond_4
    :try_start_1
    new-array v12, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v12}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v12

    new-array v13, v2, [Ljava/lang/Object;

    invoke-virtual {v12, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/Class;

    sget-object v15, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v15, v14, v2

    const-string v15, "setInitialDropTargetVisible"

    invoke-static {v14, v13}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [Ljava/lang/Class;

    invoke-virtual {v0, v15, v14}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v14

    new-array v15, v13, [Ljava/lang/Object;

    sget-object v13, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v13, v15, v2

    invoke-virtual {v14, v12, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    const-string v13, "build"

    new-array v14, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v13, v14}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v13, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v12, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/InstantiationException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :catch_2
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :catch_3
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :catch_4
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    move-object v0, v11

    :goto_2
    iput-object v0, v1, Lli/a;->m:Ljava/lang/Object;

    new-array v1, v2, [Ljava/lang/Object;

    const-string v10, "getBinder"

    invoke-virtual {v8, v0, v10, v11, v1}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_5

    goto :goto_3

    :cond_5
    move-object v11, v0

    check-cast v11, Landroid/os/IBinder;

    :goto_3
    iget-object v0, v9, Lmi/e;->d:Lmi/b;

    if-nez v0, :cond_6

    new-instance v0, Lmi/b;

    invoke-direct {v0, v6}, Lmi/b;-><init>(I)V

    iput-object v0, v9, Lmi/e;->d:Lmi/b;

    :cond_6
    iget-object v0, v9, Lmi/e;->d:Lmi/b;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    new-array v1, v6, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v1, v2

    const-class v8, Landroid/os/IBinder;

    const/4 v9, 0x1

    aput-object v8, v1, v9

    new-array v6, v6, [Ljava/lang/Object;

    const-string v8, "com.samsung.android.intent.extra.DRAG_AND_DROP_CLIENT"

    aput-object v8, v6, v2

    aput-object v11, v6, v9

    const-string v2, "putExtra"

    invoke-virtual {v0, v7, v2, v1, v6}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_7
    const/4 v9, 0x1

    :goto_4
    new-instance v0, Landroid/content/ClipDescription;

    const-string v1, "application/vnd.android.activity"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v4, v1}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    new-instance v1, Landroid/os/PersistableBundle;

    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    invoke-virtual {v1, v5, v9}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {v1, v3, v9}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {v0, v1}, Landroid/content/ClipDescription;->setExtras(Landroid/os/PersistableBundle;)V

    new-instance v1, Landroid/content/ClipData$Item;

    invoke-direct {v1, v7}, Landroid/content/ClipData$Item;-><init>(Landroid/content/Intent;)V

    new-instance v2, Landroid/content/ClipData;

    invoke-direct {v2, v0, v1}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    return-object v2
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lli/a;->j:Ljava/lang/String;

    return-object p0
.end method
