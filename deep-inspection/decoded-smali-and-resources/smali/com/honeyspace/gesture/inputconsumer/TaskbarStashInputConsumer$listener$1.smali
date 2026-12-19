.class public final Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lcom/honeyspace/gesture/utils/Vibrator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "e"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getCancelByActivated()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;

    const-string p1, "skip unstash - cancel by activated"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    invoke-static {v0, p1}, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->access$canStartSearcle(Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;F)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;

    const-string p1, "skip unstash - searcle region"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;

    const-string v0, "unstash taskbar"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->access$getVibrator$p(Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;)Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/gesture/utils/Vibrator;->Companion:Lcom/honeyspace/gesture/utils/Vibrator$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/Vibrator$Companion;->getVIBRATION_COMMON_V()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/utils/Vibrator;->vibrate(I)V

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer$listener$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;->access$getTaskbarController$p(Lcom/honeyspace/gesture/inputconsumer/TaskbarStashInputConsumer;)Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->unStash()V

    return-void
.end method
