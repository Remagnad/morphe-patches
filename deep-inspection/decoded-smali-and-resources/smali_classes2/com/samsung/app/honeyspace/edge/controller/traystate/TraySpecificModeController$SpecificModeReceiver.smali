.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SpecificModeReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;


# direct methods
.method private constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)V

    return-void
.end method

.method public static bridge synthetic a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;)V
    .locals 0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->updateMode()V

    return-void
.end method

.method private handleAction(Landroid/content/Intent;)V
    .locals 10

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SpecificModeReceiver : action = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Edge.TraySpecificModeController"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/16 v3, 0x8

    const/4 v4, 0x4

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, -0x1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "com.sec.android.app.BlackScreen.QuickAppAccess.start"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    :cond_0
    move v8, v3

    goto/16 :goto_0

    :sswitch_1
    const-string v1, "com.sec.android.app.BlackScreen.QuickAppAccess.end"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v8, 0x7

    goto :goto_0

    :sswitch_2
    const-string v1, "com.sec.android.app.kidshome.action.DEFAULT_HOME_CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v8, 0x6

    goto :goto_0

    :sswitch_3
    const-string v1, "com.samsung.android.action.LOCK_TASK_MODE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v8, 0x5

    goto :goto_0

    :sswitch_4
    const-string v1, "com.sec.android.FindingLostPhonePlus.SUBSCRIBE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    move v8, v4

    goto :goto_0

    :sswitch_5
    const-string v1, "com.sec.android.automotive.drivelink.carmodechanged"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v8, 0x3

    goto :goto_0

    :sswitch_6
    const-string v1, "com.samsung.android.video.PLAYER_LOCK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_0

    :cond_6
    move v8, v5

    goto :goto_0

    :sswitch_7
    const-string v1, "com.sec.android.FindingLostPhonePlus.CANCEL"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto :goto_0

    :cond_7
    move v8, v7

    goto :goto_0

    :sswitch_8
    const-string v1, "com.samsung.android.mirrorlink.ML_STATE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_0

    :cond_8
    move v8, v6

    :goto_0
    const/16 v1, 0x200

    const/16 v9, 0x80

    packed-switch v8, :pswitch_data_0

    sget-boolean p1, Lxj/b;->b:Z

    if-nez p1, :cond_c

    goto/16 :goto_1

    :pswitch_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p1, v9, v7}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V

    goto/16 :goto_1

    :pswitch_1
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p1, v9, v6}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V

    goto/16 :goto_1

    :pswitch_2
    const-string v0, "kids_home_mode"

    invoke-virtual {p1, v0, v7}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    const-string v0, "SpecificModeReceiver : kidsMode = "

    invoke-static {v0, p1, v2}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {v0, v7, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V

    goto/16 :goto_1

    :pswitch_3
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "activity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    invoke-virtual {p1}, Landroid/app/ActivityManager;->getLockTaskModeState()I

    move-result p1

    if-eqz p1, :cond_9

    move v6, v7

    :cond_9
    const-string p1, "SpecificModeReceiver : enable = "

    invoke-static {p1, v6, v2}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p1, v3, v6}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V

    goto/16 :goto_1

    :pswitch_4
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p1, v1, v7}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V

    goto/16 :goto_1

    :pswitch_5
    const-string v0, "car_mode_state"

    invoke-virtual {p1, v0, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const-string v0, "SpecificModeReceiver : state = "

    invoke-static {v0, p1, v2}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    if-ne p1, v7, :cond_a

    move v6, v7

    :cond_a
    invoke-static {v0, v4, v6}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V

    goto/16 :goto_1

    :pswitch_6
    const-string v0, "isLocked"

    invoke-virtual {p1, v0, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    const-string v0, "SpecificModeReceiver : isLocked = "

    invoke-static {v0, p1, v2}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    const/16 v1, 0x40

    invoke-static {v0, v1, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V

    goto :goto_1

    :pswitch_7
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p1, v1, v6}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V

    goto :goto_1

    :pswitch_8
    const-string v0, "mlstatus"

    invoke-virtual {p1, v0, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const-string v0, "SpecificModeReceiver : mlStatus = "

    invoke-static {v0, p1, v2}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    if-ne p1, v7, :cond_b

    move v6, v7

    :cond_b
    invoke-static {v0, v5, v6}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V

    goto :goto_1

    :cond_c
    const-string p1, "com.android.phone.UsimDownload.start"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/16 v1, 0x20

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p1, v1, v7}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V

    goto :goto_1

    :cond_d
    const-string p1, "com.android.phone.UsimDownload.end"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p1, v1, v6}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V

    :cond_e
    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7cba9ffa -> :sswitch_8
        -0x6fe0563c -> :sswitch_7
        -0x6619e50a -> :sswitch_6
        -0x4e2c8da9 -> :sswitch_5
        -0x290a5660 -> :sswitch_4
        -0xd655f1f -> :sswitch_3
        0x10c8346 -> :sswitch_2
        0x1e0ce3e -> :sswitch_1
        0xdae3d05 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private updateMode()V
    .locals 5

    sget-boolean v0, Lxj/b;->b:Z

    const/4 v1, 0x1

    const-string v2, "Edge.TraySpecificModeController"

    if-eqz v0, :cond_0

    const-string v0, "ril.domesticOtaStart"

    invoke-static {v0}, Lhi/a;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "true"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "updateMode : Ota Mode"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    const/16 v3, 0x20

    invoke-static {v0, v3, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z

    :cond_0
    :try_start_0
    invoke-static {}, Lk9/c;->S()Lbk/a;

    move-result-object v0

    new-instance v3, Lcom/samsung/android/widget/SemLockPatternUtils;

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    invoke-static {v4}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/samsung/android/widget/SemLockPatternUtils;-><init>(Landroid/content/Context;)V

    invoke-static {}, Lhi/a;->G()I

    move-result v4

    invoke-virtual {v0, v4, v3}, Lbk/a;->d(ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "updateMode : CarrierLockPlus"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;

    const/16 v0, 0x200

    invoke-static {p0, v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Permission grant failure : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public getIntentFilter()Landroid/content/IntentFilter;
    .locals 1

    new-instance p0, Landroid/content/IntentFilter;

    invoke-direct {p0}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "com.sec.android.automotive.drivelink.carmodechanged"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.samsung.android.mirrorlink.ML_STATE"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.samsung.android.action.LOCK_TASK_MODE"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.samsung.android.video.PLAYER_LOCK"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.sec.android.app.BlackScreen.QuickAppAccess.start"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.sec.android.app.BlackScreen.QuickAppAccess.end"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.sec.android.FindingLostPhonePlus.SUBSCRIBE"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.sec.android.FindingLostPhonePlus.CANCEL"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-boolean v0, Lxj/b;->b:Z

    if-eqz v0, :cond_0

    const-string v0, "com.android.phone.UsimDownload.start"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.android.phone.UsimDownload.end"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    :cond_0
    const-string v0, "com.sec.android.app.kidshome.action.DEFAULT_HOME_CHANGE"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object p0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    invoke-direct {p0, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->handleAction(Landroid/content/Intent;)V

    return-void
.end method
