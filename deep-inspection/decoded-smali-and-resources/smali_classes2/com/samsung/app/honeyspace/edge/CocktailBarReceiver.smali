.class public Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public static a(Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)V
    .locals 6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean p0, Lxj/a;->h:Z

    if-nez p0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {}, Ltm/a;->A()Lbk/b;

    move-result-object p0

    invoke-virtual {p0, p1}, Lbk/b;->d(Ljava/lang/Object;)I

    move-result p0

    invoke-static {}, Lhi/a;->G0()I

    move-result v0

    const-string v1, "com.samsung.android.cocktailbar.intent.action.USER_SWITCHED"

    const-string v2, "Edge.CocktailBarReceiver"

    if-eq v0, p0, :cond_1

    invoke-static {v1, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "startCocktailBarServiceIfNeed : currentUser="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " userId="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2

    :cond_1
    invoke-static {p1}, Lhi/a;->o0(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_2

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p0, "startCocktailBarServiceIfNeed : user is not runnable."

    invoke-static {p1, v2, p0}, Loc/a;->C(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_2
    invoke-static {p1}, Lhi/a;->e0(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "stopService : emergency mode"

    invoke-static {p1, p0}, Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;->c(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_3
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result p0

    const/4 v0, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    sparse-switch p0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p0, "com.samsung.android.cocktailbar.intent.action.EDGE_APP_START"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    move p0, v0

    goto :goto_1

    :sswitch_1
    const-string p0, "com.samsung.intent.action.EMERGENCY_STATE_CHANGED"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    move p0, v4

    goto :goto_1

    :sswitch_2
    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    move p0, v3

    goto :goto_1

    :sswitch_3
    const-string p0, "android.app.action.ENTER_KNOX_DESKTOP_MODE"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    move p0, v5

    goto :goto_1

    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_c

    if-eq p0, v3, :cond_b

    if-eq p0, v4, :cond_9

    if-eq p0, v0, :cond_8

    const-string p0, "startService : startCocktailBarServiceIfNeed"

    invoke-static {p1, p0}, Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;->b(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_8
    const-string p0, "start service ACTION_EDGE_APP_START"

    invoke-static {p1, p0}, Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;->b(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_9
    const-string p0, "reason"

    invoke-virtual {p2, p0, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    const-string p2, "EMERGENCY_STATE_CHANGED : reason = "

    invoke-static {p2, p0, v2}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    const/4 p2, 0x5

    if-ne p0, p2, :cond_a

    invoke-static {p1}, Lhi/a;->e0(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_a

    const-string p0, "startService : emergency state changed"

    invoke-static {p1, p0}, Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;->b(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_a
    if-ne p0, v4, :cond_d

    const-string p0, "stopService : emergency state changed"

    invoke-static {p1, p0}, Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;->c(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2

    :cond_b
    const-string p0, "user_id"

    invoke-static {}, Lhi/a;->G0()I

    move-result p3

    invoke-virtual {p2, p0, p3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    invoke-static {}, Ltm/a;->A()Lbk/b;

    move-result-object p2

    invoke-virtual {p2, p1}, Lbk/b;->d(Ljava/lang/Object;)I

    move-result p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "User changed from "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " to "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string p2, "SEM_ACTION_USER_SWITCHED"

    invoke-static {p1, p2}, Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;->c(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {p0}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object p0

    :try_start_0
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p3

    const-string v0, "com.samsung.app.honeyspace.edge.CocktailBarService"

    invoke-virtual {p2, p3, v0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2, p0}, Landroid/content/Context;->semStartServiceAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_c
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "ACTION_KNOX_DESKTOP_ENTER : dual mode = "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lhk/y;->i(Landroid/content/Context;)Z

    move-result p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lhk/y;->i(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_d

    const-string p0, "stopService : dexmode enter"

    invoke-static {p1, p0}, Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;->c(Landroid/content/Context;Ljava/lang/String;)V

    :cond_d
    :goto_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x63925d5a -> :sswitch_3
        -0x604cb0be -> :sswitch_2
        -0x8cbe44f -> :sswitch_1
        0xf29967 -> :sswitch_0
    .end sparse-switch
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    const-string v0, "Edge.CocktailBarReceiver"

    :try_start_0
    invoke-static {p0}, Lzn/a;->I(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, v0, p1}, Loc/a;->C(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.samsung.app.honeyspace.edge.CocktailBarService"

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "edge_enable"

    const/4 v2, -0x1

    invoke-static {p1, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v2, :cond_0

    goto :goto_1

    :cond_0
    sget-boolean p1, Lxj/a;->s:Z

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lzn/a;->a0(Landroid/content/Context;I)V

    goto :goto_1

    :cond_1
    const-string p1, "stopService : startCocktailBarService"

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;->c(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "Security exception about pin mode service"

    invoke-static {p0, v0, v1}, Loc/a;->C(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public static c(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "Edge.CocktailBarReceiver"

    invoke-static {p0, v0, p1}, Loc/a;->C(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.samsung.app.honeyspace.edge.CocktailBarService"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onReceive: "

    const-string v2, "Edge.CocktailBarReceiver"

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "com.android.launcher.action.EASY_MODE_CHANGE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p1}, Luh/a;->W(Landroid/content/Context;)V

    :cond_1
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lai/b;

    invoke-direct {v2, p0, p1, p2, v0}, Lai/b;-><init>(Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
