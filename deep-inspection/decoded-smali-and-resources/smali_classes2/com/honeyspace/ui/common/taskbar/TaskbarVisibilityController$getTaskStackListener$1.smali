.class public final Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/shared/system/TaskStackChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskStackListener()Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOccludeChangeNotice(Landroid/content/ComponentName;Z)V
    .locals 10

    invoke-super {p0, p1, p2}, Lcom/android/systemui/shared/system/TaskStackChangeListener;->onOccludeChangeNotice(Landroid/content/ComponentName;Z)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$getDeviceStatusSource$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isResume(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Ljava/lang/Boolean;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "onOccludeChangeNotice occlude:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " cn:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " isResume:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isGestureTransition$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isDock(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_2

    :cond_1
    if-eqz p2, :cond_4

    iget-object v4, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v4}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$getLauncherShowing(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_2

    move p2, v2

    goto :goto_0

    :cond_2
    move p2, v1

    :goto_0
    if-eqz p2, :cond_3

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isLauncherPackage(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Landroid/content/ComponentName;)Z

    move-result p0

    if-eqz p0, :cond_3

    move v5, v2

    goto :goto_1

    :cond_3
    move v5, v1

    :goto_1
    const-wide/16 v6, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->updateVisibility$default(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;ZJILjava/lang/Object;)V

    goto :goto_2

    :cond_4
    if-eqz p1, :cond_5

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$getVisibilityChangeJob$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Lkotlinx/coroutines/Job;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-static {p0, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_5
    :goto_2
    return-void
.end method
