.class public final Ltn/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field public static final k:Ljava/util/logging/Logger;


# instance fields
.field public final e:Lxn/h;

.field public final h:Ltn/v;

.field public final i:Z

.field public final j:Ltn/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-class v0, Ltn/g;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Ltn/w;->k:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Lxn/h;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltn/w;->e:Lxn/h;

    iput-boolean p2, p0, Ltn/w;->i:Z

    new-instance p2, Ltn/v;

    invoke-direct {p2, p1}, Ltn/v;-><init>(Lxn/h;)V

    iput-object p2, p0, Ltn/w;->h:Ltn/v;

    new-instance p1, Ltn/d;

    invoke-direct {p1, p2}, Ltn/d;-><init>(Ltn/v;)V

    iput-object p1, p0, Ltn/w;->j:Ltn/d;

    return-void
.end method

.method public static N(IBS)I
    .locals 1

    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_0

    add-int/lit8 p0, p0, -0x1

    :cond_0
    if-gt p2, p0, :cond_1

    sub-int/2addr p0, p2

    int-to-short p0, p0

    return p0

    :cond_1
    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-static {p2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p2

    aput-object p2, p1, v0

    const/4 p2, 0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, p1, p2

    const-string p0, "PROTOCOL_ERROR padding %s > remaining length %s"

    invoke-static {p0, p1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public final U(ZLtn/r;)Z
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, v0, Ltn/w;->e:Lxn/h;

    const-wide/16 v4, 0x9

    invoke-interface {v3, v4, v5}, Lxn/h;->T(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    iget-object v3, v0, Ltn/w;->e:Lxn/h;

    invoke-interface {v3}, Lxn/h;->G()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    invoke-interface {v3}, Lxn/h;->G()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    invoke-interface {v3}, Lxn/h;->G()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ltz v3, :cond_3c

    const/16 v6, 0x4000

    if-gt v3, v6, :cond_3c

    iget-object v7, v0, Ltn/w;->e:Lxn/h;

    invoke-interface {v7}, Lxn/h;->G()B

    move-result v7

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/4 v8, 0x4

    if-eqz p1, :cond_1

    if-ne v7, v8, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "Expected a SETTINGS frame but was %s"

    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {v7}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :cond_1
    :goto_0
    iget-object v9, v0, Ltn/w;->e:Lxn/h;

    invoke-interface {v9}, Lxn/h;->G()B

    move-result v9

    and-int/lit16 v9, v9, 0xff

    int-to-byte v9, v9

    iget-object v10, v0, Ltn/w;->e:Lxn/h;

    invoke-interface {v10}, Lxn/h;->n()I

    move-result v10

    const v11, 0x7fffffff

    and-int/2addr v10, v11

    sget-object v11, Ltn/w;->k:Ljava/util/logging/Logger;

    sget-object v12, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v11, v12}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-static {v4, v10, v3, v7, v9}, Ltn/g;->a(ZIIBB)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_2
    const/4 v11, 0x2

    const/4 v12, 0x5

    packed-switch v7, :pswitch_data_0

    iget-object v0, v0, Ltn/w;->e:Lxn/h;

    int-to-long v1, v3

    invoke-interface {v0, v1, v2}, Lxn/h;->J(J)V

    goto/16 :goto_18

    :pswitch_0
    invoke-virtual {v0, v1, v3, v10}, Ltn/w;->d0(Ltn/r;II)V

    goto/16 :goto_9

    :pswitch_1
    invoke-virtual {v0, v1, v3, v10}, Ltn/w;->Z(Ltn/r;II)V

    goto/16 :goto_9

    :pswitch_2
    invoke-virtual {v0, v1, v3, v9, v10}, Ltn/w;->b0(Ltn/r;IBI)V

    goto/16 :goto_9

    :pswitch_3
    invoke-virtual {v0, v1, v3, v9, v10}, Ltn/w;->c0(Ltn/r;IBI)V

    goto/16 :goto_9

    :pswitch_4
    if-nez v10, :cond_f

    and-int/lit8 v7, v9, 0x1

    if-eqz v7, :cond_4

    if-nez v3, :cond_3

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto/16 :goto_9

    :cond_3
    const-string v0, "FRAME_SIZE_ERROR ack frame should be empty!"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :cond_4
    rem-int/lit8 v7, v3, 0x6

    if-nez v7, :cond_e

    new-instance v7, Lf/o;

    invoke-direct {v7}, Lf/o;-><init>()V

    move v9, v2

    :goto_1
    if-ge v9, v3, :cond_d

    iget-object v10, v0, Ltn/w;->e:Lxn/h;

    invoke-interface {v10}, Lxn/h;->S()S

    move-result v13

    const v14, 0xffff

    and-int/2addr v13, v14

    invoke-interface {v10}, Lxn/h;->n()I

    move-result v10

    if-eq v13, v11, :cond_a

    const/4 v14, 0x3

    if-eq v13, v14, :cond_9

    if-eq v13, v8, :cond_7

    if-eq v13, v12, :cond_5

    goto :goto_2

    :cond_5
    if-lt v10, v6, :cond_6

    const v14, 0xffffff

    if-gt v10, v14, :cond_6

    goto :goto_2

    :cond_6
    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "PROTOCOL_ERROR SETTINGS_MAX_FRAME_SIZE: %s"

    invoke-static {v1, v0}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :cond_7
    if-ltz v10, :cond_8

    const/4 v13, 0x7

    goto :goto_2

    :cond_8
    const-string v0, "PROTOCOL_ERROR SETTINGS_INITIAL_WINDOW_SIZE > 2^31 - 1"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :cond_9
    move v13, v8

    goto :goto_2

    :cond_a
    if-eqz v10, :cond_c

    if-ne v10, v4, :cond_b

    goto :goto_2

    :cond_b
    const-string v0, "PROTOCOL_ERROR SETTINGS_ENABLE_PUSH != 0 or 1"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :cond_c
    :goto_2
    invoke-virtual {v7, v13, v10}, Lf/o;->f(II)V

    add-int/lit8 v9, v9, 0x6

    goto :goto_1

    :cond_d
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_1
    iget-object v0, v1, Ltn/r;->j:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Ltn/u;

    iget-object v3, v3, Ltn/u;->n:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-instance v5, Ltn/s;

    new-array v6, v4, [Ljava/lang/Object;

    check-cast v0, Ltn/u;

    iget-object v0, v0, Ltn/u;->j:Ljava/lang/String;

    aput-object v0, v6, v2

    invoke-direct {v5, v1, v6, v7}, Ltn/s;-><init>(Ltn/r;[Ljava/lang/Object;Lf/o;)V

    invoke-virtual {v3, v5}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_9

    :cond_e
    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "TYPE_SETTINGS length %% 6 != 0: %s"

    invoke-static {v1, v0}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :cond_f
    const-string v0, "TYPE_SETTINGS streamId != 0"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :pswitch_5
    if-ne v3, v8, :cond_17

    if-eqz v10, :cond_16

    iget-object v0, v0, Ltn/w;->e:Lxn/h;

    invoke-interface {v0}, Lxn/h;->n()I

    move-result v0

    invoke-static {}, Ltn/b;->values()[Ltn/b;

    move-result-object v3

    array-length v6, v3

    move v7, v2

    :goto_3
    if-ge v7, v6, :cond_11

    aget-object v8, v3, v7

    iget v9, v8, Ltn/b;->e:I

    if-ne v9, v0, :cond_10

    goto :goto_4

    :cond_10
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_11
    move-object v8, v5

    :goto_4
    if-eqz v8, :cond_15

    iget-object v0, v1, Ltn/r;->j:Ljava/lang/Object;

    check-cast v0, Ltn/u;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v10, :cond_12

    and-int/lit8 v1, v10, 0x1

    if-nez v1, :cond_12

    move v1, v4

    goto :goto_5

    :cond_12
    move v1, v2

    :goto_5
    if-eqz v1, :cond_13

    new-instance v1, Ltn/j;

    const-string v14, "OkHttp %s Push Reset[%s]"

    new-array v15, v11, [Ljava/lang/Object;

    iget-object v3, v0, Ltn/u;->j:Ljava/lang/String;

    aput-object v3, v15, v2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v15, v4

    const/16 v18, 0x1

    move-object v12, v1

    move-object v13, v0

    move/from16 v16, v10

    move-object/from16 v17, v8

    invoke-direct/range {v12 .. v18}, Ltn/j;-><init>(Ltn/u;Ljava/lang/String;[Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-virtual {v0, v1}, Ltn/u;->Z(Lon/a;)V

    goto/16 :goto_9

    :cond_13
    invoke-virtual {v0, v10}, Ltn/u;->a0(I)Ltn/z;

    move-result-object v1

    if-eqz v1, :cond_24

    monitor-enter v1

    :try_start_2
    iget-object v0, v1, Ltn/z;->k:Ltn/b;

    if-nez v0, :cond_14

    iput-object v8, v1, Ltn/z;->k:Ltn/b;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_14
    monitor-exit v1

    goto/16 :goto_9

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    :cond_15
    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v2

    const-string v0, "TYPE_RST_STREAM unexpected error code: %d"

    invoke-static {v0, v1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :cond_16
    const-string v0, "TYPE_RST_STREAM streamId == 0"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :cond_17
    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "TYPE_RST_STREAM length: %d != 4"

    invoke-static {v1, v0}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :pswitch_6
    if-ne v3, v12, :cond_19

    if-eqz v10, :cond_18

    iget-object v0, v0, Ltn/w;->e:Lxn/h;

    invoke-interface {v0}, Lxn/h;->n()I

    invoke-interface {v0}, Lxn/h;->G()B

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto/16 :goto_9

    :cond_18
    const-string v0, "TYPE_PRIORITY streamId == 0"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :cond_19
    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "TYPE_PRIORITY length: %d != 5"

    invoke-static {v1, v0}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :pswitch_7
    if-eqz v10, :cond_25

    and-int/lit8 v5, v9, 0x1

    if-eqz v5, :cond_1a

    move v5, v4

    goto :goto_6

    :cond_1a
    move v5, v2

    :goto_6
    and-int/lit8 v6, v9, 0x8

    if-eqz v6, :cond_1b

    iget-object v6, v0, Ltn/w;->e:Lxn/h;

    invoke-interface {v6}, Lxn/h;->G()B

    move-result v6

    and-int/lit16 v6, v6, 0xff

    int-to-short v6, v6

    goto :goto_7

    :cond_1b
    move v6, v2

    :goto_7
    and-int/lit8 v7, v9, 0x20

    if-eqz v7, :cond_1c

    iget-object v7, v0, Ltn/w;->e:Lxn/h;

    invoke-interface {v7}, Lxn/h;->n()I

    invoke-interface {v7}, Lxn/h;->G()B

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v3, v3, -0x5

    :cond_1c
    invoke-static {v3, v9, v6}, Ltn/w;->N(IBS)I

    move-result v3

    invoke-virtual {v0, v3, v6, v9, v10}, Ltn/w;->a0(ISBI)Ljava/util/ArrayList;

    move-result-object v16

    iget-object v0, v1, Ltn/r;->j:Ljava/lang/Object;

    check-cast v0, Ltn/u;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v10, :cond_1d

    and-int/lit8 v0, v10, 0x1

    if-nez v0, :cond_1d

    move v0, v4

    goto :goto_8

    :cond_1d
    move v0, v2

    :goto_8
    if-eqz v0, :cond_1e

    iget-object v0, v1, Ltn/r;->j:Ljava/lang/Object;

    check-cast v0, Ltn/u;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_3
    new-instance v1, Ltn/l;

    new-array v14, v11, [Ljava/lang/Object;

    iget-object v3, v0, Ltn/u;->j:Ljava/lang/String;

    aput-object v3, v14, v2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v14, v4

    move-object v12, v1

    move-object v13, v0

    move v15, v10

    move/from16 v17, v5

    invoke-direct/range {v12 .. v17}, Ltn/l;-><init>(Ltn/u;[Ljava/lang/Object;ILjava/util/ArrayList;Z)V

    invoke-virtual {v0, v1}, Ltn/u;->Z(Lon/a;)V
    :try_end_3
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_3 .. :try_end_3} :catch_0

    goto/16 :goto_9

    :cond_1e
    iget-object v0, v1, Ltn/r;->j:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Ltn/u;

    monitor-enter v3

    :try_start_4
    iget-object v0, v1, Ltn/r;->j:Ljava/lang/Object;

    check-cast v0, Ltn/u;

    invoke-virtual {v0, v10}, Ltn/u;->Y(I)Ltn/z;

    move-result-object v6

    if-nez v6, :cond_22

    iget-object v0, v1, Ltn/r;->j:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Ltn/u;

    iget-boolean v6, v6, Ltn/u;->m:Z

    if-eqz v6, :cond_1f

    monitor-exit v3

    goto/16 :goto_9

    :cond_1f
    move-object v6, v0

    check-cast v6, Ltn/u;

    iget v6, v6, Ltn/u;->k:I

    if-gt v10, v6, :cond_20

    monitor-exit v3

    goto/16 :goto_9

    :cond_20
    rem-int/lit8 v6, v10, 0x2

    check-cast v0, Ltn/u;

    iget v0, v0, Ltn/u;->l:I

    rem-int/2addr v0, v11

    if-ne v6, v0, :cond_21

    monitor-exit v3

    goto/16 :goto_9

    :cond_21
    invoke-static/range {v16 .. v16}, Lon/c;->u(Ljava/util/ArrayList;)Lnn/o;

    move-result-object v17

    new-instance v0, Ltn/z;

    iget-object v6, v1, Ltn/r;->j:Ljava/lang/Object;

    move-object v14, v6

    check-cast v14, Ltn/u;

    const/4 v15, 0x0

    move-object v12, v0

    move v13, v10

    move/from16 v16, v5

    invoke-direct/range {v12 .. v17}, Ltn/z;-><init>(ILtn/u;ZZLnn/o;)V

    iget-object v5, v1, Ltn/r;->j:Ljava/lang/Object;

    move-object v6, v5

    check-cast v6, Ltn/u;

    iput v10, v6, Ltn/u;->k:I

    check-cast v5, Ltn/u;

    iget-object v5, v5, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Ltn/u;->z:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v6, Ltn/r;

    new-array v7, v11, [Ljava/lang/Object;

    iget-object v8, v1, Ltn/r;->j:Ljava/lang/Object;

    check-cast v8, Ltn/u;

    iget-object v8, v8, Ltn/u;->j:Ljava/lang/String;

    aput-object v8, v7, v2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v7, v4

    invoke-direct {v6, v1, v7, v0}, Ltn/r;-><init>(Ltn/r;[Ljava/lang/Object;Ltn/z;)V

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    monitor-exit v3

    goto :goto_9

    :catchall_1
    move-exception v0

    goto :goto_a

    :cond_22
    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    monitor-enter v6

    :try_start_5
    iput-boolean v4, v6, Ltn/z;->f:Z

    iget-object v0, v6, Ltn/z;->e:Ljava/util/ArrayDeque;

    invoke-static/range {v16 .. v16}, Lon/c;->u(Ljava/util/ArrayList;)Lnn/o;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    invoke-virtual {v6}, Ltn/z;->f()Z

    move-result v0

    invoke-virtual {v6}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    if-nez v0, :cond_23

    iget-object v0, v6, Ltn/z;->d:Ltn/u;

    iget v1, v6, Ltn/z;->c:I

    invoke-virtual {v0, v1}, Ltn/u;->a0(I)Ltn/z;

    :cond_23
    if-eqz v5, :cond_24

    monitor-enter v6

    :try_start_6
    iget-object v0, v6, Ltn/z;->g:Ltn/y;

    iput-boolean v4, v0, Ltn/y;->k:Z

    invoke-virtual {v6}, Ltn/z;->f()Z

    move-result v0

    invoke-virtual {v6}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-nez v0, :cond_24

    iget-object v0, v6, Ltn/z;->d:Ltn/u;

    iget v1, v6, Ltn/z;->c:I

    invoke-virtual {v0, v1}, Ltn/u;->a0(I)Ltn/z;

    goto :goto_9

    :catchall_2
    move-exception v0

    :try_start_7
    monitor-exit v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw v0

    :catch_0
    :cond_24
    :goto_9
    move v0, v4

    goto/16 :goto_19

    :catchall_3
    move-exception v0

    :try_start_8
    monitor-exit v6
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    throw v0

    :goto_a
    :try_start_9
    monitor-exit v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    throw v0

    :cond_25
    const-string v0, "PROTOCOL_ERROR: TYPE_HEADERS streamId == 0"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :pswitch_8
    if-eqz v10, :cond_3b

    and-int/lit8 v6, v9, 0x1

    if-eqz v6, :cond_26

    move/from16 v18, v4

    goto :goto_b

    :cond_26
    move/from16 v18, v2

    :goto_b
    and-int/lit8 v6, v9, 0x20

    if-eqz v6, :cond_27

    move v6, v4

    goto :goto_c

    :cond_27
    move v6, v2

    :goto_c
    if-nez v6, :cond_3a

    and-int/lit8 v5, v9, 0x8

    if-eqz v5, :cond_28

    iget-object v5, v0, Ltn/w;->e:Lxn/h;

    invoke-interface {v5}, Lxn/h;->G()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-short v5, v5

    goto :goto_d

    :cond_28
    move v5, v2

    :goto_d
    invoke-static {v3, v9, v5}, Ltn/w;->N(IBS)I

    move-result v3

    iget-object v6, v0, Ltn/w;->e:Lxn/h;

    iget-object v7, v1, Ltn/r;->j:Ljava/lang/Object;

    check-cast v7, Ltn/u;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v10, :cond_29

    and-int/lit8 v7, v10, 0x1

    if-nez v7, :cond_29

    move v7, v4

    goto :goto_e

    :cond_29
    move v7, v2

    :goto_e
    if-eqz v7, :cond_2b

    iget-object v1, v1, Ltn/r;->j:Ljava/lang/Object;

    check-cast v1, Ltn/u;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Lxn/f;

    invoke-direct {v7}, Lxn/f;-><init>()V

    int-to-long v8, v3

    invoke-interface {v6, v8, v9}, Lxn/h;->T(J)V

    invoke-interface {v6, v7, v8, v9}, Lxn/v;->C(Lxn/f;J)J

    iget-wide v12, v7, Lxn/f;->h:J

    cmp-long v6, v12, v8

    if-nez v6, :cond_2a

    new-instance v6, Ltn/m;

    new-array v14, v11, [Ljava/lang/Object;

    iget-object v8, v1, Ltn/u;->j:Ljava/lang/String;

    aput-object v8, v14, v2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v14, v4

    move-object v12, v6

    move-object v13, v1

    move v15, v10

    move-object/from16 v16, v7

    move/from16 v17, v3

    invoke-direct/range {v12 .. v18}, Ltn/m;-><init>(Ltn/u;[Ljava/lang/Object;ILxn/f;IZ)V

    invoke-virtual {v1, v6}, Ltn/u;->Z(Lon/a;)V

    goto :goto_f

    :cond_2a
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v4, v7, Lxn/f;->h:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " != "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2b
    iget-object v7, v1, Ltn/r;->j:Ljava/lang/Object;

    check-cast v7, Ltn/u;

    invoke-virtual {v7, v10}, Ltn/u;->Y(I)Ltn/z;

    move-result-object v7

    if-nez v7, :cond_2c

    iget-object v2, v1, Ltn/r;->j:Ljava/lang/Object;

    check-cast v2, Ltn/u;

    sget-object v7, Ltn/b;->i:Ltn/b;

    invoke-virtual {v2, v10, v7}, Ltn/u;->e0(ILtn/b;)V

    iget-object v1, v1, Ltn/r;->j:Ljava/lang/Object;

    check-cast v1, Ltn/u;

    int-to-long v2, v3

    invoke-virtual {v1, v2, v3}, Ltn/u;->c0(J)V

    invoke-interface {v6, v2, v3}, Lxn/h;->J(J)V

    :goto_f
    move/from16 v16, v5

    goto/16 :goto_17

    :cond_2c
    iget-object v1, v7, Ltn/z;->g:Ltn/y;

    int-to-long v8, v3

    :goto_10
    const-wide/16 v10, 0x0

    cmp-long v3, v8, v10

    if-lez v3, :cond_38

    iget-object v3, v1, Ltn/y;->l:Ltn/z;

    monitor-enter v3

    :try_start_a
    iget-boolean v12, v1, Ltn/y;->k:Z

    iget-object v13, v1, Ltn/y;->h:Lxn/f;

    iget-wide v13, v13, Lxn/f;->h:J

    add-long/2addr v13, v8

    move/from16 v16, v5

    iget-wide v4, v1, Ltn/y;->i:J

    cmp-long v4, v13, v4

    if-lez v4, :cond_2d

    const/4 v4, 0x1

    goto :goto_11

    :cond_2d
    move v4, v2

    :goto_11
    monitor-exit v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    if-eqz v4, :cond_2f

    invoke-interface {v6, v8, v9}, Lxn/h;->J(J)V

    iget-object v1, v1, Ltn/y;->l:Ltn/z;

    sget-object v2, Ltn/b;->k:Ltn/b;

    invoke-virtual {v1, v2}, Ltn/z;->d(Ltn/b;)Z

    move-result v3

    if-nez v3, :cond_2e

    goto/16 :goto_16

    :cond_2e
    iget-object v3, v1, Ltn/z;->d:Ltn/u;

    iget v1, v1, Ltn/z;->c:I

    invoke-virtual {v3, v1, v2}, Ltn/u;->e0(ILtn/b;)V

    goto/16 :goto_16

    :cond_2f
    if-eqz v12, :cond_30

    invoke-interface {v6, v8, v9}, Lxn/h;->J(J)V

    goto/16 :goto_16

    :cond_30
    iget-object v3, v1, Ltn/y;->e:Lxn/f;

    invoke-interface {v6, v3, v8, v9}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide v3

    const-wide/16 v12, -0x1

    cmp-long v5, v3, v12

    if-eqz v5, :cond_37

    sub-long/2addr v8, v3

    iget-object v3, v1, Ltn/y;->l:Ltn/z;

    monitor-enter v3

    :try_start_b
    iget-boolean v4, v1, Ltn/y;->j:Z

    if-eqz v4, :cond_31

    iget-object v4, v1, Ltn/y;->e:Lxn/f;

    iget-wide v12, v4, Lxn/f;->h:J

    invoke-virtual {v4}, Lxn/f;->N()V

    move-object v5, v3

    goto :goto_14

    :cond_31
    iget-object v4, v1, Ltn/y;->h:Lxn/f;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    move-object v5, v3

    :try_start_c
    iget-wide v2, v4, Lxn/f;->h:J

    cmp-long v2, v2, v10

    if-nez v2, :cond_32

    const/4 v2, 0x1

    goto :goto_12

    :cond_32
    const/4 v2, 0x0

    :goto_12
    iget-object v3, v1, Ltn/y;->e:Lxn/f;

    if-eqz v3, :cond_36

    :goto_13
    const-wide/16 v14, 0x2000

    invoke-virtual {v3, v4, v14, v15}, Lxn/f;->C(Lxn/f;J)J

    move-result-wide v14

    cmp-long v14, v14, v12

    if-eqz v14, :cond_33

    goto :goto_13

    :cond_33
    if-eqz v2, :cond_34

    iget-object v2, v1, Ltn/y;->l:Ltn/z;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    :cond_34
    move-wide v12, v10

    :goto_14
    monitor-exit v5
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    cmp-long v2, v12, v10

    if-lez v2, :cond_35

    iget-object v2, v1, Ltn/y;->l:Ltn/z;

    iget-object v2, v2, Ltn/z;->d:Ltn/u;

    invoke-virtual {v2, v12, v13}, Ltn/u;->c0(J)V

    :cond_35
    move/from16 v5, v16

    const/4 v2, 0x0

    const/4 v4, 0x1

    goto/16 :goto_10

    :cond_36
    :try_start_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "source == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_4
    move-exception v0

    goto :goto_15

    :catchall_5
    move-exception v0

    move-object v5, v3

    :goto_15
    monitor-exit v5
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    throw v0

    :cond_37
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :catchall_6
    move-exception v0

    :try_start_e
    monitor-exit v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    throw v0

    :cond_38
    move/from16 v16, v5

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_16
    if-eqz v18, :cond_39

    monitor-enter v7

    :try_start_f
    iget-object v1, v7, Ltn/z;->g:Ltn/y;

    const/4 v2, 0x1

    iput-boolean v2, v1, Ltn/y;->k:Z

    invoke-virtual {v7}, Ltn/z;->f()Z

    move-result v1

    invoke-virtual {v7}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v7
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    if-nez v1, :cond_39

    iget-object v1, v7, Ltn/z;->d:Ltn/u;

    iget v2, v7, Ltn/z;->c:I

    invoke-virtual {v1, v2}, Ltn/u;->a0(I)Ltn/z;

    goto :goto_17

    :catchall_7
    move-exception v0

    :try_start_10
    monitor-exit v7
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    throw v0

    :cond_39
    :goto_17
    iget-object v0, v0, Ltn/w;->e:Lxn/h;

    move/from16 v2, v16

    int-to-long v1, v2

    invoke-interface {v0, v1, v2}, Lxn/h;->J(J)V

    goto :goto_18

    :cond_3a
    const-string v0, "PROTOCOL_ERROR: FLAG_COMPRESSED without SETTINGS_COMPRESS_DATA"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :cond_3b
    move v1, v2

    const-string v0, "PROTOCOL_ERROR: TYPE_DATA streamId == 0"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :goto_18
    const/4 v0, 0x1

    :goto_19
    return v0

    :cond_3c
    move v0, v4

    const-string v1, "FRAME_SIZE_ERROR: %s"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    invoke-static {v1, v0}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v5

    :catch_1
    move v3, v2

    return v3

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

.method public final Y(Ltn/r;)V
    .locals 6

    const/4 v0, 0x0

    iget-boolean v1, p0, Ltn/w;->i:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v3, p1}, Ltn/w;->U(ZLtn/r;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "Required SETTINGS preface not received"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p0, p1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_1
    sget-object p1, Ltn/g;->a:Lxn/i;

    iget-object v1, p1, Lxn/i;->e:[B

    array-length v1, v1

    int-to-long v4, v1

    iget-object p0, p0, Ltn/w;->e:Lxn/h;

    invoke-interface {p0, v4, v5}, Lxn/h;->g(J)Lxn/i;

    move-result-object p0

    sget-object v1, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    sget-object v4, Ltn/w;->k:Ljava/util/logging/Logger;

    invoke-virtual {v4, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-array v1, v3, [Ljava/lang/Object;

    invoke-virtual {p0}, Lxn/i;->f()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v2

    const-string v5, "<< CONNECTION %s"

    invoke-static {v5, v1}, Lon/c;->k(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {p1, p0}, Lxn/i;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    :goto_0
    return-void

    :cond_3
    new-array p1, v3, [Ljava/lang/Object;

    invoke-virtual {p0}, Lxn/i;->m()Ljava/lang/String;

    move-result-object p0

    aput-object p0, p1, v2

    const-string p0, "Expected a connection header but was %s"

    invoke-static {p0, p1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method public final Z(Ltn/r;II)V
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0x8

    if-lt p2, v3, :cond_8

    if-nez p3, :cond_7

    iget-object p3, p0, Ltn/w;->e:Lxn/h;

    invoke-interface {p3}, Lxn/h;->n()I

    move-result p3

    iget-object v4, p0, Ltn/w;->e:Lxn/h;

    invoke-interface {v4}, Lxn/h;->n()I

    move-result v4

    sub-int/2addr p2, v3

    invoke-static {}, Ltn/b;->values()[Ltn/b;

    move-result-object v3

    array-length v5, v3

    move v6, v1

    :goto_0
    if-ge v6, v5, :cond_1

    aget-object v7, v3, v6

    iget v8, v7, Ltn/b;->e:I

    if-ne v8, v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    move-object v7, v0

    :goto_1
    if-eqz v7, :cond_6

    sget-object v0, Lxn/i;->k:Lxn/i;

    if-lez p2, :cond_2

    iget-object p0, p0, Ltn/w;->e:Lxn/h;

    int-to-long v3, p2

    invoke-interface {p0, v3, v4}, Lxn/h;->g(J)Lxn/i;

    move-result-object v0

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Lxn/i;->j()I

    iget-object p0, p1, Ltn/r;->j:Ljava/lang/Object;

    check-cast p0, Ltn/u;

    monitor-enter p0

    :try_start_0
    iget-object p2, p1, Ltn/r;->j:Ljava/lang/Object;

    check-cast p2, Ltn/u;

    iget-object p2, p2, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p2

    iget-object v0, p1, Ltn/r;->j:Ljava/lang/Object;

    check-cast v0, Ltn/u;

    iget-object v0, v0, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [Ltn/z;

    invoke-interface {p2, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ltn/z;

    iget-object v0, p1, Ltn/r;->j:Ljava/lang/Object;

    check-cast v0, Ltn/u;

    iput-boolean v2, v0, Ltn/u;->m:Z

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    array-length p0, p2

    :goto_2
    if-ge v1, p0, :cond_5

    aget-object v0, p2, v1

    iget v2, v0, Ltn/z;->c:I

    if-le v2, p3, :cond_4

    invoke-virtual {v0}, Ltn/z;->e()Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v2, Ltn/b;->l:Ltn/b;

    monitor-enter v0

    :try_start_1
    iget-object v3, v0, Ltn/z;->k:Ltn/b;

    if-nez v3, :cond_3

    iput-object v2, v0, Ltn/z;->k:Ltn/b;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    monitor-exit v0

    iget-object v2, p1, Ltn/r;->j:Ljava/lang/Object;

    check-cast v2, Ltn/u;

    iget v0, v0, Ltn/z;->c:I

    invoke-virtual {v2, v0}, Ltn/u;->a0(I)Ltn/z;

    goto :goto_3

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_4
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_5
    return-void

    :catchall_1
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1

    :cond_6
    const-string p0, "TYPE_GOAWAY unexpected error code: %d"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v1

    invoke-static {p0, p1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_7
    const-string p0, "TYPE_GOAWAY streamId != 0"

    new-array p1, v1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_8
    const-string p0, "TYPE_GOAWAY length < 8: %s"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v1

    invoke-static {p0, p1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method public final a0(ISBI)Ljava/util/ArrayList;
    .locals 2

    iget-object v0, p0, Ltn/w;->h:Ltn/v;

    iput p1, v0, Ltn/v;->k:I

    iput p1, v0, Ltn/v;->h:I

    iput-short p2, v0, Ltn/v;->l:S

    iput-byte p3, v0, Ltn/v;->i:B

    iput p4, v0, Ltn/v;->j:I

    :cond_0
    :goto_0
    iget-object p1, p0, Ltn/w;->j:Ltn/d;

    iget-object p2, p1, Ltn/d;->b:Lxn/q;

    invoke-virtual {p2}, Lxn/q;->q()Z

    move-result p3

    iget-object p4, p1, Ltn/d;->a:Ljava/util/ArrayList;

    if-nez p3, :cond_d

    invoke-virtual {p2}, Lxn/q;->G()B

    move-result p2

    and-int/lit16 p2, p2, 0xff

    const/16 p3, 0x80

    if-eq p2, p3, :cond_c

    and-int/lit16 v0, p2, 0x80

    const/4 v1, 0x0

    if-ne v0, p3, :cond_4

    const/16 p3, 0x7f

    invoke-virtual {p1, p2, p3}, Ltn/d;->e(II)I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    const/4 p3, 0x1

    if-ltz p2, :cond_1

    sget-object v0, Ltn/f;->a:[Ltn/c;

    array-length v0, v0

    sub-int/2addr v0, p3

    if-gt p2, v0, :cond_1

    move v1, p3

    :cond_1
    if-eqz v1, :cond_2

    sget-object p1, Ltn/f;->a:[Ltn/c;

    aget-object p1, p1, p2

    invoke-virtual {p4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    sget-object v0, Ltn/f;->a:[Ltn/c;

    array-length v0, v0

    sub-int v0, p2, v0

    iget v1, p1, Ltn/d;->f:I

    add-int/2addr v1, p3

    add-int/2addr v1, v0

    if-ltz v1, :cond_3

    iget-object p1, p1, Ltn/d;->e:[Ltn/c;

    array-length v0, p1

    if-ge v1, v0, :cond_3

    aget-object p1, p1, v1

    invoke-virtual {p4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p4, "Header index too large "

    invoke-direct {p1, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/2addr p2, p3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    const/16 p3, 0x40

    if-ne p2, p3, :cond_5

    invoke-virtual {p1}, Ltn/d;->d()Lxn/i;

    move-result-object p2

    invoke-static {p2}, Ltn/f;->a(Lxn/i;)V

    invoke-virtual {p1}, Ltn/d;->d()Lxn/i;

    move-result-object p3

    new-instance p4, Ltn/c;

    invoke-direct {p4, p2, p3}, Ltn/c;-><init>(Lxn/i;Lxn/i;)V

    invoke-virtual {p1, p4}, Ltn/d;->c(Ltn/c;)V

    goto :goto_0

    :cond_5
    and-int/lit8 v0, p2, 0x40

    if-ne v0, p3, :cond_6

    const/16 p3, 0x3f

    invoke-virtual {p1, p2, p3}, Ltn/d;->e(II)I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p1, p2}, Ltn/d;->b(I)Lxn/i;

    move-result-object p2

    invoke-virtual {p1}, Ltn/d;->d()Lxn/i;

    move-result-object p3

    new-instance p4, Ltn/c;

    invoke-direct {p4, p2, p3}, Ltn/c;-><init>(Lxn/i;Lxn/i;)V

    invoke-virtual {p1, p4}, Ltn/d;->c(Ltn/c;)V

    goto/16 :goto_0

    :cond_6
    and-int/lit8 p3, p2, 0x20

    const/16 v0, 0x20

    if-ne p3, v0, :cond_9

    const/16 p3, 0x1f

    invoke-virtual {p1, p2, p3}, Ltn/d;->e(II)I

    move-result p2

    iput p2, p1, Ltn/d;->d:I

    if-ltz p2, :cond_8

    iget p3, p1, Ltn/d;->c:I

    if-gt p2, p3, :cond_8

    iget p3, p1, Ltn/d;->h:I

    if-ge p2, p3, :cond_0

    if-nez p2, :cond_7

    iget-object p2, p1, Ltn/d;->e:[Ltn/c;

    const/4 p3, 0x0

    invoke-static {p2, p3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p2, p1, Ltn/d;->e:[Ltn/c;

    array-length p2, p2

    add-int/lit8 p2, p2, -0x1

    iput p2, p1, Ltn/d;->f:I

    iput v1, p1, Ltn/d;->g:I

    iput v1, p1, Ltn/d;->h:I

    goto/16 :goto_0

    :cond_7
    sub-int/2addr p3, p2

    invoke-virtual {p1, p3}, Ltn/d;->a(I)I

    goto/16 :goto_0

    :cond_8
    new-instance p0, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Invalid dynamic table size update "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Ltn/d;->d:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    const/16 p3, 0x10

    if-eq p2, p3, :cond_b

    if-nez p2, :cond_a

    goto :goto_1

    :cond_a
    const/16 p3, 0xf

    invoke-virtual {p1, p2, p3}, Ltn/d;->e(II)I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p1, p2}, Ltn/d;->b(I)Lxn/i;

    move-result-object p2

    invoke-virtual {p1}, Ltn/d;->d()Lxn/i;

    move-result-object p1

    new-instance p3, Ltn/c;

    invoke-direct {p3, p2, p1}, Ltn/c;-><init>(Lxn/i;Lxn/i;)V

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_b
    :goto_1
    invoke-virtual {p1}, Ltn/d;->d()Lxn/i;

    move-result-object p2

    invoke-static {p2}, Ltn/f;->a(Lxn/i;)V

    invoke-virtual {p1}, Ltn/d;->d()Lxn/i;

    move-result-object p1

    new-instance p3, Ltn/c;

    invoke-direct {p3, p2, p1}, Ltn/c;-><init>(Lxn/i;Lxn/i;)V

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_c
    new-instance p0, Ljava/io/IOException;

    const-string p1, "index == 0"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_d
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p4}, Ljava/util/ArrayList;->clear()V

    return-object p0
.end method

.method public final b0(Ltn/r;IBI)V
    .locals 4

    const/4 v0, 0x0

    const/16 v1, 0x8

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p2, v1, :cond_3

    if-nez p4, :cond_2

    iget-object p2, p0, Ltn/w;->e:Lxn/h;

    invoke-interface {p2}, Lxn/h;->n()I

    move-result p2

    iget-object p0, p0, Ltn/w;->e:Lxn/h;

    invoke-interface {p0}, Lxn/h;->n()I

    move-result p0

    and-int/2addr p3, v3

    if-eqz p3, :cond_0

    move p3, v3

    goto :goto_0

    :cond_0
    move p3, v2

    :goto_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p3, :cond_1

    iget-object p0, p1, Ltn/r;->j:Ljava/lang/Object;

    move-object p3, p0

    check-cast p3, Ltn/u;

    monitor-enter p3

    :try_start_0
    iget-object p0, p1, Ltn/r;->j:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Ltn/u;

    iput-boolean v2, p1, Ltn/u;->q:Z

    check-cast p0, Ltn/u;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p3

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :try_start_1
    iget-object p1, p1, Ltn/r;->j:Ljava/lang/Object;

    move-object p3, p1

    check-cast p3, Ltn/u;

    iget-object p3, p3, Ltn/u;->n:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-instance p4, Ltn/q;

    check-cast p1, Ltn/u;

    invoke-direct {p4, p1, v3, p2, p0}, Ltn/q;-><init>(Ltn/u;ZII)V

    invoke-virtual {p3, p4}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :goto_1
    return-void

    :cond_2
    const-string p0, "TYPE_PING streamId != 0"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p0, p1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_3
    const-string p0, "TYPE_PING length != 8: %s"

    new-array p1, v3, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v2

    invoke-static {p0, p1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method public final c0(Ltn/r;IBI)V
    .locals 11

    const/4 v0, 0x0

    if-eqz p4, :cond_2

    and-int/lit8 v1, p3, 0x8

    if-eqz v1, :cond_0

    iget-object v1, p0, Ltn/w;->e:Lxn/h;

    invoke-interface {v1}, Lxn/h;->G()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    int-to-short v1, v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iget-object v2, p0, Ltn/w;->e:Lxn/h;

    invoke-interface {v2}, Lxn/h;->n()I

    move-result v2

    const v3, 0x7fffffff

    and-int v8, v2, v3

    add-int/lit8 p2, p2, -0x4

    invoke-static {p2, p3, v1}, Ltn/w;->N(IBS)I

    move-result p2

    invoke-virtual {p0, p2, v1, p3, p4}, Ltn/w;->a0(ISBI)Ljava/util/ArrayList;

    move-result-object v9

    iget-object p0, p1, Ltn/r;->j:Ljava/lang/Object;

    check-cast p0, Ltn/u;

    monitor-enter p0

    :try_start_0
    iget-object p1, p0, Ltn/u;->y:Ljava/util/LinkedHashSet;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Ltn/b;->i:Ltn/b;

    invoke-virtual {p0, v8, p1}, Ltn/u;->e0(ILtn/b;)V

    monitor-exit p0

    goto :goto_1

    :cond_1
    iget-object p1, p0, Ltn/u;->y:Ljava/util/LinkedHashSet;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    new-instance p1, Ltn/j;

    const-string v6, "OkHttp %s Push Request[%s]"

    const/4 p2, 0x2

    new-array v7, p2, [Ljava/lang/Object;

    iget-object p2, p0, Ltn/u;->j:Ljava/lang/String;

    aput-object p2, v7, v0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x1

    aput-object p2, v7, p3

    const/4 v10, 0x2

    move-object v4, p1

    move-object v5, p0

    invoke-direct/range {v4 .. v10}, Ltn/j;-><init>(Ltn/u;Ljava/lang/String;[Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-virtual {p0, p1}, Ltn/u;->Z(Lon/a;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :goto_1
    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :cond_2
    const-string p0, "PROTOCOL_ERROR: TYPE_PUSH_PROMISE streamId == 0"

    new-array p1, v0, [Ljava/lang/Object;

    invoke-static {p0, p1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final close()V
    .locals 0

    iget-object p0, p0, Ltn/w;->e:Lxn/h;

    invoke-interface {p0}, Ljava/nio/channels/Channel;->close()V

    return-void
.end method

.method public final d0(Ltn/r;II)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p2, v1, :cond_4

    iget-object p0, p0, Ltn/w;->e:Lxn/h;

    invoke-interface {p0}, Lxn/h;->n()I

    move-result p0

    int-to-long v4, p0

    const-wide/32 v6, 0x7fffffff

    and-long/2addr v4, v6

    const-wide/16 v6, 0x0

    cmp-long p0, v4, v6

    if-eqz p0, :cond_3

    if-nez p3, :cond_0

    iget-object p0, p1, Ltn/r;->j:Ljava/lang/Object;

    move-object p2, p0

    check-cast p2, Ltn/u;

    monitor-enter p2

    :try_start_0
    iget-object p0, p1, Ltn/r;->j:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Ltn/u;

    iget-wide v0, p1, Ltn/u;->s:J

    add-long/2addr v0, v4

    iput-wide v0, p1, Ltn/u;->s:J

    check-cast p0, Ltn/u;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p2

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_0
    iget-object p1, p1, Ltn/r;->j:Ljava/lang/Object;

    check-cast p1, Ltn/u;

    invoke-virtual {p1, p3}, Ltn/u;->Y(I)Ltn/z;

    move-result-object p1

    if-eqz p1, :cond_2

    monitor-enter p1

    :try_start_1
    iget-wide p2, p1, Ltn/z;->b:J

    add-long/2addr p2, v4

    iput-wide p2, p1, Ltn/z;->b:J

    if-lez p0, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    :cond_1
    monitor-exit p1

    goto :goto_0

    :catchall_1
    move-exception p0

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0

    :cond_2
    :goto_0
    return-void

    :cond_3
    const-string p0, "windowSizeIncrement was 0"

    new-array p1, v3, [Ljava/lang/Object;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    aput-object p2, p1, v2

    invoke-static {p0, p1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    :cond_4
    const-string p0, "TYPE_WINDOW_UPDATE length !=4: %s"

    new-array p1, v3, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v2

    invoke-static {p0, p1}, Ltn/g;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method
