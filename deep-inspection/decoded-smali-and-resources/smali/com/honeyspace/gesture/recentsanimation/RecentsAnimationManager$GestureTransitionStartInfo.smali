.class public final Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "GestureTransitionStartInfo"
.end annotation


# instance fields
.field private final byKey:Z

.field private final fromHome:Z

.field private final isDefaultHome:Z

.field private final isLauncherStarted:Z

.field private final isRecentsStarted:Z

.field private final isRecentsVisible:Z

.field private final playHomeToRecentAnimation:Z

.field final synthetic this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

.field private final topComponentName:Landroid/content/ComponentName;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;ZZZZZLandroid/content/ComponentName;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZZZ",
            "Landroid/content/ComponentName;",
            ")V"
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->this$0:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-boolean p2, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->byKey:Z

    .line 3
    iput-boolean p3, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isRecentsStarted:Z

    .line 4
    iput-boolean p4, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isRecentsVisible:Z

    .line 5
    iput-boolean p5, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->fromHome:Z

    .line 6
    iput-boolean p6, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isDefaultHome:Z

    .line 7
    iput-object p7, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->topComponentName:Landroid/content/ComponentName;

    xor-int/lit8 p1, p3, 0x1

    .line 8
    iput-boolean p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isLauncherStarted:Z

    if-eqz p5, :cond_0

    if-eqz p3, :cond_0

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 9
    :goto_0
    iput-boolean p1, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->playHomeToRecentAnimation:Z

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;ZZZZZLandroid/content/ComponentName;ILkotlin/jvm/internal/f;)V
    .locals 6

    and-int/lit8 v0, p8, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, p2

    :goto_0
    and-int/lit8 v2, p8, 0x2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move v1, p3

    :goto_1
    and-int/lit8 v2, p8, 0x4

    if-eqz v2, :cond_2

    .line 10
    invoke-static {p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getSystemController(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemController;->isRecentsVisible()Z

    move-result v2

    goto :goto_2

    :cond_2
    move v2, p4

    :goto_2
    and-int/lit8 v3, p8, 0x8

    if-eqz v3, :cond_3

    .line 11
    invoke-static {p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getTopTaskUseCase$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isHomeTask()Z

    move-result v3

    goto :goto_3

    :cond_3
    move v3, p5

    :goto_3
    and-int/lit8 v4, p8, 0x10

    if-eqz v4, :cond_4

    .line 12
    invoke-static {p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getRoleComponentObserver(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->isDefaultHome()Z

    move-result v4

    goto :goto_4

    :cond_4
    move v4, p6

    :goto_4
    and-int/lit8 v5, p8, 0x20

    if-eqz v5, :cond_5

    .line 13
    invoke-static {p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;->access$getTopTaskUseCase$p(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->getTopTask()Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object v5

    iget-object v5, v5, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    goto :goto_5

    :cond_5
    move-object v5, p7

    :goto_5
    move-object p2, p0

    move-object p3, p1

    move p4, v0

    move p5, v1

    move p6, v2

    move p7, v3

    move p8, v4

    move-object p9, v5

    .line 14
    invoke-direct/range {p2 .. p9}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;-><init>(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;ZZZZZLandroid/content/ComponentName;)V

    return-void
.end method


# virtual methods
.method public final getByKey()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->byKey:Z

    return p0
.end method

.method public final getFromHome()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->fromHome:Z

    return p0
.end method

.method public final getPlayHomeToRecentAnimation()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->playHomeToRecentAnimation:Z

    return p0
.end method

.method public final getTopComponentName()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->topComponentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final isDefaultHome()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isDefaultHome:Z

    return p0
.end method

.method public final isLauncherStarted()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isLauncherStarted:Z

    return p0
.end method

.method public final isRecentsStarted()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isRecentsStarted:Z

    return p0
.end method

.method public final isRecentsVisible()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager$GestureTransitionStartInfo;->isRecentsVisible:Z

    return p0
.end method
