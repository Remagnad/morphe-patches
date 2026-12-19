.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TrayVisibilityReceiver"
.end annotation


# static fields
.field private static final SERVICE_BOX_STATE_HIDE_FULL_SCREEN:I = 0x2

.field private static final SERVICE_BOX_STATE_SHOW_FULL_SCREEN:I = 0x1


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;


# direct methods
.method private constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)V

    return-void
.end method


# virtual methods
.method public getIntentFilter()Landroid/content/IntentFilter;
    .locals 1

    new-instance p0, Landroid/content/IntentFilter;

    invoke-direct {p0}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "com.samsung.keyguard.KEYGUARD_STATE_UPDATE"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.samsung.keyguard.FACE_UNLOCK_STATE"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.samsung.systemui.statusbar.ANIMATING"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.samsung.systemui.statusbar.COLLAPSED"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.samsung.systemui.statusbar.EXPANDED"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.PHONE_STATE"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.android.keyguard.servicebox.STATE_CHANGED"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "com.samsung.internal.policy.impl.Keyguard.PCW_UNLOCKED"

    invoke-virtual {p0, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object p0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "TrayVisibilityReceiver action :"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "Edge.TrayVisibilityController"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    sparse-switch v4, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v4, "com.samsung.internal.policy.impl.Keyguard.PCW_UNLOCKED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v3, 0x8

    goto/16 :goto_1

    :sswitch_1
    const-string v4, "com.samsung.systemui.statusbar.EXPANDED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x7

    goto :goto_1

    :sswitch_2
    const-string v4, "com.android.keyguard.servicebox.STATE_CHANGED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    const/4 v3, 0x6

    goto :goto_1

    :sswitch_3
    const-string v4, "com.samsung.systemui.statusbar.COLLAPSED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    :cond_3
    const/4 v3, 0x5

    goto :goto_1

    :sswitch_4
    const-string v4, "com.samsung.keyguard.KEYGUARD_STATE_UPDATE"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_0

    :cond_4
    const/4 v3, 0x4

    goto :goto_1

    :sswitch_5
    const-string v4, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_0

    :cond_5
    const/4 v3, 0x3

    goto :goto_1

    :sswitch_6
    const-string v4, "com.samsung.systemui.statusbar.ANIMATING"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    goto :goto_0

    :cond_6
    move v3, v6

    goto :goto_1

    :sswitch_7
    const-string v4, "android.intent.action.PHONE_STATE"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    goto :goto_0

    :cond_7
    move v3, v7

    goto :goto_1

    :sswitch_8
    const-string v4, "com.samsung.keyguard.FACE_UNLOCK_STATE"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    goto :goto_0

    :cond_8
    move v3, v8

    goto :goto_1

    :goto_0
    const/4 v3, -0x1

    :goto_1
    const-string v4, "state"

    const-wide/16 v9, 0x32

    const/16 v11, 0x800

    const/16 v12, 0x200

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_a

    :pswitch_0
    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

    move-result-object v0

    invoke-interface {v0, v8}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;->applySecurityPanel(Z)V

    goto/16 :goto_a

    :pswitch_1
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Landroid/app/KeyguardManager;

    move-result-object v1

    invoke-static {v1}, Lhi/a;->N0(Landroid/app/KeyguardManager;)Z

    move-result v1

    if-eqz v1, :cond_15

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Z

    move-result v1

    if-eqz v1, :cond_15

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v1, v11, v11, v7}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;IIZ)V

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    goto/16 :goto_a

    :pswitch_2
    invoke-virtual {v2, v4, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    if-ne v1, v7, :cond_9

    goto :goto_2

    :cond_9
    move v7, v8

    :goto_2
    const/high16 v1, 0x80000

    invoke-static {v2, v1, v1, v7}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;IIZ)V

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    goto/16 :goto_a

    :pswitch_3
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v1, v12}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->g(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;I)Z

    move-result v1

    if-nez v1, :cond_a

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v1, v11}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->g(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;I)Z

    move-result v1

    if-eqz v1, :cond_15

    :cond_a
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v1, v12, v12, v8}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;IIZ)V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v1, v11, v11, v8}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;IIZ)V

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v0, v9, v10}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->k(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;J)V

    goto/16 :goto_a

    :pswitch_4
    const-string v3, "showing"

    invoke-virtual {v2, v3, v8}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "occluded"

    invoke-virtual {v2, v4, v8}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    const-string v11, "bouncerShowing"

    invoke-virtual {v2, v11, v8}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v15

    const-string v11, "timeStamp"

    const-wide/16 v12, 0x0

    invoke-virtual {v2, v11, v12, v13}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v13

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lhk/a0;->a(Landroid/content/Context;)Lhk/a0;

    move-result-object v2

    invoke-virtual {v2}, Lhk/a0;->b()V

    new-instance v2, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;

    move-object v11, v2

    move v12, v3

    move-wide/from16 v17, v13

    move v13, v4

    move v14, v15

    move v7, v15

    move-wide/from16 v15, v17

    invoke-direct/range {v11 .. v16}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;-><init>(ZZZJ)V

    iget-object v11, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v11, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->j(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$KeyguardState;)V

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lhk/a0;->a(Landroid/content/Context;)Lhk/a0;

    move-result-object v2

    move v11, v8

    :goto_3
    if-ge v11, v6, :cond_c

    iget-object v12, v2, Lhk/a0;->c:[I

    aget v12, v12, v11

    iget-object v13, v2, Lhk/a0;->b:[I

    aget v13, v13, v11

    if-eq v12, v13, :cond_b

    const/16 v19, 0x1

    goto :goto_4

    :cond_b
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_c
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move/from16 v19, v8

    :goto_4
    if-eqz v19, :cond_d

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v2, v9, v10}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->k(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;J)V

    :cond_d
    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v2, v1, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->f(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;Landroid/content/Context;Z)Z

    move-result v1

    if-eqz v1, :cond_e

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

    move-result-object v1

    invoke-interface {v1, v3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;->applySecurityPanel(Z)V

    :cond_e
    invoke-static {}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->l()Z

    move-result v1

    if-eqz v1, :cond_15

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ACTION_KEYGUARD_STATE_UPDATE : [showing:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "][occluded:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "][bouncerShowing:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "][timeStamp:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v2, v17

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/a0;->a(Landroid/content/Context;)Lhk/a0;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[Sim state : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move v4, v8

    :goto_5
    const-string v7, " "

    if-ge v4, v6, :cond_f

    iget-object v9, v0, Lhk/a0;->b:[I

    aget v9, v9, v4

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_f
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "][Prev Sim state : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v4, v8

    :goto_6
    if-ge v4, v6, :cond_10

    iget-object v9, v0, Lhk/a0;->c:[I

    aget v9, v9, v4

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_10
    const-string v4, "][Sim state str: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_7
    if-ge v8, v6, :cond_11

    iget-object v4, v0, Lhk/a0;->a:[Ljava/lang/String;

    aget-object v4, v4, v8

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    :cond_11
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_a

    :pswitch_5
    sget-boolean v1, Lhk/a0;->e:Z

    if-eqz v1, :cond_14

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/a0;->a(Landroid/content/Context;)Lhk/a0;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "slot"

    invoke-virtual {v2, v3, v8}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "ss"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Lhk/a0;->a:[Ljava/lang/String;

    aput-object v2, v1, v3

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lhk/a0;->a(Landroid/content/Context;)Lhk/a0;

    move-result-object v2

    move v3, v8

    :goto_8
    if-ge v3, v6, :cond_13

    iget-object v4, v2, Lhk/a0;->a:[Ljava/lang/String;

    aget-object v4, v4, v3

    const-string v5, "LOCKED"

    invoke-static {v5, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_12

    const/4 v7, 0x1

    goto :goto_9

    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_13
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move v7, v8

    :goto_9
    const v2, 0x8000

    invoke-static {v1, v2, v2, v7}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;IIZ)V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->updateTrayVisible()V

    :cond_14
    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/a0;->a(Landroid/content/Context;)Lhk/a0;

    move-result-object v0

    invoke-virtual {v0}, Lhk/a0;->b()V

    goto :goto_a

    :pswitch_6
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->g(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;I)Z

    move-result v1

    if-eqz v1, :cond_15

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Landroid/app/KeyguardManager;

    move-result-object v1

    invoke-static {v1}, Lhi/a;->N0(Landroid/app/KeyguardManager;)Z

    move-result v1

    if-nez v1, :cond_15

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v1, v12, v12, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->h(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;IIZ)V

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v0, v9, v10}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->k(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;J)V

    goto :goto_a

    :pswitch_7
    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Landroid/telephony/TelephonyManager;->EXTRA_STATE_RINGING:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->b(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)I

    move-result v1

    if-eq v1, v6, :cond_15

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;->onTrayVisible()V

    goto :goto_a

    :pswitch_8
    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v2, v1, v8}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->f(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;Landroid/content/Context;Z)Z

    move-result v1

    if-eqz v1, :cond_15

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$TrayVisibilityReceiver;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;->d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;

    move-result-object v0

    invoke-interface {v0, v8}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayVisibilityController$OnTrayVisibilityListener;->applySecurityPanel(Z)V

    :cond_15
    :goto_a
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x5fc52bef -> :sswitch_8
        -0x4f0a83a5 -> :sswitch_7
        -0x241fab39 -> :sswitch_6
        -0xdb21ee7 -> :sswitch_5
        -0x864aa77 -> :sswitch_4
        0x9468bc0 -> :sswitch_3
        0x2383a12a -> :sswitch_2
        0x70549e10 -> :sswitch_1
        0x7216af24 -> :sswitch_0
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
