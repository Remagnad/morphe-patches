.class public final Lil/l;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Landroid/content/Context;

.field public final synthetic h:Landroid/content/Intent;

.field public final synthetic i:Ljava/lang/String;

.field public final synthetic j:Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lil/l;->e:Landroid/content/Context;

    iput-object p2, p0, Lil/l;->h:Landroid/content/Intent;

    iput-object p3, p0, Lil/l;->i:Ljava/lang/String;

    iput-object p4, p0, Lil/l;->j:Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lil/l;

    iget-object v1, p0, Lil/l;->e:Landroid/content/Context;

    iget-object v2, p0, Lil/l;->h:Landroid/content/Intent;

    iget-object v3, p0, Lil/l;->i:Ljava/lang/String;

    iget-object v4, p0, Lil/l;->j:Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lil/l;-><init>(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lil/l;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lil/l;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lil/l;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v1, Lj8/d1;

    iget-object v2, v0, Lil/l;->e:Landroid/content/Context;

    invoke-direct {v1, v2}, Lj8/d1;-><init>(Landroid/content/Context;)V

    iget-object v2, v0, Lil/l;->i:Ljava/lang/String;

    const-string v3, "it"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, Lil/l;->j:Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;

    iget-object v4, v3, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->m:Lil/n;

    iget-object v3, v3, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->j:Lmm/j;

    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v5, v0, Lil/l;->h:Landroid/content/Intent;

    const-string v0, "intent"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "completeListener"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceInfo"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, v1, Lj8/d1;->z:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v3, "com.samsung.knox.securefolder.REQUEST_RESTORE_HOMESCREEN_LAYOUT"

    const-string v6, "com.sec.android.intent.action.REQUEST_BACKUP_HOMELAYOUT"

    const-string v7, "com.sec.android.intent.action.REQUEST_RESTORE_HOMELAYOUT"

    const-string v8, "com.samsung.knox.securefolder.REQUEST_BACKUP_HOMESCREEN_LAYOUT"

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lmm/f;

    sget-object v9, Lcom/honeyspace/common/utils/BnrUtils$Action;->RESTORE:Lcom/honeyspace/common/utils/BnrUtils$Action;

    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {v0, v9, v10}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    :sswitch_1
    const-string v0, "com.samsung.android.intent.action.SMART_SWITCH_RESTORE_START"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Lmm/f;

    sget-object v9, Lcom/honeyspace/common/utils/BnrUtils$Action;->BNR_START:Lcom/honeyspace/common/utils/BnrUtils$Action;

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v9, v10}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    :sswitch_2
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    new-instance v0, Lmm/f;

    sget-object v9, Lcom/honeyspace/common/utils/BnrUtils$Action;->BACKUP:Lcom/honeyspace/common/utils/BnrUtils$Action;

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v9, v10}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    :sswitch_3
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    new-instance v0, Lmm/f;

    sget-object v9, Lcom/honeyspace/common/utils/BnrUtils$Action;->RESTORE:Lcom/honeyspace/common/utils/BnrUtils$Action;

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v9, v10}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    :sswitch_4
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    new-instance v0, Lmm/f;

    sget-object v9, Lcom/honeyspace/common/utils/BnrUtils$Action;->BACKUP:Lcom/honeyspace/common/utils/BnrUtils$Action;

    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {v0, v9, v10}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    :goto_0
    new-instance v0, Lmm/f;

    sget-object v9, Lcom/honeyspace/common/utils/BnrUtils$Action;->NO_ACTION:Lcom/honeyspace/common/utils/BnrUtils$Action;

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v9, v10}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_1
    iput-object v0, v1, Lj8/d1;->s:Lmm/f;

    sget-object v9, Lcom/honeyspace/common/utils/BnrUtils$Action;->BNR_START:Lcom/honeyspace/common/utils/BnrUtils$Action;

    iget-object v15, v1, Lj8/d1;->e:Landroid/content/Context;

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    if-ne v0, v9, :cond_5

    sget-object v0, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v0, v15}, Lcom/honeyspace/common/utils/BnrUtils;->setSmartSwitchStartKey(Landroid/content/Context;)V

    iget-object v2, v1, Lj8/d1;->e:Landroid/content/Context;

    iget-object v3, v1, Lj8/d1;->r:Lkotlinx/coroutines/CoroutineScope;

    const-string v4, "set smart switch restore started"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v0, v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move v5, v6

    move-object v6, v7

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    goto/16 :goto_14

    :cond_5
    sget-object v9, Lcom/honeyspace/common/utils/BnrUtils$Action;->NO_ACTION:Lcom/honeyspace/common/utils/BnrUtils$Action;

    if-ne v0, v9, :cond_6

    goto/16 :goto_14

    :cond_6
    const-string v0, "debug_launcher"

    const/4 v9, 0x0

    invoke-virtual {v5, v0, v9}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v1, Lj8/d1;->l:Z

    iget-object v0, v1, Lj8/d1;->s:Lmm/f;

    const-string v10, "neededAction"

    if-eqz v0, :cond_2b

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/common/utils/BnrUtils$Action;

    iget-object v11, v1, Lj8/d1;->m:Lj8/g0;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v12, "request"

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v12, Lj8/f0;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v12, v0

    const/4 v12, 0x1

    if-ne v0, v12, :cond_7

    sget-object v0, Lj8/g0;->e:[Ljava/lang/String;

    goto :goto_2

    :cond_7
    new-array v0, v9, [Ljava/lang/String;

    :goto_2
    iget-boolean v9, v1, Lj8/d1;->l:Z

    const-string v12, "SOURCE"

    const-string v13, "EXPORT_SESSION_TIME"

    const-string v14, "context"

    if-nez v9, :cond_10

    invoke-static {v15, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v9, v0

    if-nez v9, :cond_8

    const/4 v9, 0x1

    goto :goto_3

    :cond_8
    const/4 v9, 0x0

    :goto_3
    if-eqz v9, :cond_9

    const-string v0, "hasSelfPermission : no permissions to check."

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_6

    :cond_9
    array-length v9, v0

    const/4 v11, 0x0

    :goto_4
    if-ge v11, v9, :cond_c

    move/from16 v16, v9

    aget-object v9, v0, v11

    invoke-static {v15, v9}, Ln0/g;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v9

    if-eqz v9, :cond_a

    const/4 v9, 0x1

    goto :goto_5

    :cond_a
    const/4 v9, 0x0

    :goto_5
    if-eqz v9, :cond_b

    const/4 v0, 0x0

    goto :goto_7

    :cond_b
    add-int/lit8 v11, v11, 0x1

    move/from16 v9, v16

    goto :goto_4

    :cond_c
    :goto_6
    const/4 v0, 0x1

    :goto_7
    if-nez v0, :cond_10

    const-string v0, "Has no permission for SmartSwitch"

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1

    goto :goto_9

    :sswitch_5
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_9

    :sswitch_6
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_9

    :sswitch_7
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_9

    :cond_d
    const/4 v0, 0x0

    goto :goto_8

    :sswitch_8
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_9

    :cond_e
    const/4 v0, 0x1

    :goto_8
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "RESULT"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "ERR_CODE"

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "REQ_SIZE"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v5, v12}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v12, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v0, :cond_f

    invoke-virtual {v5, v13}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v13, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_f
    invoke-virtual {v15, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto/16 :goto_14

    :goto_9
    const-string v0, "This action is not working : "

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_14

    :cond_10
    iget-boolean v0, v1, Lj8/d1;->l:Z

    if-nez v0, :cond_11

    const-string v0, "SESSION_KEY"

    invoke-virtual {v5, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lj8/d1;->t:Ljava/lang/String;

    invoke-virtual {v5, v13}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lj8/d1;->u:Ljava/lang/String;

    invoke-virtual {v5, v12}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lj8/d1;->v:Ljava/lang/String;

    const-string v0, "SECURITY_LEVEL"

    const/4 v2, 0x0

    invoke-virtual {v5, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, v1, Lj8/d1;->x:I

    const-string v0, "DEBUG_LEVEL"

    invoke-virtual {v5, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    const-string v0, "SAVE_PATH_URIS"

    invoke-virtual {v5, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type java.util.ArrayList<kotlin.String>{ kotlin.collections.TypeAliasesKt.ArrayList<kotlin.String> }"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v1, Lj8/d1;->w:Ljava/util/List;

    :cond_11
    iget-object v0, v1, Lj8/d1;->u:Ljava/lang/String;

    iget-object v2, v1, Lj8/d1;->v:Ljava/lang/String;

    iget v3, v1, Lj8/d1;->x:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "path:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lj8/d1;->q:Ljava/lang/String;

    const-string v8, ", sessionTime:"

    const-string v9, ", source:"

    invoke-static {v6, v7, v8, v0, v9}, Landroid/support/v4/media/e;->A(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", securityLevel:"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v0, v5}, Lcom/honeyspace/common/utils/BnrUtils;->setRestoreTargetScreen(Landroid/content/Intent;)V

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/BnrUtils;->isFoldableToBarCoverRestore()Z

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "is foldable to bar front restore : "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, v15, v5}, Lcom/honeyspace/common/utils/BnrUtils;->setRestoreState(Landroid/content/Context;Landroid/content/Intent;)V

    invoke-virtual {v0, v5}, Lcom/honeyspace/common/utils/BnrUtils;->setRestoreHomeup(Landroid/content/Intent;)V

    invoke-virtual {v0, v15, v5}, Lcom/honeyspace/common/utils/BnrUtils;->setKeepDummyList(Landroid/content/Context;Landroid/content/Intent;)V

    iget-object v2, v1, Lj8/d1;->s:Lmm/f;

    if-eqz v2, :cond_2a

    iget-object v2, v2, Lmm/f;->e:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/common/utils/BnrUtils$Action;

    sget-object v3, Lj8/b1;->a:[I

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v2, v3, v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_26

    const/4 v3, 0x2

    if-eq v2, v3, :cond_12

    goto/16 :goto_14

    :cond_12
    invoke-virtual {v0, v15}, Lcom/honeyspace/common/utils/BnrUtils;->isSecondRestore(Landroid/content/Context;)Z

    move-result v2

    const-string v6, ", errorCode : "

    const-string v8, "com.wssnps.permission.COM_WSSNPS"

    if-eqz v2, :cond_15

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/BnrUtils;->onPrepared()V

    invoke-static {v15, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x8

    const/16 v23, 0x0

    move-object/from16 v16, v0

    invoke-direct/range {v16 .. v23}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;-><init>(IIJZILkotlin/jvm/internal/f;)V

    new-instance v2, Landroid/util/SparseBooleanArray;

    invoke-direct {v2, v3}, Landroid/util/SparseBooleanArray;-><init>(I)V

    new-instance v2, Lj8/m0;

    invoke-direct {v2, v15}, Lj8/m0;-><init>(Landroid/content/Context;)V

    sget-object v3, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v2, v3}, Lj8/m0;->b(Lcom/honeyspace/sdk/database/field/DisplayType;)V

    sget-object v3, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v3

    if-eqz v3, :cond_13

    sget-object v3, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v2, v3}, Lj8/m0;->b(Lcom/honeyspace/sdk/database/field/DisplayType;)V

    :cond_13
    iget-object v2, v2, Lj8/m0;->h:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {v3}, Lf3/d0;->d()V

    goto :goto_a

    :cond_14
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setSecondRestore(Z)V

    const/4 v2, 0x0

    invoke-virtual {v4, v0, v2}, Lil/n;->a(Lcom/honeyspace/common/utils/BnrUtils$BnrResult;Z)V

    invoke-virtual {v1, v0, v2, v2}, Lj8/d1;->b(Lcom/honeyspace/common/utils/BnrUtils$BnrResult;ZZ)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v15, v2, v8}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getResult()I

    move-result v2

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getErrorCode()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "2nd restoreComplete result : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v0, v15}, Lcom/honeyspace/common/utils/BnrUtils;->secondRestoreCompleted(Landroid/content/Context;)V

    goto/16 :goto_14

    :cond_15
    iget-object v2, v1, Lj8/d1;->s:Lmm/f;

    if-eqz v2, :cond_25

    iget-object v2, v2, Lmm/f;->h:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/BnrUtils;->onPrepared()V

    iget-boolean v0, v1, Lj8/d1;->l:Z

    iget-object v9, v1, Lj8/d1;->o:Lj8/f1;

    if-nez v0, :cond_18

    iget-object v0, v1, Lj8/d1;->w:Ljava/util/List;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "restore pathUris : "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v1, Lj8/d1;->w:Ljava/util/List;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lj8/f1;->d(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v0, v3, :cond_16

    goto :goto_b

    :cond_16
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v10}, Lj8/f1;->c(Ljava/io/File;)V

    :try_start_0
    iget-object v0, v1, Lj8/d1;->p:Lw8/h0;

    invoke-virtual {v0, v5, v10}, Lw8/h0;->i(Landroid/content/Intent;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    goto :goto_c

    :catch_0
    move-exception v0

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Fail to copy restored file to ["

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, "], intent["

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "], "

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_b
    const/4 v0, 0x0

    :goto_c
    if-eqz v0, :cond_17

    goto :goto_d

    :cond_17
    const/4 v0, 0x0

    goto :goto_e

    :cond_18
    :goto_d
    const/4 v0, 0x1

    :goto_e
    new-instance v5, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    const/16 v17, 0x1

    const/16 v18, 0x6

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x8

    const/16 v23, 0x0

    move-object/from16 v16, v5

    invoke-direct/range {v16 .. v23}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;-><init>(IIJZILkotlin/jvm/internal/f;)V

    const/4 v10, 0x3

    const-string v14, "path"

    if-eqz v0, :cond_1b

    new-instance v0, Lj8/i0;

    invoke-direct {v0, v15}, Lj8/i0;-><init>(Landroid/content/Context;)V

    const/16 v17, 0x0

    invoke-static {v7, v14}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, v1, Lj8/d1;->v:Ljava/lang/String;

    sget-object v11, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v11}, Lcom/honeyspace/common/utils/BnrUtils;->isFoldableToBarCoverRestore()Z

    move-result v20

    new-instance v12, Lj8/c1;

    const/4 v13, 0x1

    invoke-direct {v12, v1, v13}, Lj8/c1;-><init>(Lj8/d1;I)V

    const/16 v22, 0x1

    move-object/from16 v16, v0

    move-object/from16 v18, v7

    move-object/from16 v19, v5

    move-object/from16 v21, v12

    invoke-static/range {v16 .. v22}, Lj8/i0;->a(Lj8/i0;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;Ljava/lang/String;ZLum/c;I)Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    move-result-object v5

    sget-object v12, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v12}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v12

    if-eqz v12, :cond_19

    sget-object v17, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v5, v1, Lj8/d1;->v:Ljava/lang/String;

    const/16 v20, 0x0

    new-instance v11, Lj8/c1;

    invoke-direct {v11, v1, v3}, Lj8/c1;-><init>(Lj8/d1;I)V

    const/16 v22, 0x8

    move-object/from16 v16, v0

    move-object/from16 v18, v7

    move-object/from16 v19, v5

    move-object/from16 v21, v11

    invoke-static/range {v16 .. v22}, Lj8/i0;->a(Lj8/i0;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;Ljava/lang/String;ZLum/c;I)Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    move-result-object v0

    goto :goto_f

    :cond_19
    invoke-virtual {v11}, Lcom/honeyspace/common/utils/BnrUtils;->isFoldableToBarCoverRestore()Z

    move-result v3

    if-eqz v3, :cond_1a

    sget-object v17, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v3, v1, Lj8/d1;->v:Ljava/lang/String;

    const/16 v20, 0x0

    new-instance v5, Lj8/c1;

    invoke-direct {v5, v1, v10}, Lj8/c1;-><init>(Lj8/d1;I)V

    const/16 v22, 0x8

    move-object/from16 v16, v0

    move-object/from16 v18, v7

    move-object/from16 v19, v3

    move-object/from16 v21, v5

    invoke-static/range {v16 .. v22}, Lj8/i0;->a(Lj8/i0;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;Ljava/lang/String;ZLum/c;I)Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    move-result-object v0

    :goto_f
    move-object v5, v0

    :cond_1a
    new-instance v0, Lj8/e0;

    invoke-direct {v0, v15}, Lj8/e0;-><init>(Landroid/content/Context;)V

    iget-object v0, v0, Lj8/e0;->j:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {v3}, Lf3/d0;->d()V

    goto :goto_10

    :cond_1b
    const-string v0, "com.honeyspace.data.prefs"

    const/4 v3, 0x0

    invoke-virtual {v15, v0, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v11, "restored_from_ios"

    invoke-interface {v0, v11, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1c

    move-object v3, v14

    move-object v11, v15

    goto/16 :goto_12

    :cond_1c
    iget-object v0, v1, Lj8/d1;->z:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v0

    invoke-virtual {v1}, Lj8/d1;->e()Lcom/honeyspace/common/log/SALogging;

    move-result-object v3

    const-string v12, "0025"

    if-eqz v0, :cond_1d

    const/4 v10, 0x4

    :cond_1d
    move v13, v10

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x18

    const/16 v19, 0x0

    move-object v10, v3

    move-object v11, v15

    move-object v3, v14

    move-object/from16 v14, v16

    move-object/from16 v24, v15

    move/from16 v15, v17

    move/from16 v16, v18

    move-object/from16 v17, v19

    invoke-static/range {v10 .. v17}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    sget-object v10, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    move-object/from16 v11, v24

    invoke-virtual {v1, v0, v11, v10}, Lj8/d1;->g(ZLandroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    sget-object v12, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v12}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v13

    if-eqz v13, :cond_1e

    sget-object v13, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v1, v0, v11, v13}, Lj8/d1;->g(ZLandroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    :cond_1e
    if-eqz v0, :cond_1f

    goto :goto_12

    :cond_1f
    invoke-virtual {v1, v11, v10}, Lj8/d1;->f(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    invoke-virtual {v12}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_20

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v1, v11, v0}, Lj8/d1;->f(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    :cond_20
    iget-object v0, v1, Lj8/d1;->k:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {v10}, Lf3/d0;->d()V

    goto :goto_11

    :cond_21
    :goto_12
    invoke-virtual {v5}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getResult()I

    move-result v0

    if-nez v0, :cond_22

    const-string v0, "com.sec.android.app.launcher.prefs.TrueSingleSKU"

    const/4 v10, 0x0

    invoke-virtual {v11, v0, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v12, "backup_restore_result"

    const/4 v13, 0x1

    invoke-interface {v0, v12, v13}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_13

    :cond_22
    const/4 v10, 0x0

    :goto_13
    invoke-virtual {v4, v5, v10}, Lil/n;->a(Lcom/honeyspace/common/utils/BnrUtils$BnrResult;Z)V

    invoke-virtual {v1, v5, v10, v2}, Lj8/d1;->b(Lcom/honeyspace/common/utils/BnrUtils$BnrResult;ZZ)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v11, v0, v8}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    iget-boolean v0, v1, Lj8/d1;->l:Z

    if-nez v0, :cond_23

    invoke-static {v7, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Lj8/f1;->b(Ljava/lang/String;)V

    :cond_23
    invoke-virtual {v5}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getResult()I

    move-result v0

    invoke-virtual {v5}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getErrorCode()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "restoreComplete result : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/BnrUtils;->onCompleted()V

    goto :goto_14

    :cond_24
    const-string v0, "honeySpaceInfo"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_25
    const/4 v0, 0x0

    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_26
    iget-object v0, v1, Lj8/d1;->s:Lmm/f;

    if-eqz v0, :cond_29

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v1, v0, v5, v2}, Lj8/d1;->a(ZLandroid/content/Intent;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_28

    iget-object v0, v1, Lj8/d1;->s:Lmm/f;

    if-eqz v0, :cond_27

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v1, v0, v5, v2}, Lj8/d1;->a(ZLandroid/content/Intent;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    goto :goto_14

    :cond_27
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_28
    :goto_14
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0

    :cond_29
    const/4 v0, 0x0

    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2a
    const/4 v0, 0x0

    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2b
    const/4 v0, 0x0

    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :sswitch_data_0
    .sparse-switch
        -0x5d702447 -> :sswitch_4
        -0x57c70627 -> :sswitch_3
        0x44e38ce7 -> :sswitch_2
        0x49707e02 -> :sswitch_1
        0x738eee35 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x5d702447 -> :sswitch_8
        -0x57c70627 -> :sswitch_7
        0x44e38ce7 -> :sswitch_6
        0x738eee35 -> :sswitch_5
    .end sparse-switch
.end method
