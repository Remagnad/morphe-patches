.class public final Lcom/honeyspace/ui/common/util/GroupTask$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/util/GroupTask;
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
    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/GroupTask$Companion;-><init>()V

    return-void
.end method

.method private final convertSplitBounds(Lcom/android/wm/shell/util/SplitBounds;I)Lcom/honeyspace/ui/common/util/SplitBounds;
    .locals 0

    if-nez p1, :cond_0

    new-instance p0, Lcom/honeyspace/ui/common/util/SplitBounds;

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/util/SplitBounds;-><init>(I)V

    goto :goto_0

    :cond_0
    new-instance p0, Lcom/honeyspace/ui/common/util/SplitBounds;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/util/SplitBounds;-><init>(Lcom/android/wm/shell/util/SplitBounds;)V

    :goto_0
    return-object p0
.end method


# virtual methods
.method public final convertTaskList(Ljava/util/List;Landroid/content/Context;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/android/wm/shell/util/GroupedRecentTaskInfo;",
            ">;",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;"
        }
    .end annotation

    const-string p0, "rawTasks"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "context"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/android/systemui/shared/launcher/KeyguardManagerCompat;

    invoke-direct {p0, p2}, Lcom/android/systemui/shared/launcher/KeyguardManagerCompat;-><init>(Landroid/content/Context;)V

    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v0, Lcom/honeyspace/ui/common/util/GroupTask$Companion$convertTaskList$isDeviceLocked$1;

    invoke-direct {v0, p2, p0}, Lcom/honeyspace/ui/common/util/GroupTask$Companion$convertTaskList$isDeviceLocked$1;-><init>(Ljava/util/Map;Lcom/android/systemui/shared/launcher/KeyguardManagerCompat;)V

    new-instance p0, Ljava/util/ArrayList;

    const/16 p2, 0xa

    invoke-static {p1, p2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {p0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wm/shell/util/GroupedRecentTaskInfo;

    invoke-virtual {v1}, Lcom/android/wm/shell/util/GroupedRecentTaskInfo;->getTaskInfoList()Ljava/util/List;

    move-result-object v2

    const-string v3, "it.taskInfoList"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v2, p2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/ActivityManager$RecentTaskInfo;

    new-instance v6, Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-direct {v6, v5}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;-><init>(Landroid/app/TaskInfo;)V

    iget v7, v6, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-static {v6, v5, v7}, Lcom/android/systemui/shared/recents/model/Task;->from(Lcom/android/systemui/shared/recents/model/Task$TaskKey;Landroid/app/TaskInfo;Z)Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v6

    invoke-virtual {v6, v5}, Lcom/android/systemui/shared/recents/model/Task;->setLastSnapshotData(Landroid/app/ActivityManager$RecentTaskInfo;)V

    invoke-interface {v4, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    sget-object v2, Lcom/honeyspace/ui/common/util/GroupTask;->Companion:Lcom/honeyspace/ui/common/util/GroupTask$Companion;

    invoke-virtual {v1}, Lcom/android/wm/shell/util/GroupedRecentTaskInfo;->getSplitBounds()Lcom/android/wm/shell/util/SplitBounds;

    move-result-object v5

    invoke-virtual {v1}, Lcom/android/wm/shell/util/GroupedRecentTaskInfo;->getTaskInfoList()Ljava/util/List;

    move-result-object v6

    const/4 v7, 0x0

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/ActivityManager$RecentTaskInfo;

    iget v6, v6, Landroid/app/ActivityManager$RecentTaskInfo;->taskId:I

    invoke-direct {v2, v5, v6}, Lcom/honeyspace/ui/common/util/GroupTask$Companion;->convertSplitBounds(Lcom/android/wm/shell/util/SplitBounds;I)Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v2

    new-instance v5, Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-virtual {v1}, Lcom/android/wm/shell/util/GroupedRecentTaskInfo;->getTaskInfo1()Landroid/app/ActivityManager$RecentTaskInfo;

    move-result-object v6

    iget-boolean v6, v6, Landroid/app/ActivityManager$RecentTaskInfo;->isRunning:Z

    invoke-virtual {v1}, Lcom/android/wm/shell/util/GroupedRecentTaskInfo;->getTaskInfoList()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/honeyspace/ui/common/util/GroupTaskKt;->access$isCoverScreenTask(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v5, v4, v2, v6, v1}, Lcom/honeyspace/ui/common/util/GroupTask;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;ZLjava/util/List;)V

    invoke-interface {p0, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object p0
.end method
