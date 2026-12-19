.class public final synthetic Ltf/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ltf/d;


# direct methods
.method public synthetic constructor <init>(Ltf/d;I)V
    .locals 0

    iput p2, p0, Ltf/b;->a:I

    iput-object p1, p0, Ltf/b;->b:Ltf/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 27

    move-object/from16 v0, p0

    const-string v1, "com.samsung.android.mcfds"

    const-string v2, "111"

    const-string v3, "screenId"

    const-string v4, "event"

    const-string v5, "type"

    const-string v6, "com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS"

    iget v7, v0, Ltf/b;->a:I

    const-string v8, "eventId"

    const-string v9, "null cannot be cast to non-null type kotlin.Long"

    const-string v10, "PACKAGE"

    const-string v11, "null cannot be cast to non-null type kotlin.Int"

    const-string v13, "null cannot be cast to non-null type kotlin.String"

    const/4 v14, 0x0

    const-string v15, "details"

    iget-object v0, v0, Ltf/b;->b:Ltf/d;

    const-string v12, "this$0"

    packed-switch v7, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5107"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v1, v1, v14

    invoke-static {v1, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5105"

    const-wide/16 v6, 0x0

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/16 v10, 0x28

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_2
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v1, v1, v14

    invoke-static {v1, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5104"

    const-wide/16 v6, 0x0

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/16 v10, 0x28

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_3
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v2, v1, v14

    invoke-static {v2, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x1

    aget-object v1, v1, v3

    invoke-static {v1, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/String;

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    const-string v3, "det"

    invoke-virtual {v10, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "stop"

    invoke-virtual {v10, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v3

    iget-object v4, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v5, "500"

    const-string v6, "5123"

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/16 v11, 0x18

    const/4 v12, 0x0

    invoke-static/range {v3 .. v12}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_4
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5153"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_5
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v2, v1, v14

    invoke-static {v2, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v21

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-static {v1, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/String;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v2, v10, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v17

    iget-object v0, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v19, "500"

    const-string v20, "5103"

    const/16 v23, 0x0

    const/16 v25, 0x10

    const/16 v26, 0x0

    move-object/from16 v18, v0

    move-object/from16 v24, v2

    invoke-static/range {v17 .. v26}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_6
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "900"

    const-string v5, "9015"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_7
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v1, v1, v14

    invoke-static {v1, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v8, v1

    check-cast v8, Ljava/lang/String;

    const-string v1, "OneUIHome"

    invoke-static {v1, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "OtherLaunchers"

    invoke-static {v1, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Ltf/d;->k:J

    :cond_1
    :goto_0
    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5160"

    const-wide/16 v6, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x28

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_8
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5151"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_9
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v1, v1, v14

    invoke-static {v1, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v8, v1

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5150"

    const-wide/16 v6, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x28

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_a
    move-object/from16 v7, p1

    check-cast v7, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, v7, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v7}, Lgi/k;->j(Ljava/lang/Object;)V

    array-length v9, v7

    if-nez v9, :cond_2

    const/4 v12, 0x1

    goto :goto_1

    :cond_2
    move v12, v14

    :goto_1
    if-nez v12, :cond_4

    aget-object v7, v7, v14

    instance-of v9, v7, Ljava/lang/String;

    if-nez v9, :cond_3

    goto :goto_2

    :cond_3
    invoke-static {v7, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/String;

    new-instance v9, Landroid/content/Intent;

    invoke-direct {v9}, Landroid/content/Intent;-><init>()V

    const-string v10, "11102"

    invoke-virtual {v9, v8, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v8, "detail"

    invoke-virtual {v9, v8, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v9, v6}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v9, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v9, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v9, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, v0, Ltf/d;->e:Landroid/content/Context;

    invoke-virtual {v0, v9}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_4
    :goto_2
    return-void

    :pswitch_b
    move-object/from16 v7, p1

    check-cast v7, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v7, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    array-length v7, v0

    const/4 v9, 0x1

    if-ne v7, v9, :cond_6

    aget-object v0, v0, v14

    instance-of v7, v0, Landroid/content/Context;

    if-nez v7, :cond_5

    goto :goto_3

    :cond_5
    const-string v7, "null cannot be cast to non-null type android.content.Context"

    invoke-static {v0, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/content/Context;

    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7}, Landroid/content/Intent;-><init>()V

    const-string v9, "11101"

    invoke-virtual {v7, v8, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v7, v6}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v7, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v7, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v7, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v0, v7}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_6
    :goto_3
    return-void

    :pswitch_c
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Ltf/d;->k:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-ltz v3, :cond_8

    const-wide/16 v3, 0x1f4

    cmp-long v1, v1, v3

    if-lez v1, :cond_7

    goto :goto_4

    :cond_7
    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5131"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_8
    :goto_4
    return-void

    :pswitch_d
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v1, v1, v14

    invoke-static {v1, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "5130"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x18

    const/4 v9, 0x0

    invoke-static/range {v2 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    return-void

    :pswitch_e
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5127"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_f
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v1, v1, v14

    invoke-static {v1, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "5126"

    const/4 v5, 0x0

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/16 v8, 0x14

    const/4 v9, 0x0

    invoke-static/range {v2 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    return-void

    :pswitch_10
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5102"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_11
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v1, v1, v14

    invoke-static {v1, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "5125"

    const/4 v5, 0x0

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/16 v8, 0x14

    const/4 v9, 0x0

    invoke-static/range {v2 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    return-void

    :pswitch_12
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v1, v1, v14

    invoke-static {v1, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v8, v1

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5121"

    const-wide/16 v6, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x28

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_13
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5135"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_14
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5118"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_15
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5117"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_16
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5116"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_17
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5115"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_18
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v2, v1, v14

    invoke-static {v2, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v21

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-static {v1, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/String;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v2, v10, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v17

    iget-object v0, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v19, "500"

    const-string v20, "5114"

    const/16 v23, 0x0

    const/16 v25, 0x10

    const/16 v26, 0x0

    move-object/from16 v18, v0

    move-object/from16 v24, v2

    invoke-static/range {v17 .. v26}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_19
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5112"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_1a
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5111"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :pswitch_1b
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v2, v1, v14

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aget-object v3, v1, v3

    invoke-static {v3, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/String;

    const/4 v4, 0x2

    aget-object v1, v1, v4

    invoke-static {v1, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/String;

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    const-string v5, "TYPE"

    invoke-virtual {v4, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v4, v10, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "NthTask"

    invoke-virtual {v4, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v11

    iget-object v12, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v13, "500"

    const-string v14, "5101"

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x18

    const/16 v20, 0x0

    move-object/from16 v18, v4

    invoke-static/range {v11 .. v20}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :goto_5
    move-object/from16 v1, p1

    check-cast v1, Ltf/a;

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    aget-object v1, v1, v14

    invoke-static {v1, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v8, v1

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v0}, Ltf/d;->b()Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object v3, v0, Ltf/d;->e:Landroid/content/Context;

    const-string v4, "500"

    const-string v5, "5108"

    const-wide/16 v6, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x28

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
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
