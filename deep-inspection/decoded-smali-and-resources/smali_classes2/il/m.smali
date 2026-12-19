.class public final Lil/m;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;

.field public final synthetic i:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;Lcom/honeyspace/common/utils/BnrUtils$BnrResult;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lil/m;->h:Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;

    iput-object p2, p0, Lil/m;->i:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lil/m;

    iget-object v0, p0, Lil/m;->h:Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;

    iget-object p0, p0, Lil/m;->i:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    invoke-direct {p1, v0, p0, p2}, Lil/m;-><init>(Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;Lcom/honeyspace/common/utils/BnrUtils$BnrResult;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lil/m;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lil/m;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lil/m;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lil/m;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object p1, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    iget-object v1, p0, Lil/m;->h:Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;

    iget-object v3, v1, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->j:Lmm/j;

    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v3}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v3

    invoke-virtual {p1, v3}, Lcom/honeyspace/common/utils/BnrUtils;->needToChangeSpace(Z)Z

    move-result p1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string v12, "context"

    if-eqz p1, :cond_5

    iget-object p1, p0, Lil/m;->i:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->isSecondRestore()Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p0, v1, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->j:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {p0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "OneUI"

    goto :goto_0

    :cond_2
    const-string p0, "HomeOnly"

    :goto_0
    iget-object v4, v1, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->k:Landroid/content/Context;

    if-eqz v4, :cond_4

    iget-object v5, v1, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->l:Lkotlinx/coroutines/CoroutineScope;

    const-string p1, "[Restore Complete] need mode change to : "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/16 v8, 0x8

    const/4 v9, 0x0

    move-object v3, v1

    invoke-static/range {v3 .. v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    iget-object p1, v1, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->k:Landroid/content/Context;

    if-eqz p1, :cond_3

    const-string v0, "com.honeyspace.data.prefs"

    invoke-virtual {p1, v0, v11}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "pref_current_space_name"

    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    :cond_3
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_4
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_5
    iget-object v4, v1, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->k:Landroid/content/Context;

    if-eqz v4, :cond_8

    iget-object v5, v1, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->l:Lkotlinx/coroutines/CoroutineScope;

    const-string v6, "[Restore Complete] Rebuild"

    const/4 v7, 0x0

    const/16 v8, 0x8

    const/4 v9, 0x0

    move-object v3, v1

    invoke-static/range {v3 .. v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    iget-object p1, v1, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->honeySpaceComponentManager:Lq8/g;

    if-eqz p1, :cond_7

    iput v2, p0, Lil/m;->e:I

    invoke-static {p1, v11, p0, v2, v10}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->rebuildComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_6

    return-object v0

    :cond_6
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_7
    const-string p0, "honeySpaceComponentManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_8
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10
.end method
