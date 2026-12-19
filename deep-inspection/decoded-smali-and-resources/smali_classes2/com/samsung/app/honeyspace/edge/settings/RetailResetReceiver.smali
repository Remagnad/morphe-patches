.class public final Lcom/samsung/app/honeyspace/edge/settings/RetailResetReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# static fields
.field public static final synthetic a:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    sget-boolean p0, Lxj/a;->h:Z

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    const-string p2, "com.samsung.sea.rm.DEMO_RESET_STARTED"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p1}, Lzn/a;->M(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "Edge.RetailResetReceiver"

    const-string p2, "onReceive : RETAIL_MODE_RESET"

    invoke-static {p0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p2, "stopService : RetailResetReceiver"

    invoke-static {p1, p0, p2}, Loc/a;->C(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Landroid/content/Intent;

    const-class p2, Lcom/samsung/app/honeyspace/edge/CocktailBarService;

    invoke-direct {p0, p1, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    invoke-static {p1}, Lwk/a;->d(Landroid/content/Context;)Lwk/g;

    move-result-object p2

    invoke-virtual {p2}, Lwk/g;->i()V

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string v0, "edge_handler_position_percent"

    invoke-static {p1}, Lk9/c;->J(Landroid/content/Context;)F

    move-result v1

    invoke-static {p2, v0, v1}, Landroid/provider/Settings$System;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string v0, "edge_handle_size_percent"

    invoke-static {p1}, Lk9/c;->I(Landroid/content/Context;)F

    move-result v1

    invoke-static {p2, v0, v1}, Landroid/provider/Settings$Secure;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string v0, "edge_handle_transparency"

    const/16 v1, 0x46

    invoke-static {p2, v0, v1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string v0, "active_edge_area"

    const/4 v1, 0x1

    invoke-static {p2, v0, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    sget-boolean p2, Lxj/a;->e:Z

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    const/16 p2, 0xc

    invoke-static {p1, p2, v0}, Lhk/t;->e(Landroid/content/Context;II)V

    :cond_1
    invoke-static {p1, v1}, Lk9/c;->L0(Landroid/content/Context;Z)V

    invoke-static {}, Lxj/a;->a()Z

    move-result p2

    xor-int/2addr p2, v1

    invoke-static {p1, p2}, Lk9/c;->H0(Landroid/content/Context;Z)V

    sget-boolean p2, Lxj/a;->o:Z

    invoke-static {p1, p2}, Lk9/c;->M0(Landroid/content/Context;I)V

    invoke-static {p1, v1}, Lzn/a;->a0(Landroid/content/Context;I)V

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lie/c0;

    const/16 v2, 0xb

    invoke-direct {v1, v2, p1, p0}, Lie/c0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const-string p0, "security_panel_shared_prefs"

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_2
    return-void
.end method
