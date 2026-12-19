.class public final Lcom/honeyspace/common/utils/TaskStateChecker;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/common/utils/TaskStateChecker;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/utils/TaskStateChecker;

    invoke-direct {v0}, Lcom/honeyspace/common/utils/TaskStateChecker;-><init>()V

    sput-object v0, Lcom/honeyspace/common/utils/TaskStateChecker;->INSTANCE:Lcom/honeyspace/common/utils/TaskStateChecker;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final addTask(Ljava/util/List;Landroid/app/ActivityManager$RunningTaskInfo;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ")V"
        }
    .end annotation

    if-eqz p2, :cond_2

    iget-object p0, p2, Landroid/app/ActivityManager$RunningTaskInfo;->baseActivity:Landroid/content/ComponentName;

    if-eqz p0, :cond_0

    new-instance v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    sget-object v1, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    new-instance v2, Lcom/honeyspace/common/reflection/TaskInfoReflection;

    invoke-direct {v2}, Lcom/honeyspace/common/reflection/TaskInfoReflection;-><init>()V

    invoke-virtual {v2, p2}, Lcom/honeyspace/common/reflection/TaskInfoReflection;->userId(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/common/utils/SemWrapper;->semOf(I)Landroid/os/UserHandle;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    iget-object p0, p2, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    if-eqz p0, :cond_1

    new-instance v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    sget-object v1, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    new-instance v2, Lcom/honeyspace/common/reflection/TaskInfoReflection;

    invoke-direct {v2}, Lcom/honeyspace/common/reflection/TaskInfoReflection;-><init>()V

    invoke-virtual {v2, p2}, Lcom/honeyspace/common/reflection/TaskInfoReflection;->userId(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/common/utils/SemWrapper;->semOf(I)Landroid/os/UserHandle;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    iget-object p0, p2, Landroid/app/ActivityManager$RunningTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p0

    if-eqz p0, :cond_2

    new-instance v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    sget-object v1, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    new-instance v2, Lcom/honeyspace/common/reflection/TaskInfoReflection;

    invoke-direct {v2}, Lcom/honeyspace/common/reflection/TaskInfoReflection;-><init>()V

    invoke-virtual {v2, p2}, Lcom/honeyspace/common/reflection/TaskInfoReflection;->userId(Ljava/lang/Object;)I

    move-result p2

    invoke-virtual {v1, p2}, Lcom/honeyspace/common/utils/SemWrapper;->semOf(I)Landroid/os/UserHandle;

    move-result-object p2

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method

.method private final isValidRunningTaskInfo(Landroid/app/ActivityManager$RunningTaskInfo;I)Z
    .locals 0

    if-eqz p1, :cond_0

    iget-object p0, p1, Landroid/app/ActivityManager$RunningTaskInfo;->baseActivity:Landroid/content/ComponentName;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    iget-object p0, p1, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    if-eqz p0, :cond_1

    new-instance p0, Lcom/honeyspace/common/reflection/TaskInfoReflection;

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/TaskInfoReflection;-><init>()V

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/reflection/TaskInfoReflection;->displayId(Ljava/lang/Object;)I

    move-result p0

    if-nez p0, :cond_1

    new-instance p0, Lcom/honeyspace/common/reflection/TaskInfoReflection;

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/TaskInfoReflection;-><init>()V

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/reflection/TaskInfoReflection;->userId(Ljava/lang/Object;)I

    move-result p0

    if-ne p0, p2, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method


# virtual methods
.method public final getVisibleTask()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getVisibleTasks()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final isShowingComponent(Landroid/content/ComponentName;I)Z
    .locals 4

    const-string v0, "cn"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/utils/TaskStateChecker;->getVisibleTask()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningTaskInfo;

    .line 4
    sget-object v2, Lcom/honeyspace/common/utils/TaskStateChecker;->INSTANCE:Lcom/honeyspace/common/utils/TaskStateChecker;

    invoke-direct {v2, v1, p2}, Lcom/honeyspace/common/utils/TaskStateChecker;->isValidRunningTaskInfo(Landroid/app/ActivityManager$RunningTaskInfo;I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 5
    invoke-direct {v2, v0, v1}, Lcom/honeyspace/common/utils/TaskStateChecker;->addTask(Ljava/util/List;Landroid/app/ActivityManager$RunningTaskInfo;)V

    goto :goto_0

    .line 6
    :cond_1
    new-instance p0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    sget-object v1, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    invoke-virtual {v1, p2}, Lcom/honeyspace/common/utils/SemWrapper;->semOf(I)Landroid/os/UserHandle;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public final isShowingComponent(Ljava/util/List;Landroid/content/ComponentName;II)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;",
            "Landroid/content/ComponentName;",
            "II)Z"
        }
    .end annotation

    const-string p0, "visibleTasks"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "cn"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 9
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningTaskInfo;

    .line 10
    sget-object v2, Lcom/honeyspace/common/utils/TaskStateChecker;->INSTANCE:Lcom/honeyspace/common/utils/TaskStateChecker;

    invoke-direct {v2, v1, p3}, Lcom/honeyspace/common/utils/TaskStateChecker;->isValidRunningTaskInfo(Landroid/app/ActivityManager$RunningTaskInfo;I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 11
    invoke-direct {v2, p0, v1}, Lcom/honeyspace/common/utils/TaskStateChecker;->addTask(Ljava/util/List;Landroid/app/ActivityManager$RunningTaskInfo;)V

    .line 12
    iget v1, v1, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 13
    :cond_1
    new-instance p1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    sget-object v1, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    invoke-virtual {v1, p3}, Lcom/honeyspace/common/utils/SemWrapper;->semOf(I)Landroid/os/UserHandle;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    const/4 p1, 0x1

    if-eqz p0, :cond_2

    return p1

    :cond_2
    const/4 p0, -0x1

    if-eq p4, p0, :cond_3

    .line 14
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    return p1

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public final isShowingPackage(Ljava/lang/String;I)Z
    .locals 5

    const-string p0, "pkg"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object p0

    const/16 v0, 0x14

    invoke-virtual {p0, v0}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getRunningTasks(I)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningTaskInfo;

    sget-object v2, Lcom/honeyspace/common/utils/TaskStateChecker;->INSTANCE:Lcom/honeyspace/common/utils/TaskStateChecker;

    invoke-direct {v2, v1, p2}, Lcom/honeyspace/common/utils/TaskStateChecker;->isValidRunningTaskInfo(Landroid/app/ActivityManager$RunningTaskInfo;I)Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Lcom/honeyspace/common/reflection/TaskInfoReflection;

    invoke-direct {v3}, Lcom/honeyspace/common/reflection/TaskInfoReflection;-><init>()V

    const-string v4, "task"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Lcom/honeyspace/common/reflection/TaskInfoReflection;->isVisibleRequested(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1}, Landroid/app/ActivityManager$RunningTaskInfo;->semIsFreeform()Z

    move-result v3

    if-eqz v3, :cond_0

    :cond_1
    invoke-direct {v2, v0, v1}, Lcom/honeyspace/common/utils/TaskStateChecker;->addTask(Ljava/util/List;Landroid/app/ActivityManager$RunningTaskInfo;)V

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/util/ArrayList;

    const/16 p2, 0xa

    invoke-static {v0, p2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result p2

    invoke-direct {p0, p2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method
