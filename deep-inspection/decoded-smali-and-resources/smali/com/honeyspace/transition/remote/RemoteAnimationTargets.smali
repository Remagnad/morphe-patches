.class public final Lcom/honeyspace/transition/remote/RemoteAnimationTargets;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final apps:[Landroid/view/RemoteAnimationTarget;

.field private final hasRecents:Z

.field private leashOverlayTarget:Landroid/view/RemoteAnimationTarget;

.field private final mReleaseChecks:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/honeyspace/transition/utils/ReleaseCheck;",
            ">;"
        }
    .end annotation
.end field

.field private final nonApps:[Landroid/view/RemoteAnimationTarget;

.field private released:Z

.field private final tag:Ljava/lang/String;

.field private final targetMode:I

.field private unfilteredApps:[Landroid/view/RemoteAnimationTarget;

.field private final wallpapers:[Landroid/view/RemoteAnimationTarget;


# direct methods
.method public constructor <init>([Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;I)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "RemoteAnimationTargets"

    iput-object v0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->tag:Ljava/lang/String;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->mReleaseChecks:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    if-eqz p1, :cond_4

    array-length v2, p1

    move v3, v1

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v5, p1, v3

    if-nez v5, :cond_0

    const-string v5, "target is null"

    invoke-static {p0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_0
    iget v6, v5, Landroid/view/RemoteAnimationTarget;->mode:I

    if-ne v6, p4, :cond_1

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    iget-object v5, v5, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v5}, Landroid/app/WindowConfiguration;->getActivityType()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_2

    const/4 v5, 0x1

    goto :goto_1

    :cond_2
    move v5, v1

    :goto_1
    or-int/2addr v4, v5

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    move v1, v4

    :cond_4
    iput-object p1, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->unfilteredApps:[Landroid/view/RemoteAnimationTarget;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Landroid/view/RemoteAnimationTarget;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "filteredApps.toArray(arr\u2026Nulls(filteredApps.size))"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, [Landroid/view/RemoteAnimationTarget;

    iput-object p1, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->apps:[Landroid/view/RemoteAnimationTarget;

    iput-object p2, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->wallpapers:[Landroid/view/RemoteAnimationTarget;

    iput p4, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->targetMode:I

    iput-boolean v1, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->hasRecents:Z

    iput-object p3, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->nonApps:[Landroid/view/RemoteAnimationTarget;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->release$lambda$5(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)V

    return-void
.end method

.method private final release([Landroid/view/RemoteAnimationTarget;)V
    .locals 3

    if-eqz p1, :cond_2

    .line 12
    array-length p0, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p0, :cond_2

    aget-object v1, p1, v0

    .line 13
    iget-object v2, v1, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/view/SurfaceControl;->release()V

    .line 14
    :cond_0
    iget-object v1, v1, Landroid/view/RemoteAnimationTarget;->startLeash:Landroid/view/SurfaceControl;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/SurfaceControl;->release()V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static final release$lambda$5(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->release()V

    return-void
.end method


# virtual methods
.method public final addReleaseCheck(Lcom/honeyspace/transition/utils/ReleaseCheck;)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->mReleaseChecks:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final findTask(I)Landroid/view/RemoteAnimationTarget;
    .locals 4

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->apps:[Landroid/view/RemoteAnimationTarget;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    iget v3, v2, Landroid/view/RemoteAnimationTarget;->taskId:I

    if-ne v3, p1, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getApps()[Landroid/view/RemoteAnimationTarget;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->apps:[Landroid/view/RemoteAnimationTarget;

    return-object p0
.end method

.method public final getFirstAppTarget()Landroid/view/RemoteAnimationTarget;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->apps:[Landroid/view/RemoteAnimationTarget;

    array-length v0, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    xor-int/2addr v0, v1

    if-eqz v0, :cond_1

    aget-object p0, p0, v2

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method public final getFirstAppTargetTaskId()I
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->getFirstAppTarget()Landroid/view/RemoteAnimationTarget;

    move-result-object p0

    if-eqz p0, :cond_0

    iget p0, p0, Landroid/view/RemoteAnimationTarget;->taskId:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public final getHomeTarget()Landroid/view/RemoteAnimationTarget;
    .locals 5

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->unfilteredApps:[Landroid/view/RemoteAnimationTarget;

    if-eqz p0, :cond_1

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    iget-object v3, v2, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v3}, Landroid/app/WindowConfiguration;->getActivityType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getLeashOverlayTarget()Landroid/view/RemoteAnimationTarget;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->leashOverlayTarget:Landroid/view/RemoteAnimationTarget;

    return-object p0
.end method

.method public final getNavBarRemoteAnimationTarget()Landroid/view/RemoteAnimationTarget;
    .locals 5

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->nonApps:[Landroid/view/RemoteAnimationTarget;

    if-eqz p0, :cond_1

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    iget v3, v2, Landroid/view/RemoteAnimationTarget;->windowType:I

    const/16 v4, 0x7e3

    if-ne v3, v4, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getNonApps()[Landroid/view/RemoteAnimationTarget;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->nonApps:[Landroid/view/RemoteAnimationTarget;

    return-object p0
.end method

.method public final getRecentTarget()Landroid/view/RemoteAnimationTarget;
    .locals 5

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->unfilteredApps:[Landroid/view/RemoteAnimationTarget;

    if-eqz p0, :cond_1

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    iget-object v3, v2, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v3}, Landroid/app/WindowConfiguration;->getActivityType()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTargetMode()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->targetMode:I

    return p0
.end method

.method public final getUnfilteredApps()[Landroid/view/RemoteAnimationTarget;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->unfilteredApps:[Landroid/view/RemoteAnimationTarget;

    return-object p0
.end method

.method public final getWallpapers()[Landroid/view/RemoteAnimationTarget;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->wallpapers:[Landroid/view/RemoteAnimationTarget;

    return-object p0
.end method

.method public final isAnimatingHome()Z
    .locals 5

    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->unfilteredApps:[Landroid/view/RemoteAnimationTarget;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    iget-object v3, v3, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v3}, Landroid/app/WindowConfiguration;->getActivityType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public final release()V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->released:Z

    if-eqz v0, :cond_0

    return-void

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->mReleaseChecks:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/transition/utils/ReleaseCheck;

    .line 3
    invoke-virtual {v1}, Lcom/honeyspace/transition/utils/ReleaseCheck;->getCanRelease()Z

    move-result v2

    if-nez v2, :cond_1

    .line 4
    new-instance v0, Landroidx/activity/b;

    const/16 v2, 0x1a

    invoke-direct {v0, v2, p0}, Landroidx/activity/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v0}, Lcom/honeyspace/transition/utils/ReleaseCheck;->addOnSafeToReleaseCallback(Ljava/lang/Runnable;)V

    return-void

    .line 5
    :cond_2
    iget-object v0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->mReleaseChecks:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    const/4 v0, 0x1

    .line 6
    iput-boolean v0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->released:Z

    .line 7
    iget-object v0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->unfilteredApps:[Landroid/view/RemoteAnimationTarget;

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->release([Landroid/view/RemoteAnimationTarget;)V

    .line 8
    iget-object v0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->wallpapers:[Landroid/view/RemoteAnimationTarget;

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->release([Landroid/view/RemoteAnimationTarget;)V

    .line 9
    iget-object v0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->nonApps:[Landroid/view/RemoteAnimationTarget;

    invoke-direct {p0, v0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->release([Landroid/view/RemoteAnimationTarget;)V

    .line 10
    iget-object p0, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->leashOverlayTarget:Landroid/view/RemoteAnimationTarget;

    if-eqz p0, :cond_3

    iget-object p0, p0, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    if-eqz p0, :cond_3

    .line 11
    invoke-virtual {p0}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/view/SurfaceControl;->release()V

    :cond_3
    return-void
.end method

.method public final setLeashOverlayTarget(Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->leashOverlayTarget:Landroid/view/RemoteAnimationTarget;

    return-void
.end method

.method public final setUnfilteredApps([Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->unfilteredApps:[Landroid/view/RemoteAnimationTarget;

    return-void
.end method
