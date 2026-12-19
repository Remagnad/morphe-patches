.class public final Lg9/w1;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public k:Ljava/lang/String;

.field public final l:Ljava/util/concurrent/CountDownLatch;

.field public final m:J

.field public final n:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    const-string v0, "BRANCH"

    invoke-direct {p0, v0, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lg9/w1;->k:Ljava/lang/String;

    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object p1, p0, Lg9/w1;->l:Ljava/util/concurrent/CountDownLatch;

    const-wide/16 v0, 0xa

    iput-wide v0, p0, Lg9/w1;->m:J

    const/4 p1, 0x3

    iput p1, p0, Lg9/w1;->n:I

    return-void
.end method


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lg9/w1;->k:Ljava/lang/String;

    return-object p0
.end method

.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    sget-object v0, Lw8/h0;->e:Lw8/h0;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v0, :cond_1

    iget-object v0, v2, Lg9/v;->a:Landroid/content/Context;

    new-instance v5, Lfm/b;

    invoke-direct {v5}, Lfm/b;-><init>()V

    new-instance v6, Lw8/h0;

    new-instance v7, Lfm/h;

    invoke-direct {v7}, Lfm/h;-><init>()V

    invoke-direct {v6, v0, v5, v7}, Lw8/h0;-><init>(Landroid/content/Context;Lfm/b;Lfm/h;)V

    sput-object v6, Lw8/h0;->e:Lw8/h0;

    iget-object v0, v6, Lw8/h0;->c:Ljava/lang/Object;

    check-cast v0, Lfm/h;

    iget-object v6, v6, Lw8/h0;->d:Ljava/lang/Object;

    check-cast v6, Landroid/content/Context;

    invoke-virtual {v0, v6}, Lfm/h;->a(Landroid/content/Context;)V

    sget-object v0, Lw8/h0;->e:Lw8/h0;

    iget-object v6, v0, Lw8/h0;->b:Ljava/lang/Object;

    check-cast v6, Lfm/b;

    iget-object v0, v0, Lw8/h0;->d:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v6, v0}, Lfm/b;->a(Landroid/content/Context;)V

    iget-object v0, v5, Lfm/b;->d:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v5, "key_live"

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v4

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-nez v0, :cond_1

    const-string v0, "BranchSearch"

    const-string v5, "Invalid Branch Key."

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    sput-object v0, Lw8/h0;->e:Lw8/h0;

    :cond_1
    iget-object v0, v1, Lg9/w1;->k:Ljava/lang/String;

    new-instance v5, Lfm/n;

    invoke-direct {v5, v0}, Lfm/n;-><init>(Ljava/lang/String;)V

    new-instance v6, Lkotlin/jvm/internal/z;

    invoke-direct {v6}, Lkotlin/jvm/internal/z;-><init>()V

    sget-object v0, Lw8/h0;->e:Lw8/h0;

    if-eqz v0, :cond_10

    new-instance v0, Lg9/v1;

    invoke-direct {v0, v1, v6, v2}, Lg9/v1;-><init>(Lg9/w1;Lkotlin/jvm/internal/z;Lg9/v;)V

    sget-object v7, Lfm/m;->a:Lw8/h0;

    sget-object v7, Lw8/h0;->e:Lw8/h0;

    if-nez v7, :cond_2

    move v0, v3

    goto/16 :goto_4

    :cond_2
    iget-object v8, v7, Lw8/h0;->b:Ljava/lang/Object;

    check-cast v8, Lfm/b;

    iget-object v9, v7, Lw8/h0;->c:Ljava/lang/Object;

    check-cast v9, Lfm/h;

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v11, "utc_timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v11, v5, Lfm/n;->a:Ljava/util/HashMap;

    :try_start_1
    invoke-virtual {v11}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Set;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_4

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v11}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_3

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v11, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v12, v14, v15}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    :cond_3
    const-string v11, "extra_data"

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_4
    :try_start_2
    const-string v11, "user_query"

    iget-object v12, v5, Lfm/n;->b:Ljava/lang/String;

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "query_source"

    iget-object v12, v5, Lfm/n;->c:Lfm/k;

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    iget-object v11, v9, Lfm/h;->g:Ljava/lang/Object;

    monitor-enter v11

    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iget-wide v14, v9, Lfm/h;->f:J

    const-wide/32 v16, 0x36ee80

    add-long v14, v14, v16

    cmp-long v12, v12, v14

    if-lez v12, :cond_5

    sget-object v12, Lw8/h0;->e:Lw8/h0;

    if-eqz v12, :cond_5

    iget-object v12, v12, Lw8/h0;->d:Ljava/lang/Object;

    check-cast v12, Landroid/content/Context;

    invoke-virtual {v9, v12}, Lfm/h;->a(Landroid/content/Context;)V

    :cond_5
    monitor-exit v11
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const-string v11, "brand"

    sget-object v12, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    :try_start_4
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    const-string v11, "carrier"

    iget-object v12, v9, Lfm/h;->a:Ljava/lang/String;

    :try_start_5
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_3

    :catch_3
    const-string v11, "locale"

    iget-object v12, v9, Lfm/h;->c:Ljava/lang/String;

    :try_start_6
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_4

    :catch_4
    const-string v11, "model"

    sget-object v12, Landroid/os/Build;->MODEL:Ljava/lang/String;

    :try_start_7
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_5

    :catch_5
    const-string v11, "os_version"

    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    :try_start_8
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_8
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_8} :catch_6

    :catch_6
    const-string v11, "os"

    const-string v12, "ANDROID"

    :try_start_9
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_9
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_7

    :catch_7
    const-string v11, "sdk"

    const-string v12, "discovery_android"

    :try_start_a
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_a
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_a} :catch_8

    :catch_8
    const-string v11, "sdk_version"

    const-string v12, "1.5.12"

    :try_start_b
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_b
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_b} :catch_9

    :catch_9
    iget-object v11, v9, Lfm/h;->b:Landroid/util/DisplayMetrics;

    if-eqz v11, :cond_6

    const-string v12, "screen_dpi"

    iget v11, v11, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    :try_start_c
    invoke-virtual {v10, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_c
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_c} :catch_a

    :catch_a
    const-string v11, "screen_width"

    iget-object v12, v9, Lfm/h;->b:Landroid/util/DisplayMetrics;

    iget v12, v12, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    :try_start_d
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_d
    .catch Lorg/json/JSONException; {:try_start_d .. :try_end_d} :catch_b

    :catch_b
    const-string v11, "screen_height"

    iget-object v12, v9, Lfm/h;->b:Landroid/util/DisplayMetrics;

    iget v12, v12, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    :try_start_e
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_e
    .catch Lorg/json/JSONException; {:try_start_e .. :try_end_e} :catch_c

    :catch_c
    :cond_6
    const-string v11, "user_latitude"

    const-wide/16 v12, 0x0

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    :try_start_f
    invoke-virtual {v10, v11, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_f
    .catch Lorg/json/JSONException; {:try_start_f .. :try_end_f} :catch_d

    :catch_d
    const-string v11, "user_longitude"

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    :try_start_10
    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_10 .. :try_end_10} :catch_e

    :catch_e
    iget-object v11, v9, Lfm/h;->d:Ljava/lang/String;

    iget-object v9, v9, Lfm/h;->e:Ljava/lang/String;

    if-eqz v11, :cond_7

    const-string v12, "app_package"

    :try_start_11
    invoke-virtual {v10, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_11
    .catch Lorg/json/JSONException; {:try_start_11 .. :try_end_11} :catch_f

    :catch_f
    :cond_7
    if-eqz v9, :cond_8

    const-string v11, "app_version"

    :try_start_12
    invoke-virtual {v10, v11, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_12
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_12} :catch_10

    :catch_10
    :cond_8
    iget-object v9, v8, Lfm/b;->b:Ljava/lang/Object;

    monitor-enter v9

    :try_start_13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    iget-wide v13, v8, Lfm/b;->a:J

    add-long v13, v13, v16

    cmp-long v11, v11, v13

    if-lez v11, :cond_9

    sget-object v11, Lw8/h0;->e:Lw8/h0;

    if-eqz v11, :cond_9

    iget-object v11, v11, Lw8/h0;->d:Ljava/lang/Object;

    check-cast v11, Landroid/content/Context;

    invoke-virtual {v8, v11}, Lfm/b;->a(Landroid/content/Context;)V

    :cond_9
    monitor-exit v9
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_1

    :try_start_14
    const-string v9, "branch_key"

    iget-object v11, v8, Lfm/b;->d:Ljava/lang/String;

    invoke-virtual {v10, v9, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v9, "country"

    iget-object v11, v8, Lfm/b;->g:Ljava/lang/String;

    invoke-virtual {v10, v9, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v9, "gaid"

    iget-object v11, v8, Lfm/b;->e:Ljava/lang/String;

    invoke-virtual {v10, v9, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v9, "is_lat"

    iget-boolean v11, v8, Lfm/b;->f:Z

    if-eqz v11, :cond_a

    move v11, v4

    goto :goto_2

    :cond_a
    move v11, v3

    :goto_2
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v9, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v9, v8, Lfm/b;->h:Ljava/util/HashMap;

    invoke-virtual {v9}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_e

    const-string v9, "extra_data"

    invoke-virtual {v10, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_b

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    :cond_b
    iget-object v11, v8, Lfm/b;->h:Ljava/util/HashMap;

    invoke-virtual {v11}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_c
    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    iget-object v13, v8, Lfm/b;->h:Ljava/util/HashMap;

    invoke-virtual {v13, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_c

    invoke-virtual {v9, v12, v13}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3

    :cond_d
    const-string v11, "extra_data"

    invoke-virtual {v10, v11, v9}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_14
    .catch Lorg/json/JSONException; {:try_start_14 .. :try_end_14} :catch_11

    :catch_11
    :cond_e
    iget-object v7, v7, Lw8/h0;->a:Ljava/lang/Object;

    check-cast v7, [Lw8/h0;

    invoke-static {v4}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v9

    aget-object v7, v7, v9

    iget-object v9, v8, Lfm/b;->c:Ljava/lang/String;

    new-instance v11, Lfe/g;

    const/16 v12, 0x10

    invoke-direct {v11, v0, v8, v5, v12}, Lfe/g;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v5, v7, Lw8/h0;->b:Ljava/lang/Object;

    monitor-enter v5

    :try_start_15
    iget-object v0, v7, Lw8/h0;->c:Ljava/lang/Object;

    check-cast v0, Lfm/s;

    sget-wide v12, Lfm/s;->m:J
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    const-wide/16 v14, 0x0

    cmp-long v8, v12, v14

    if-ltz v8, :cond_f

    :try_start_16
    const-string v8, "lr_rtt"

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v10, v8, v12}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_16
    .catch Lorg/json/JSONException; {:try_start_16 .. :try_end_16} :catch_12
    .catchall {:try_start_16 .. :try_end_16} :catchall_0

    :catch_12
    const-wide/16 v12, -0x1

    :try_start_17
    sput-wide v12, Lfm/s;->m:J

    :cond_f
    new-instance v8, Lfm/s;

    invoke-direct {v8, v9, v10, v11, v4}, Lfm/s;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Lfm/r;Z)V

    iput-object v8, v7, Lw8/h0;->c:Ljava/lang/Object;

    iget-object v9, v7, Lw8/h0;->a:Ljava/lang/Object;

    check-cast v9, Lfm/i;

    new-array v10, v3, [Ljava/lang/Void;

    invoke-virtual {v8, v9, v10}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    invoke-virtual {v7, v0}, Lw8/h0;->g(Lfm/s;)V

    monitor-exit v5
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_0

    move v0, v4

    :goto_4
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    goto :goto_5

    :catchall_0
    move-exception v0

    :try_start_18
    monitor-exit v5
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    :try_start_19
    monitor-exit v9
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_1

    throw v0

    :catchall_2
    move-exception v0

    :try_start_1a
    monitor-exit v11
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_2

    throw v0

    :cond_10
    :goto_5
    :try_start_1b
    const-string v0, "SearchEngineBranch"

    const-string v5, "branch lock await"

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, v1, Lg9/w1;->l:Ljava/util/concurrent/CountDownLatch;

    iget-wide v7, v1, Lg9/w1;->m:J

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v7, v8, v5}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_1b
    .catch Ljava/lang/InterruptedException; {:try_start_1b .. :try_end_1b} :catch_13

    goto :goto_6

    :catch_13
    move-exception v0

    const-string v5, "SearchEngineBranch"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v7, "InterruptedException: "

    invoke-static {v7, v0, v5}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_6
    iget-object v0, v6, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v0, Lfm/o;

    if-eqz v0, :cond_1b

    iget-object v2, v2, Lg9/v;->a:Landroid/content/Context;

    iget-object v0, v0, Lfm/o;->a:Ljava/util/List;

    const-string v5, "branchSearchResult.results"

    invoke-static {v0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v5

    const-string v6, "SearchEngineBranch"

    if-eqz v5, :cond_11

    const-string v0, "It has no result"

    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    const-string v2, "emptyList()"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_f

    :cond_11
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const-string v8, "it.packageName"

    if-eqz v7, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Lfm/a;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v10

    const-string v11, "context.packageManager"

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v12, v9, Lfm/a;->e:Ljava/lang/String;

    invoke-static {v12, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_1c
    invoke-virtual {v10, v12, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_1c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1c .. :try_end_1c} :catch_14

    move v10, v4

    goto :goto_8

    :catch_14
    move v10, v3

    :goto_8
    if-eqz v10, :cond_15

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v10

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v9, v9, Lfm/a;->e:Ljava/lang/String;

    invoke-static {v9, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_1d
    invoke-virtual {v10, v9}, Landroid/content/pm/PackageManager;->getApplicationEnabledSetting(Ljava/lang/String;)I

    move-result v8
    :try_end_1d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_1d} :catch_15

    const/4 v9, 0x3

    if-ne v8, v9, :cond_13

    move v8, v4

    goto :goto_9

    :catch_15
    :cond_13
    move v8, v3

    :goto_9
    if-eqz v8, :cond_14

    goto :goto_a

    :cond_14
    move v8, v3

    goto :goto_b

    :cond_15
    :goto_a
    move v8, v4

    :goto_b
    if-nez v8, :cond_12

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_17
    :goto_c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_18

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lfm/a;

    iget-object v7, v7, Lfm/a;->l:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_17

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_18
    iget v3, v1, Lg9/w1;->n:I

    invoke-static {v0, v3}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    new-instance v3, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v0, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lfm/a;

    new-instance v7, Lc9/w0;

    iget-object v9, v1, Lg9/w1;->k:Ljava/lang/String;

    const-string v10, "BRANCH"

    invoke-direct {v7, v10, v9}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v9, v5, Lfm/a;->e:Ljava/lang/String;

    invoke-static {v9, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v9, v7, Lc9/w0;->c:Ljava/lang/String;

    iget-object v9, v5, Lfm/a;->e:Ljava/lang/String;

    invoke-static {v9, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v9, v7, Lc9/w0;->f:Ljava/lang/String;

    iget-object v10, v1, Lg9/w1;->k:Ljava/lang/String;

    invoke-virtual {v7, v10}, Lc9/w0;->o(Ljava/lang/String;)V

    iget-object v10, v5, Lfm/a;->l:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v11

    iput v11, v7, Lc9/w0;->d:I

    new-instance v11, Li1/a;

    const/4 v12, 0x6

    invoke-direct {v11, v5, v2, v12}, Li1/a;-><init>(Ljava/lang/Object;Landroid/content/Context;I)V

    iput-object v11, v7, Lc9/w0;->m:Lum/a;

    iget-object v5, v7, Lc9/w0;->e:Ljava/util/ArrayList;

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_e
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_19

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lfm/j;

    new-instance v13, Lc9/e;

    invoke-direct {v13}, Lc9/e;-><init>()V

    iget-object v14, v12, Lfm/j;->j:Ljava/lang/String;

    invoke-static {v14}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v14

    iput-object v14, v13, Lc9/i0;->g:Landroid/net/Uri;

    iget-object v14, v12, Lfm/j;->h:Ljava/lang/String;

    const-string v15, "linkResult.name"

    invoke-static {v14, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v14, v13, Lc9/i0;->a:Ljava/lang/String;

    iget-object v14, v12, Lfm/j;->i:Ljava/lang/String;

    const-string v15, "linkResult.description"

    invoke-static {v14, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v14, v13, Lc9/i0;->b:Ljava/lang/String;

    new-instance v14, Li1/a;

    const/4 v15, 0x7

    invoke-direct {v14, v12, v2, v15}, Li1/a;-><init>(Ljava/lang/Object;Landroid/content/Context;I)V

    iput-object v14, v13, Lc9/e;->m:Lum/a;

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :cond_19
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const-string v5, "add result : "

    invoke-virtual {v5, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_d

    :cond_1a
    move-object v0, v3

    :goto_f
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v4

    if-eqz v2, :cond_1b

    return-object v0

    :cond_1b
    new-instance v0, Lc9/v0;

    const-string v2, "BRANCH"

    iget-object v1, v1, Lg9/w1;->k:Ljava/lang/String;

    invoke-direct {v0, v2, v1}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final h(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lg9/w1;->k:Ljava/lang/String;

    return-void
.end method
