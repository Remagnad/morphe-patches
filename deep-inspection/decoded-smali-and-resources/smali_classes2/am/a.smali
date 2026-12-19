.class public final Lam/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lyl/b;


# instance fields
.field public final a:J

.field public final b:Landroid/content/Context;

.field public final c:Lh0/e;

.field public final d:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(Lh0/e;Landroid/os/Bundle;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x6

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    iput-wide v0, p0, Lam/a;->a:J

    iget-object v0, p1, Lh0/e;->c:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iput-object v0, p0, Lam/a;->b:Landroid/content/Context;

    iput-object p1, p0, Lam/a;->c:Lh0/e;

    iput-object p2, p0, Lam/a;->d:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final onFinish()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final run()V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lam/a;->b:Landroid/content/Context;

    invoke-static {v1}, Lbm/a;->a(Landroid/content/Context;)I

    move-result v2

    const-string v3, "SetConfiguration is aborted"

    if-eqz v2, :cond_9

    const/4 v4, 0x1

    const-string v5, "serviceId"

    iget-object v6, v0, Lam/a;->c:Lh0/e;

    if-eq v2, v4, :cond_7

    const/4 v7, 0x2

    if-eq v2, v7, :cond_0

    const-string v0, "Exceptional case"

    invoke-static {v0}, Lxn/s;->j0(Ljava/lang/String;)V

    invoke-static {v3}, Lxn/s;->j0(Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const-string v3, "diagmon_pref"

    const/4 v10, 0x0

    invoke-virtual {v1, v3, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v11

    const-string v12, "diagmon_timestamp"

    const-wide/16 v13, 0x0

    invoke-interface {v11, v12, v13, v14}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v13

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    const-string v15, "com.samsung.diagmonagenttest"

    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1

    const-string v11, "com.samsung.context.sdk.sampleapp"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    :cond_1
    sget-object v11, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v15, "eng"

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    move v11, v4

    goto :goto_0

    :cond_2
    move v11, v10

    :goto_0
    if-nez v11, :cond_3

    iget-wide v10, v0, Lam/a;->a:J

    add-long/2addr v13, v10

    cmp-long v10, v8, v13

    if-lez v10, :cond_a

    :cond_3
    iget-object v6, v6, Lh0/e;->d:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    const-string v10, "request_deviceid"

    if-eq v2, v7, :cond_4

    goto :goto_1

    :cond_4
    :try_start_0
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v2, v5, v6}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    sget-object v6, Lbm/a;->b:Landroid/net/Uri;

    invoke-virtual {v5, v6, v10, v10, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_6

    const/4 v2, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v12, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, v0, Lam/a;->d:Landroid/os/Bundle;

    invoke-static {v0}, Lgi/k;->E(Landroid/os/Bundle;)Z

    move-result v2

    if-eqz v2, :cond_5

    :try_start_1
    const-string v2, "Request Service Registration"

    invoke-static {v2}, Lxn/s;->M(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lbm/a;->b:Landroid/net/Uri;

    const-string v3, "register_service"

    const-string v4, "registration"

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v0}, Lbm/a;->c(Landroid/os/Bundle;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_3

    :catch_1
    const-string v0, "fail to send SR obj"

    invoke-static {v0}, Lxn/s;->j0(Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_5
    sget-object v0, Lbm/a;->a:Ljava/lang/String;

    const-string v1, "Invalid SR object"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    :cond_6
    const-string v0, "Authority check got failed"

    invoke-static {v0}, Lxn/s;->j0(Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_7
    invoke-static {v6}, Lgi/k;->D(Lh0/e;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "Invalid DiagMonConfiguration"

    invoke-static {v0}, Lxn/s;->j0(Ljava/lang/String;)V

    invoke-static {v3}, Lxn/s;->j0(Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    const-string v0, "content://"

    :try_start_2
    iget-object v2, v6, Lh0/e;->d:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "com.sec.android.log."

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const-string v4, "deviceId"

    iget-object v7, v6, Lh0/e;->g:Ljava/io/Serializable;

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v3, v4, v7}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "serviceAgreeType"

    invoke-virtual {v6}, Lh0/e;->f()Z

    move-result v6

    invoke-virtual {v3, v4, v6}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {v3, v5, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v2, "service_registration"

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v2, v4, v3}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fail to send SR obj: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lxn/s;->j0(Ljava/lang/String;)V

    :goto_2
    const-string v0, "Valid DiagMonConfiguration"

    invoke-static {v0}, Lxn/s;->M(Ljava/lang/String;)V

    goto :goto_3

    :cond_9
    const-string v0, "Not installed DMA"

    invoke-static {v0}, Lxn/s;->j0(Ljava/lang/String;)V

    invoke-static {v3}, Lxn/s;->j0(Ljava/lang/String;)V

    :cond_a
    :goto_3
    return-void
.end method
