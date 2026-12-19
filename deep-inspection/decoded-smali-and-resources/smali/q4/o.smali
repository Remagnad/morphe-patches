.class public final Lq4/o;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Z

.field public h:I

.field public final synthetic i:Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;


# direct methods
.method public constructor <init>(Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lq4/o;->i:Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lq4/o;

    iget-object p0, p0, Lq4/o;->i:Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

    invoke-direct {p1, p0, p2}, Lq4/o;-><init>(Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lq4/o;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lq4/o;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lq4/o;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lq4/o;->h:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v5, 0x0

    const-string v6, "binding"

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    iget-object v14, v0, Lq4/o;->i:Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

    if-eqz v2, :cond_3

    if-eq v2, v9, :cond_2

    if-eq v2, v8, :cond_1

    if-ne v2, v7, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v7, v14

    goto/16 :goto_d

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v7, v14

    goto/16 :goto_c

    :cond_2
    iget-boolean v2, v0, Lq4/o;->e:Z

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v14, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v2, :cond_1a

    iget-object v2, v2, Lw8/c0;->l:Ljava/lang/Object;

    check-cast v2, Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {v2}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v2

    invoke-virtual {v14}, Lq4/i;->i()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v10

    iput-boolean v2, v0, Lq4/o;->e:Z

    iput v9, v0, Lq4/o;->h:I

    const-string v11, "pref_cover_main_sync"

    invoke-interface {v10, v11, v2, v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->save(Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v1, :cond_4

    return-object v1

    :cond_4
    :goto_0
    iget-object v15, v14, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    const-string v10, "saLogging"

    if-eqz v15, :cond_19

    iget-object v11, v0, Lq4/o;->i:Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

    const-string v17, "707"

    const-string v18, "7049"

    const-wide/16 v19, 0x0

    const-string v12, "1"

    const-string v13, "2"

    if-eqz v2, :cond_5

    move-object/from16 v21, v12

    goto :goto_1

    :cond_5
    move-object/from16 v21, v13

    :goto_1
    const/16 v22, 0x0

    const/16 v23, 0x28

    const/16 v24, 0x0

    move-object/from16 v16, v11

    invoke-static/range {v15 .. v24}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    invoke-virtual {v14}, Lq4/i;->i()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v11

    invoke-interface {v11}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getCoverMainSyncTime()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v11

    if-eqz v11, :cond_6

    invoke-interface {v11}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    goto :goto_2

    :cond_6
    move-object v11, v5

    :goto_2
    iget-object v15, v14, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v15, :cond_18

    iget-object v6, v15, Lw8/c0;->l:Ljava/lang/Object;

    check-cast v6, Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {v6}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v6

    const-string v15, "currentDate"

    const-string v4, "yyyy/MM/dd"

    if-nez v6, :cond_13

    if-eqz v11, :cond_13

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    goto/16 :goto_9

    :cond_7
    new-instance v6, Ljava/text/SimpleDateFormat;

    invoke-direct {v6, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v6, v7}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    sget-object v8, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, v7}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/Date;->getTime()J

    move-result-wide v16

    invoke-virtual {v6, v11}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    sub-long v6, v16, v6

    sget-object v11, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v8, v6, v7, v11}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    const-wide/16 v6, -0x1

    :goto_3
    long-to-int v6, v6

    iget-object v7, v14, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz v7, :cond_12

    const-string v8, "707"

    const-string v16, "7050"

    const-wide/16 v17, 0x0

    if-nez v6, :cond_8

    move-object v6, v12

    goto :goto_8

    :cond_8
    const/4 v10, 0x7

    if-gt v9, v6, :cond_9

    if-ge v6, v10, :cond_9

    move v11, v9

    goto :goto_4

    :cond_9
    const/4 v11, 0x0

    :goto_4
    if-eqz v11, :cond_a

    move-object v6, v13

    goto :goto_8

    :cond_a
    const/16 v11, 0x1e

    if-gt v10, v6, :cond_b

    if-ge v6, v11, :cond_b

    move v10, v9

    goto :goto_5

    :cond_b
    const/4 v10, 0x0

    :goto_5
    if-eqz v10, :cond_c

    const-string v6, "3"

    goto :goto_8

    :cond_c
    const/16 v10, 0x5a

    if-gt v11, v6, :cond_d

    if-ge v6, v10, :cond_d

    move v11, v9

    goto :goto_6

    :cond_d
    const/4 v11, 0x0

    :goto_6
    if-eqz v11, :cond_e

    const-string v6, "4"

    goto :goto_8

    :cond_e
    if-gt v10, v6, :cond_f

    const/16 v10, 0xb4

    if-ge v6, v10, :cond_f

    move v10, v9

    goto :goto_7

    :cond_f
    const/4 v10, 0x0

    :goto_7
    if-eqz v10, :cond_10

    const-string v6, "5"

    goto :goto_8

    :cond_10
    const/16 v10, 0xb3

    if-le v6, v10, :cond_11

    const-string v6, "6"

    goto :goto_8

    :cond_11
    const-string v6, "7"

    :goto_8
    const/16 v19, 0x0

    const/16 v23, 0x28

    const/16 v24, 0x0

    move-object v10, v7

    move-object v11, v14

    move-object v12, v8

    move-object/from16 v13, v16

    move-object v7, v14

    move-object v8, v15

    move-wide/from16 v14, v17

    move-object/from16 v16, v6

    move-object/from16 v17, v19

    move/from16 v18, v23

    move-object/from16 v19, v24

    invoke-static/range {v10 .. v19}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto :goto_a

    :cond_12
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_13
    :goto_9
    move-object v7, v14

    move-object v8, v15

    :goto_a
    if-eqz v2, :cond_15

    const/4 v2, 0x2

    iput v2, v0, Lq4/o;->h:I

    new-instance v2, Ljava/text/SimpleDateFormat;

    invoke-direct {v2, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-direct {v4, v10, v11}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7}, Lq4/i;->i()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v4

    invoke-static {v2, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "cover_main_sync_time"

    invoke-interface {v4, v6, v2, v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->save(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    if-ne v2, v4, :cond_14

    goto :goto_b

    :cond_14
    move-object v2, v3

    :goto_b
    if-ne v2, v1, :cond_15

    return-object v1

    :cond_15
    :goto_c
    const/4 v2, -0x1

    invoke-virtual {v7, v2}, Landroid/app/Activity;->setResult(I)V

    iget-object v2, v7, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->honeySpaceComponentManager:Lq8/g;

    if-eqz v2, :cond_17

    const/4 v4, 0x3

    iput v4, v0, Lq4/o;->h:I

    const/4 v4, 0x0

    invoke-static {v2, v4, v0, v9, v5}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->rebuildComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_16

    return-object v1

    :cond_16
    :goto_d
    invoke-virtual {v7}, Landroid/app/Activity;->finish()V

    return-object v3

    :cond_17
    const-string v0, "honeySpaceComponentManager"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_18
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_19
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_1a
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method
