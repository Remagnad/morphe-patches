.class public final Lmd/k;
.super Lmd/l;
.source "SourceFile"


# static fields
.field public static final r:J

.field public static final synthetic s:I


# instance fields
.field public final k:Lkotlinx/coroutines/CoroutineScope;

.field public final l:Lum/e;

.field public final m:Ljava/lang/String;

.field public final n:Ljava/util/HashSet;

.field public final o:Ljava/util/ArrayList;

.field public p:J

.field public final q:Landroid/content/SharedPreferences;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    const-wide/16 v0, 0xc

    invoke-static {v0, v1}, Ljava/time/Duration;->ofHours(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    sput-wide v0, Lmd/k;->r:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lmd/v;Lkotlinx/coroutines/CoroutineScope;Lmd/x;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemMaker"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lmd/l;-><init>(Landroid/content/Context;Lmd/v;)V

    iput-object p3, p0, Lmd/k;->k:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lmd/k;->l:Lum/e;

    const-string p2, "SuggestedAppsProvider[InstalledItems]"

    iput-object p2, p0, Lmd/k;->m:Ljava/lang/String;

    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    iput-object p2, p0, Lmd/k;->n:Ljava/util/HashSet;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lmd/k;->o:Ljava/util/ArrayList;

    const-string p2, "com.honeyspace.recents.data.prefs"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string p2, "context.getSharedPrefere\u2026ontext.MODE_PRIVATE\n    )"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lmd/k;->q:Landroid/content/SharedPreferences;

    return-void
.end method

.method public static final e(Lmd/k;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lmd/e;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lmd/e;

    iget v1, v0, Lmd/e;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lmd/e;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lmd/e;

    invoke-direct {v0, p0, p1}, Lmd/e;-><init>(Lmd/k;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lmd/e;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lmd/e;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lmd/e;->h:Ljava/util/ArrayList;

    iget-object v0, v0, Lmd/e;->e:Lmd/k;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v1, p0

    move-object p0, v0

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lmd/l;->j:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lmd/k;->r:J

    sub-long/2addr v4, v6

    iget v6, p0, Lmd/l;->i:I

    add-int/lit8 v6, v6, 0x5

    iput-object p0, v0, Lmd/e;->e:Lmd/k;

    iput-object p1, v0, Lmd/e;->h:Ljava/util/ArrayList;

    iput v3, v0, Lmd/e;->k:I

    invoke-interface {v2, v4, v5, v6, v0}, Lcom/honeyspace/sdk/source/IconSource;->getRecentlyInstalledItem(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_3

    goto :goto_3

    :cond_3
    move-object v1, p1

    move-object p1, v0

    :goto_1
    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_3

    :cond_4
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/IconData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/IconData;->getComponentName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/IconData;->getProfileId()I

    move-result v0

    invoke-virtual {v3, v0}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v0

    if-nez v2, :cond_6

    goto :goto_2

    :cond_6
    iget-object v3, p0, Lmd/l;->e:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "cn.packageName"

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "context"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "user"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "launcherapps"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type android.content.pm.LauncherApps"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/content/pm/LauncherApps;

    invoke-virtual {v3, v2, v0}, Landroid/content/pm/LauncherApps;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v0

    const-string v2, "launcherApps.getActivityList(packageName, user)"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    iget v2, p0, Lmd/l;->i:I

    add-int/lit8 v2, v2, 0x5

    if-lt v0, v2, :cond_5

    :cond_7
    :goto_3
    return-object v1
.end method


# virtual methods
.method public final a(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    instance-of v2, v1, Lmd/c;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lmd/c;

    iget v3, v2, Lmd/c;->p:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lmd/c;->p:I

    goto :goto_0

    :cond_0
    new-instance v2, Lmd/c;

    invoke-direct {v2, v0, v1}, Lmd/c;-><init>(Lmd/k;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Lmd/c;->n:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Lmd/c;->p:I

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    if-ne v4, v5, :cond_1

    iget-object v0, v2, Lmd/c;->m:Ljava/util/Set;

    iget-object v4, v2, Lmd/c;->l:Ljava/util/Iterator;

    iget-object v6, v2, Lmd/c;->k:Ljava/util/ArrayList;

    iget-object v7, v2, Lmd/c;->j:Ljava/util/Set;

    iget-object v8, v2, Lmd/c;->i:Ljava/util/Set;

    iget-object v9, v2, Lmd/c;->h:Ljava/util/Set;

    iget-object v10, v2, Lmd/c;->e:Lmd/k;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v18, v1

    move-object v1, v0

    move-object v0, v10

    move-object v10, v6

    move-object v6, v3

    move-object v3, v7

    move-object v7, v4

    move-object v4, v2

    move-object v2, v9

    move-object/from16 v9, v18

    goto/16 :goto_8

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v1, Ljava/util/ArrayList;

    iget-object v4, v0, Lmd/k;->o:Ljava/util/ArrayList;

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v4, v0, Lmd/k;->n:Ljava/util/HashSet;

    invoke-virtual {v4}, Ljava/util/HashSet;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    sget-object v4, Lnm/o;->e:Lnm/o;

    goto :goto_1

    :cond_3
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-class v8, Landroid/os/UserManager;

    iget-object v9, v0, Lmd/l;->e:Landroid/content/Context;

    invoke-virtual {v9, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v8

    const-string v9, "null cannot be cast to non-null type android.os.UserManager"

    invoke-static {v8, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Landroid/os/UserManager;

    invoke-virtual {v8}, Landroid/os/UserManager;->getUserProfiles()Ljava/util/List;

    move-result-object v8

    const-string v9, "context.getSystemService\u2026UserManager).userProfiles"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v9, Lp8/g;

    invoke-direct {v9, v8, v0, v5, v6}, Lp8/g;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->forEach(Ljava/util/function/Consumer;)V

    invoke-virtual {v4}, Ljava/util/HashSet;->clear()V

    sget-object v4, Ljc/c0;->x:Ljc/c0;

    new-instance v7, Lcom/honeyspace/ui/common/widget/d;

    const/16 v8, 0x17

    invoke-direct {v7, v8, v4}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    move-object v4, v6

    :goto_1
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v4, Ljava/util/ArrayList;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, v0, Lmd/k;->p:J

    cmp-long v8, v8, v6

    if-lez v8, :cond_4

    new-instance v8, Ljava/util/Date;

    iget-wide v9, v0, Lmd/k;->p:J

    invoke-direct {v8, v9, v10}, Ljava/util/Date;-><init>(J)V

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9, v6, v7}, Ljava/util/Date;-><init>(J)V

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Invalid init time: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ". Reset to "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-wide v6, v0, Lmd/k;->p:J

    :cond_4
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v7}, Landroid/content/pm/LauncherActivityInfo;->getFirstInstallTime()J

    move-result-wide v8

    invoke-virtual {v7}, Landroid/content/pm/LauncherActivityInfo;->getLabel()Ljava/lang/CharSequence;

    move-result-object v10

    const-string v11, "info.label"

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v11, v0, Lmd/k;->p:J

    cmp-long v11, v8, v11

    if-gez v11, :cond_6

    goto :goto_3

    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    cmp-long v13, v8, v11

    if-lez v13, :cond_7

    new-instance v13, Ljava/util/Date;

    invoke-direct {v13, v11, v12}, Ljava/util/Date;-><init>(J)V

    new-instance v11, Ljava/util/Date;

    invoke-direct {v11, v8, v9}, Ljava/util/Date;-><init>(J)V

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Invalid installed time: ["

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, "] current="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, ", installed="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_3

    :cond_7
    sub-long/2addr v11, v8

    sget-wide v8, Lmd/k;->r:J

    cmp-long v8, v11, v8

    if-gez v8, :cond_8

    move v8, v5

    goto :goto_4

    :cond_8
    :goto_3
    const/4 v8, 0x0

    :goto_4
    if-nez v8, :cond_9

    goto :goto_2

    :cond_9
    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v6, v9}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v10}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_a
    invoke-virtual {v7}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_b

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    iget v8, v0, Lmd/l;->i:I

    if-lt v7, v8, :cond_5

    :cond_c
    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v7, v1

    move-object v6, v3

    move-object v8, v4

    move-object/from16 v1, p1

    move-object/from16 v3, p3

    move-object v4, v2

    move-object/from16 v2, p2

    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x0

    if-eqz v9, :cond_12

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/content/pm/LauncherActivityInfo;

    const-string v11, "info"

    invoke-static {v9, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v11, v0, Lmd/l;->h:Lmd/v;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v9}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v11

    if-eqz v11, :cond_e

    invoke-virtual {v9}, Landroid/content/pm/LauncherActivityInfo;->getUser()Landroid/os/UserHandle;

    move-result-object v11

    if-nez v11, :cond_d

    goto :goto_7

    :cond_d
    new-instance v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v9}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v11

    const-string v12, "info.componentName"

    invoke-static {v11, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Landroid/content/pm/LauncherActivityInfo;->getUser()Landroid/os/UserHandle;

    move-result-object v9

    const-string v12, "info.user"

    invoke-static {v9, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v11, v9}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    :cond_e
    :goto_7
    if-nez v10, :cond_f

    goto :goto_6

    :cond_f
    invoke-static {v10, v2, v3}, Lmd/l;->c(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/Set;Ljava/util/Set;)Z

    move-result v9

    if-nez v9, :cond_10

    goto :goto_6

    :cond_10
    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v10

    iput-object v0, v4, Lmd/c;->e:Lmd/k;

    iput-object v1, v4, Lmd/c;->h:Ljava/util/Set;

    iput-object v2, v4, Lmd/c;->i:Ljava/util/Set;

    iput-object v3, v4, Lmd/c;->j:Ljava/util/Set;

    iput-object v8, v4, Lmd/c;->k:Ljava/util/ArrayList;

    iput-object v7, v4, Lmd/c;->l:Ljava/util/Iterator;

    iput-object v1, v4, Lmd/c;->m:Ljava/util/Set;

    iput v5, v4, Lmd/c;->p:I

    iget-object v11, v0, Lmd/l;->h:Lmd/v;

    invoke-virtual {v11, v9, v10, v4}, Lmd/v;->b(Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v6, :cond_11

    return-object v6

    :cond_11
    move-object v10, v8

    move-object v8, v2

    move-object v2, v1

    :goto_8
    check-cast v9, Lod/a;

    iget v11, v0, Lmd/l;->i:I

    invoke-static {v1, v9, v11}, Luh/a;->b(Ljava/util/Set;Lod/a;I)V

    move-object v1, v2

    move-object v2, v8

    move-object v8, v10

    goto :goto_6

    :cond_12
    iget-object v12, v0, Lmd/k;->k:Lkotlinx/coroutines/CoroutineScope;

    const/4 v13, 0x0

    const/4 v14, 0x0

    new-instance v15, Lmd/d;

    invoke-direct {v15, v0, v8, v10}, Lmd/d;-><init>(Lmd/k;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)V

    const/16 v16, 0x3

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method

.method public final d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p1, Lmd/f;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lmd/f;

    iget v1, v0, Lmd/f;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lmd/f;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lmd/f;

    invoke-direct {v0, p0, p1}, Lmd/f;-><init>(Lmd/k;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lmd/f;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lmd/f;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lmd/f;->e:Ljava/util/ArrayList;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Lmd/i;

    const/4 v2, 0x0

    invoke-direct {p1, p0, v2}, Lmd/i;-><init>(Lmd/k;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v4, Lmd/j;

    invoke-direct {v4, p0, v2}, Lmd/j;-><init>(Lmd/k;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v4}, Lkotlinx/coroutines/flow/FlowKt;->catch(Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    sget-object v4, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    invoke-virtual {v4}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->getEagerly()Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object v4

    const/4 v5, 0x0

    iget-object v6, p0, Lmd/k;->k:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1, v6, v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->shareIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;I)Lkotlinx/coroutines/flow/SharedFlow;

    iget-object p1, p0, Lmd/k;->q:Landroid/content/SharedPreferences;

    const-string v4, "KEY_INIT_TIME"

    const-wide/16 v5, 0x0

    invoke-interface {p1, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    iput-wide v7, p0, Lmd/k;->p:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-wide v9, p0, Lmd/k;->p:J

    cmp-long v5, v9, v5

    if-eqz v5, :cond_3

    cmp-long v5, v9, v7

    if-lez v5, :cond_4

    :cond_3
    iput-wide v7, p0, Lmd/k;->p:J

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-wide v5, p0, Lmd/k;->p:J

    invoke-interface {p1, v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_4
    new-instance p1, Ljava/util/Date;

    iget-wide v4, p0, Lmd/k;->p:J

    invoke-direct {p1, v4, v5}, Ljava/util/Date;-><init>(J)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Initialized time="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lmd/k;->n:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    iget-object v4, p0, Lmd/k;->k:Lkotlinx/coroutines/CoroutineScope;

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lmd/g;

    invoke-direct {v7, p0, v2}, Lmd/g;-><init>(Lmd/k;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object p1

    iget-object p0, p0, Lmd/k;->o:Ljava/util/ArrayList;

    iput-object p0, v0, Lmd/f;->e:Ljava/util/ArrayList;

    iput v3, v0, Lmd/f;->j:I

    invoke-interface {p1, v0}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    return-object v1

    :cond_5
    :goto_1
    check-cast p1, Ljava/util/Collection;

    invoke-interface {p0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lmd/k;->m:Ljava/lang/String;

    return-object p0
.end method
