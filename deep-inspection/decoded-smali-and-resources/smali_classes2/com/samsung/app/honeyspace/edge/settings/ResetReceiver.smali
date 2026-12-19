.class public final Lcom/samsung/app/honeyspace/edge/settings/ResetReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    sget-boolean p0, Lxj/a;->h:Z

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    const-string p2, "com.samsung.intent.action.SETTINGS_SOFT_RESET"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "Edge.ResetReceiver"

    const-string p2, "onReceive : SOFT_RESET"

    invoke-static {p0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    invoke-static {p1, p0}, Lzn/a;->b0(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p2, "edge_enable"

    const/4 v0, -0x1

    invoke-static {p0, p2, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    sget-boolean p0, Lxj/a;->s:Z

    const/4 p2, 0x1

    xor-int/2addr p0, p2

    invoke-static {p1, p0}, Lzn/a;->a0(Landroid/content/Context;I)V

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "edge_handler_position_percent"

    invoke-static {p1}, Lk9/c;->J(Landroid/content/Context;)F

    move-result v1

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$System;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "edge_handle_size_percent"

    invoke-static {p1}, Lk9/c;->I(Landroid/content/Context;)F

    move-result v1

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Secure;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "edge_handle_transparency"

    const/16 v1, 0x46

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "active_edge_area"

    invoke-static {p0, v0, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    sget-boolean p0, Lxj/a;->e:Z

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    const/16 p0, 0xc

    invoke-static {p1, p0, v0}, Lhk/t;->e(Landroid/content/Context;II)V

    :cond_1
    invoke-static {p1, p2}, Lk9/c;->L0(Landroid/content/Context;Z)V

    invoke-static {}, Lxj/a;->a()Z

    move-result p0

    xor-int/2addr p0, p2

    invoke-static {p1, p0}, Lk9/c;->H0(Landroid/content/Context;Z)V

    sget-boolean p0, Lxj/a;->o:Z

    invoke-static {p1, p0}, Lk9/c;->M0(Landroid/content/Context;I)V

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
