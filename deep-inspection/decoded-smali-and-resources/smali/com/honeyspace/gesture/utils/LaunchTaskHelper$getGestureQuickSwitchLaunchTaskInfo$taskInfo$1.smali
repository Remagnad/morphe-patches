.class final Lcom/honeyspace/gesture/utils/LaunchTaskHelper$getGestureQuickSwitchLaunchTaskInfo$taskInfo$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/utils/LaunchTaskHelper;->getGestureQuickSwitchLaunchTaskInfo(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;FLjava/util/List;Ljava/util/List;Ljava/util/List;Lum/a;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/gesture/utils/LaunchTaskHelper$getGestureQuickSwitchLaunchTaskInfo$taskInfo$1;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$getGestureQuickSwitchLaunchTaskInfo$taskInfo$1;

    invoke-direct {v0}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$getGestureQuickSwitchLaunchTaskInfo$taskInfo$1;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$getGestureQuickSwitchLaunchTaskInfo$taskInfo$1;->INSTANCE:Lcom/honeyspace/gesture/utils/LaunchTaskHelper$getGestureQuickSwitchLaunchTaskInfo$taskInfo$1;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper$getGestureQuickSwitchLaunchTaskInfo$taskInfo$1;->invoke(F)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(F)V
    .locals 0

    .line 1
    return-void
.end method
