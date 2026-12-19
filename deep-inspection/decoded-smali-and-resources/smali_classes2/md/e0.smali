.class public final Lmd/e0;
.super Lmd/l;
.source "SourceFile"


# static fields
.field public static final m:J


# instance fields
.field public final k:Ljava/lang/String;

.field public final l:Lmd/c0;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    const-wide/16 v0, 0x3

    invoke-static {v0, v1}, Ljava/time/Duration;->ofHours(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    sput-wide v0, Lmd/e0;->m:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lmd/v;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemMaker"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lmd/l;-><init>(Landroid/content/Context;Lmd/v;)V

    const-string p2, "SuggestedAppsProvider[UsedCountItems]"

    iput-object p2, p0, Lmd/e0;->k:Ljava/lang/String;

    new-instance p2, Lmd/c0;

    invoke-direct {p2, p1}, Lmd/c0;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lmd/e0;->l:Lmd/c0;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p4, Lmd/d0;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lmd/d0;

    iget v1, v0, Lmd/d0;->n:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lmd/d0;->n:I

    goto :goto_0

    :cond_0
    new-instance v0, Lmd/d0;

    invoke-direct {v0, p0, p4}, Lmd/d0;-><init>(Lmd/e0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lmd/d0;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lmd/d0;->n:I

    const/4 v3, 0x1

    const-string v4, "myUserHandle()"

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lmd/d0;->k:Ljava/util/Set;

    iget-object p1, v0, Lmd/d0;->j:Ljava/util/Iterator;

    iget-object p2, v0, Lmd/d0;->i:Ljava/util/Set;

    iget-object p3, v0, Lmd/d0;->h:Ljava/util/Set;

    iget-object v2, v0, Lmd/d0;->e:Lmd/e0;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v10, p2

    move-object p2, p0

    move-object p0, v2

    move-object v2, v1

    move-object v1, v0

    move-object v0, p4

    move-object p4, v10

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p4, p0, Lmd/l;->i:I

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v2

    add-int/2addr v2, p4

    iget-object p4, p0, Lmd/e0;->l:Lmd/c0;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lmd/e0;->m:J

    sub-long v7, v5, v7

    :try_start_0
    iget-object v9, p4, Lmd/c0;->i:Landroid/app/usage/UsageStatsManager;

    invoke-virtual {v9, v7, v8, v5, v6}, Landroid/app/usage/UsageStatsManager;->queryAndAggregateUsageStats(JJ)Ljava/util/Map;

    move-result-object v5

    const-string v6, "statsByPackage"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    move-result v6

    xor-int/2addr v6, v3

    if-eqz v6, :cond_3

    new-instance v6, Lmd/b0;

    invoke-direct {v6}, Lmd/b0;-><init>()V

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v5

    new-instance v7, La2/c;

    const/16 v8, 0x1a

    invoke-direct {v7, v8, v6, p4}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v8, Lcom/honeyspace/ui/common/widget/d;

    const/16 v9, 0x1b

    invoke-direct {v8, v9, v7}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-interface {v5, v8}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v5

    invoke-static {v6}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Comparator;->reversed()Ljava/util/Comparator;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object v5

    int-to-long v6, v2

    invoke-interface {v5, v6, v7}, Ljava/util/stream/Stream;->limit(J)Ljava/util/stream/Stream;

    move-result-object v2

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    const-string v5, "fun getFrequentlyUsedApp\u2026 return emptyList()\n    }"

    invoke-static {v2, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Error occurs in getFrequentlyUsedApps()="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p4, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_3
    sget-object v2, Lnm/o;->e:Lnm/o;

    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p4

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v5

    iget v6, p0, Lmd/l;->i:I

    const-string v7, "usageStats: "

    const-string v8, ", filter: "

    const-string v9, ", "

    invoke-static {v7, p4, v8, v5, v9}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p0, p4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object p4

    invoke-static {p4, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v5, Lcom/honeyspace/core/repository/o1;

    invoke-direct {v5, p4, v3}, Lcom/honeyspace/core/repository/o1;-><init>(Landroid/os/UserHandle;I)V

    new-instance p4, Lcom/honeyspace/ui/common/widget/d;

    const/16 v6, 0x19

    invoke-direct {p4, v6, v5}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-interface {p2, p4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    sget-object p4, Ljc/c0;->y:Ljc/c0;

    new-instance v5, Lcom/honeyspace/ui/common/quickoption/c;

    const/4 v6, 0x3

    invoke-direct {v5, v6, p4}, Lcom/honeyspace/ui/common/quickoption/c;-><init>(ILum/c;)V

    invoke-interface {p2, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p2

    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object p4

    invoke-interface {p2, p4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p2

    const-string p4, "null cannot be cast to non-null type kotlin.collections.Set<kotlin.String>"

    invoke-static {p2, p4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Ljava/util/Set;

    invoke-interface {p3, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move-object v10, p2

    move-object p2, p1

    move-object p1, v10

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/app/usage/UsageStats;

    invoke-virtual {p4}, Landroid/app/usage/UsageStats;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_2

    :cond_4
    iget-object v2, p0, Lmd/l;->h:Lmd/v;

    invoke-virtual {p4}, Landroid/app/usage/UsageStats;->getPackageName()Ljava/lang/String;

    move-result-object p4

    const-string v5, "item.packageName"

    invoke-static {p4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v5

    invoke-static {v5, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p0, v0, Lmd/d0;->e:Lmd/e0;

    iput-object p2, v0, Lmd/d0;->h:Ljava/util/Set;

    iput-object p3, v0, Lmd/d0;->i:Ljava/util/Set;

    iput-object p1, v0, Lmd/d0;->j:Ljava/util/Iterator;

    iput-object p2, v0, Lmd/d0;->k:Ljava/util/Set;

    iput v3, v0, Lmd/d0;->n:I

    invoke-virtual {v2, p4, v5, v0}, Lmd/v;->b(Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p4

    if-ne p4, v1, :cond_5

    return-object v1

    :cond_5
    move-object v2, v1

    move-object v1, v0

    move-object v0, p4

    move-object p4, p3

    move-object p3, p2

    :goto_3
    check-cast v0, Lod/a;

    iget v5, p0, Lmd/l;->i:I

    invoke-static {p2, v0, v5}, Luh/a;->b(Ljava/util/Set;Lod/a;I)V

    move-object p2, p3

    move-object p3, p4

    move-object v0, v1

    move-object v1, v2

    goto :goto_2

    :cond_6
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final b(I)V
    .locals 7

    iget-object v0, p0, Lmd/e0;->l:Lmd/c0;

    iget-object v1, v0, Lmd/c0;->e:Landroid/content/Context;

    const-string v2, "appops"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Landroid/app/AppOpsManager;

    if-eqz v3, :cond_0

    check-cast v2, Landroid/app/AppOpsManager;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x0

    if-eqz v2, :cond_3

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v4

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "android:get_usage_stats"

    invoke-virtual {v2, v6, v4, v5}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result v2

    const/4 v4, 0x3

    if-ne v2, v4, :cond_1

    const-string v2, "android.permission.PACKAGE_USAGE_STATS"

    invoke-virtual {v1, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_1
    if-nez v2, :cond_2

    :goto_1
    const/4 v3, 0x1

    :cond_2
    iput-boolean v3, v0, Lmd/c0;->k:Z

    goto :goto_2

    :cond_3
    const-string v1, "Fail to get AppOpsManager to checkPermission"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean v3, v0, Lmd/c0;->k:Z

    :goto_2
    iget-boolean v0, v0, Lmd/c0;->k:Z

    if-eqz v0, :cond_4

    iput p1, p0, Lmd/l;->i:I

    goto :goto_3

    :cond_4
    const-string p1, "UsageStats is disabled"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public final d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    iget-object p0, p0, Lmd/e0;->l:Lmd/c0;

    iget-object p1, p0, Lmd/c0;->j:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    iget-object p0, p0, Lmd/c0;->e:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "context.packageName"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    new-instance p0, Ljava/util/ArrayList;

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {}, Lcom/android/systemui/shared/system/PackageManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/PackageManagerWrapper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/systemui/shared/system/PackageManagerWrapper;->getHomeActivities(Ljava/util/List;)Landroid/content/ComponentName;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v0, :cond_0

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v1, "info.activityInfo.packageName"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const-string p0, "com.android.settings"

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    const-string p0, "android"

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const-string p0, "com.android.systemui"

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const-string p0, "com.google.android.packageinstaller"

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const-string p0, "com.samsung.android.mobileservice"

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const-string p0, "com.samsung.android.MtpApplication"

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const-string p0, "com.sec.android.daemonapp"

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lmd/e0;->k:Ljava/lang/String;

    return-object p0
.end method
