.class public final Lfm/s;
.super Landroid/os/AsyncTask;
.source "SourceFile"


# static fields
.field public static final k:Lnn/r;

.field public static final l:Lnn/t;

.field public static m:J

.field public static n:J


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lfm/r;

.field public c:Lw8/h;

.field public final d:Lorg/json/JSONObject;

.field public e:Lorg/json/JSONObject;

.field public final f:Ljava/lang/Object;

.field public final g:Z

.field public h:Z

.field public final i:Ljava/lang/String;

.field public j:Lnn/x;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    const-string v0, "application/json; charset=utf-8"

    :try_start_0
    invoke-static {v0}, Lnn/r;->a(Ljava/lang/String;)Lnn/r;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    sput-object v0, Lfm/s;->k:Lnn/r;

    new-instance v0, Lnn/s;

    invoke-direct {v0}, Lnn/s;-><init>()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v2, Lon/c;->a:[B

    if-eqz v1, :cond_2

    const-wide/16 v2, 0x1770

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v1

    const-wide/32 v3, 0x7fffffff

    cmp-long v3, v1, v3

    if-gtz v3, :cond_1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-eqz v3, :cond_0

    long-to-int v1, v1

    iput v1, v0, Lnn/s;->s:I

    const/4 v1, 0x1

    iput-boolean v1, v0, Lnn/s;->r:Z

    new-instance v1, Lnn/t;

    invoke-direct {v1, v0}, Lnn/t;-><init>(Lnn/s;)V

    sput-object v1, Lfm/s;->l:Lnn/t;

    const-wide/16 v0, -0x1

    sput-wide v0, Lfm/s;->m:J

    sput-wide v0, Lfm/s;->n:J

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "timeout too small."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "timeout too large."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "unit == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;Lfm/r;Z)V
    .locals 4

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lfm/s;->f:Ljava/lang/Object;

    iput-object p1, p0, Lfm/s;->a:Ljava/lang/String;

    iput-object p2, p0, Lfm/s;->d:Lorg/json/JSONObject;

    iput-object p3, p0, Lfm/s;->b:Lfm/r;

    iput-boolean p4, p0, Lfm/s;->g:Z

    new-instance p1, Ljava/util/Locale;

    const-string p2, "en"

    const-string p3, "US"

    invoke-direct {p1, p2, p3}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide p3

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    const-wide/high16 v2, 0x4030000000000000L    # 16.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    mul-double/2addr v0, p3

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    const/4 p4, 0x0

    aput-object p3, p2, p4

    const-string p3, "%.0f"

    invoke-static {p1, p3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lfm/s;->i:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    check-cast p1, [Ljava/lang/Void;

    iget-object p1, p0, Lfm/s;->i:Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "X-Branch-Encryption"

    const-string v2, "2be9fb0d-c5c3-44d4-9abe-2931ba4bb3ae"

    const-string v3, "data"

    const-string v4, "iv"

    iget-object v11, p0, Lfm/s;->a:Ljava/lang/String;

    iget-object v5, p0, Lfm/s;->d:Lorg/json/JSONObject;

    if-nez v5, :cond_0

    new-instance p1, Lw8/h;

    invoke-direct {p1}, Lw8/h;-><init>()V

    const-string v5, "GET"

    invoke-virtual {p1, v5, v0}, Lw8/h;->g(Ljava/lang/String;Landroidx/activity/result/j;)V

    iput-object p1, p0, Lfm/s;->c:Lw8/h;

    goto/16 :goto_1

    :cond_0
    const-string v6, "https://vulcan.branch.io/v1/search/"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v7, "POST"

    sget-object v8, Lfm/s;->k:Lnn/r;

    if-nez v6, :cond_2

    const-string v6, "https://vulcan.branch.io/v2/queryhint"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    const-string v6, "https://vulcan.branch.io/v2/autosuggest"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Lw8/h;

    invoke-direct {p1}, Lw8/h;-><init>()V

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroidx/activity/result/j;->a(Lnn/r;Ljava/lang/String;)Landroidx/activity/result/j;

    move-result-object v5

    invoke-virtual {p1, v7, v5}, Lw8/h;->g(Ljava/lang/String;Landroidx/activity/result/j;)V

    iput-object p1, p0, Lfm/s;->c:Lw8/h;

    goto :goto_1

    :cond_2
    :goto_0
    :try_start_0
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, p1}, Lzn/a;->p(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v9, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v6, v4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lfm/s;->e:Lorg/json/JSONObject;

    new-instance p1, Lw8/h;

    invoke-direct {p1}, Lw8/h;-><init>()V

    iget-object v6, p0, Lfm/s;->e:Lorg/json/JSONObject;

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroidx/activity/result/j;->a(Lnn/r;Ljava/lang/String;)Landroidx/activity/result/j;

    move-result-object v6

    invoke-virtual {p1, v7, v6}, Lw8/h;->g(Ljava/lang/String;Landroidx/activity/result/j;)V

    iput-object p1, p0, Lfm/s;->c:Lw8/h;

    iget-object p1, p1, Lw8/h;->j:Ljava/lang/Object;

    check-cast p1, Lc4/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lnn/o;->a(Ljava/lang/String;)V

    invoke-static {v2, v1}, Lnn/o;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v1, v2}, Lc4/c;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    new-instance p1, Lw8/h;

    invoke-direct {p1}, Lw8/h;-><init>()V

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroidx/activity/result/j;->a(Lnn/r;Ljava/lang/String;)Landroidx/activity/result/j;

    move-result-object v5

    invoke-virtual {p1, v7, v5}, Lw8/h;->g(Ljava/lang/String;Landroidx/activity/result/j;)V

    iput-object p1, p0, Lfm/s;->c:Lw8/h;

    :goto_1
    iget-object p1, p0, Lfm/s;->c:Lw8/h;

    iget-object p1, p1, Lw8/h;->j:Ljava/lang/Object;

    check-cast p1, Lc4/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v5, "Accept"

    invoke-static {v5}, Lnn/o;->a(Ljava/lang/String;)V

    const-string v6, "application/json"

    invoke-static {v6, v5}, Lnn/o;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v5, v6}, Lc4/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lfm/s;->c:Lw8/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v11, :cond_13

    const/4 v6, 0x1

    const/4 v7, 0x0

    const-string v8, "ws:"

    const/4 v9, 0x0

    const/4 v10, 0x3

    move-object v5, v11

    invoke-virtual/range {v5 .. v10}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v5

    const/4 v12, 0x4

    const/4 v13, 0x3

    if-eqz v5, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "http:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_2

    :cond_3
    const/4 v6, 0x1

    const/4 v7, 0x0

    const-string v8, "wss:"

    const/4 v9, 0x0

    const/4 v10, 0x4

    move-object v5, v11

    invoke-virtual/range {v5 .. v10}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v5

    if-eqz v5, :cond_4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "https:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :cond_4
    :goto_2
    new-instance v5, Landroidx/appcompat/widget/v4;

    invoke-direct {v5}, Landroidx/appcompat/widget/v4;-><init>()V

    invoke-virtual {v5, v0, v11}, Landroidx/appcompat/widget/v4;->e(Lnn/p;Ljava/lang/String;)V

    invoke-virtual {v5}, Landroidx/appcompat/widget/v4;->a()Lnn/p;

    move-result-object v5

    invoke-virtual {p1, v5}, Lw8/h;->i(Lnn/p;)V

    const-string p1, "error"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-object v7, p0, Lfm/s;->c:Lw8/h;

    invoke-virtual {v7}, Lw8/h;->a()Lnn/y;

    move-result-object v7

    sget-object v8, Lfm/s;->l:Lnn/t;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v9, 0x0

    invoke-static {v8, v7, v9}, Lnn/x;->e(Lnn/t;Lnn/y;Z)Lnn/x;

    move-result-object v7

    iput-object v7, p0, Lfm/s;->j:Lnn/x;

    const/4 v8, 0x1

    :try_start_1
    invoke-virtual {v7}, Lnn/x;->c()Lnn/a0;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iget-boolean v7, p0, Lfm/s;->g:Z

    if-eqz v7, :cond_5

    sub-long/2addr v10, v5

    sput-wide v10, Lfm/s;->m:J

    goto :goto_3

    :cond_5
    sub-long/2addr v10, v5

    sput-wide v10, Lfm/s;->n:J

    :goto_3
    iget v5, v0, Lnn/a0;->i:I

    const/16 v6, 0x1f4

    const/4 v7, 0x7

    if-lt v5, v6, :cond_6

    new-instance p0, Lfm/l;

    invoke-direct {p0, v7}, Lfm/l;-><init>(I)V

    goto/16 :goto_8

    :cond_6
    iget-object v6, v0, Lnn/a0;->m:Lnn/c0;

    if-nez v6, :cond_7

    new-instance p0, Lfm/l;

    invoke-direct {p0, v8}, Lfm/l;-><init>(I)V

    goto/16 :goto_8

    :cond_7
    invoke-virtual {v6}, Lnn/c0;->U()Ljava/lang/String;

    move-result-object v6
    :try_end_1
    .catch Ltn/d0; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/net/SocketException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/io/InterruptedIOException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ltn/d0; {:try_start_2 .. :try_end_2} :catch_6
    .catch Ljava/net/SocketException; {:try_start_2 .. :try_end_2} :catch_6
    .catch Ljava/io/InterruptedIOException; {:try_start_2 .. :try_end_2} :catch_6
    .catch Ljava/net/UnknownHostException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    iget-object p0, p0, Lfm/s;->e:Lorg/json/JSONObject;

    if-eqz p0, :cond_8

    move v9, v8

    :cond_8
    if-eqz v9, :cond_9

    invoke-virtual {v0, v1}, Lnn/a0;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0
    :try_end_3
    .catch Ltn/d0; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/net/SocketException; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/io/InterruptedIOException; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/net/UnknownHostException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p0, :cond_9

    :try_start_4
    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p0}, Lzn/a;->l(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object p0, v1

    goto :goto_4

    :catch_1
    :try_start_5
    new-instance p0, Lfm/l;

    invoke-direct {p0, v7}, Lfm/l;-><init>(I)V
    :try_end_5
    .catch Ltn/d0; {:try_start_5 .. :try_end_5} :catch_6
    .catch Ljava/net/SocketException; {:try_start_5 .. :try_end_5} :catch_6
    .catch Ljava/io/InterruptedIOException; {:try_start_5 .. :try_end_5} :catch_6
    .catch Ljava/net/UnknownHostException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto/16 :goto_8

    :cond_9
    move-object p0, v10

    :goto_4
    const/16 v1, 0xc8

    if-ne v5, v1, :cond_a

    goto/16 :goto_8

    :cond_a
    :try_start_6
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_7
    .catch Ltn/d0; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/net/SocketException; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/io/InterruptedIOException; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/net/UnknownHostException; {:try_start_6 .. :try_end_6} :catch_5
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    const-string v2, "message"

    if-eqz v1, :cond_b

    :try_start_7
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    new-instance v1, Lfm/l;

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {v1, p1}, Lfm/l;-><init>(Lorg/json/JSONObject;)V

    goto :goto_6

    :cond_b
    const-string p1, "code"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c

    new-instance v1, Lfm/l;

    invoke-direct {v1, p0}, Lfm/l;-><init>(Lorg/json/JSONObject;)V

    goto :goto_6

    :cond_c
    const/16 p1, 0x190

    if-lt v5, p1, :cond_11

    new-instance v1, Lfm/l;

    if-ne v5, p1, :cond_d

    const/4 v12, 0x2

    goto :goto_5

    :cond_d
    const/16 p1, 0x191

    if-ne v5, p1, :cond_e

    move v12, v13

    goto :goto_5

    :cond_e
    const/16 p1, 0x194

    if-ne v5, p1, :cond_f

    goto :goto_5

    :cond_f
    move v12, v8

    :goto_5
    invoke-direct {v1, v12}, Lfm/l;-><init>(I)V
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_7
    .catch Ltn/d0; {:try_start_7 .. :try_end_7} :catch_6
    .catch Ljava/net/SocketException; {:try_start_7 .. :try_end_7} :catch_6
    .catch Ljava/io/InterruptedIOException; {:try_start_7 .. :try_end_7} :catch_6
    .catch Ljava/net/UnknownHostException; {:try_start_7 .. :try_end_7} :catch_5
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :goto_6
    :try_start_8
    invoke-virtual {v0}, Lnn/a0;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_8

    goto :goto_9

    :catch_2
    :try_start_9
    new-instance p0, Lfm/l;

    invoke-direct {p0, v7}, Lfm/l;-><init>(I)V
    :try_end_9
    .catch Ltn/d0; {:try_start_9 .. :try_end_9} :catch_6
    .catch Ljava/net/SocketException; {:try_start_9 .. :try_end_9} :catch_6
    .catch Ljava/io/InterruptedIOException; {:try_start_9 .. :try_end_9} :catch_6
    .catch Ljava/net/UnknownHostException; {:try_start_9 .. :try_end_9} :catch_5
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    goto :goto_8

    :catchall_0
    move-exception p0

    goto :goto_a

    :catch_3
    :try_start_a
    new-instance p0, Lfm/l;

    invoke-direct {p0, v8}, Lfm/l;-><init>(I)V

    if-eqz v0, :cond_10

    goto :goto_8

    :catch_4
    :cond_10
    :goto_7
    move-object v1, p0

    goto :goto_9

    :catch_5
    new-instance p0, Lfm/l;

    const/4 p1, 0x6

    invoke-direct {p0, p1}, Lfm/l;-><init>(I)V

    if-eqz v0, :cond_10

    goto :goto_8

    :catch_6
    new-instance p0, Lfm/l;

    const/16 p1, 0x8

    invoke-direct {p0, p1}, Lfm/l;-><init>(I)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    if-eqz v0, :cond_10

    :catch_7
    :cond_11
    :goto_8
    :try_start_b
    invoke-virtual {v0}, Lnn/a0;->close()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_4

    goto :goto_7

    :catch_8
    :goto_9
    return-object v1

    :goto_a
    if-eqz v0, :cond_12

    :try_start_c
    invoke-virtual {v0}, Lnn/a0;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_9

    :catch_9
    :cond_12
    throw p0

    :cond_13
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "url == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final onCancelled()V
    .locals 4

    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    iget-object v0, p0, Lfm/s;->f:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lfm/s;->h:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lfm/s;->b:Lfm/r;

    if-eqz v1, :cond_0

    new-instance v2, Lfm/l;

    const/16 v3, 0x9

    invoke-direct {v2, v3}, Lfm/l;-><init>(I)V

    invoke-interface {v1, v2}, Lfm/r;->b(Lorg/json/JSONObject;)V

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lfm/s;->h:Z

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public final onPostExecute(Ljava/lang/Object;)V
    .locals 2

    check-cast p1, Lorg/json/JSONObject;

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    iget-object v0, p0, Lfm/s;->f:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lfm/s;->h:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lfm/s;->b:Lfm/r;

    if-eqz v1, :cond_0

    invoke-interface {v1, p1}, Lfm/r;->b(Lorg/json/JSONObject;)V

    :cond_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lfm/s;->h:Z

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
