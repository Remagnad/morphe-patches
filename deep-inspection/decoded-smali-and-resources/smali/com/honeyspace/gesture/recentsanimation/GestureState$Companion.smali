.class public final Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/recentsanimation/GestureState;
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
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$getFlagForIndex(Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;ILjava/lang/String;)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getFlagForIndex(ILjava/lang/String;)I

    move-result p0

    return p0
.end method

.method private final getFlagForIndex(ILjava/lang/String;)I
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/GestureState$Companion;->getSTATE_NAMES()[Ljava/lang/String;

    move-result-object p0

    aput-object p2, p0, p1

    const/4 p0, 0x1

    shl-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public final getSTATE_APPEAR_TASKLISTVIEW()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_APPEAR_TASKLISTVIEW$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_GESTURE_END()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_GESTURE_END$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_GESTURE_START()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_GESTURE_START$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_GESTURE_START_BYKEY()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_GESTURE_START_BYKEY$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_GESTURE_START_HOME_SCREEN()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_GESTURE_START_HOME_SCREEN$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_GESTURE_START_RECENTS_SCREEN()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_GESTURE_START_RECENTS_SCREEN$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_GESTURE_START_TASK_SCREEN()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_GESTURE_START_TASK_SCREEN$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_HANDLER_INVALIDATED()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_HANDLER_INVALIDATED$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_HOME_ANIMATION_END()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_HOME_ANIMATION_END$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_HOME_ANIMATION_START()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_HOME_ANIMATION_START$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_HOME_PIP_ANIMATION_END()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_HOME_PIP_ANIMATION_END$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_NAMES()[Ljava/lang/String;
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_NAMES$cp()[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getSTATE_RECENTS_ANIMATION_CANCELED()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_RECENTS_ANIMATION_CANCELED$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_RECENTS_ANIMATION_FINISHED()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_RECENTS_ANIMATION_FINISHED$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_RECENTS_ANIMATION_STARTED()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_RECENTS_ANIMATION_STARTED$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_RECENTS_APPEARED()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_RECENTS_APPEARED$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_SETTLED_ON_TARGET()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_SETTLED_ON_TARGET$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_START_RECENTS_ACTIVITY()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_START_RECENTS_ACTIVITY$cp()I

    move-result p0

    return p0
.end method

.method public final getSTATE_START_RECENTS_TRANSITION()I
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/GestureState;->access$getSTATE_START_RECENTS_TRANSITION$cp()I

    move-result p0

    return p0
.end method
