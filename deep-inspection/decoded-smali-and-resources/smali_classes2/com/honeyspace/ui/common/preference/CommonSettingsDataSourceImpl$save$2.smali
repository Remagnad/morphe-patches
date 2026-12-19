.class final Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->save(Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$save$2"
    f = "CommonSettingsDataSourceImpl.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $key:Ljava/lang/String;

.field final synthetic $value:Z

.field synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    iput-object p2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$key:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;

    iget-object v1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    iget-object v2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$key:Ljava/lang/String;

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-direct {v0, v1, v2, p0, p2}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->L$0:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Lj1/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lj1/a;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Lj1/a;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->invoke(Lj1/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->label:I

    if-nez v0, :cond_f

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lj1/a;

    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    iget-object v1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$key:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[save] preference "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$key:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v2, "pref_media_page_enabled"

    const-string v3, "pref_app_icon_badges"

    const-string v4, "pref_add_icon_to_home"

    const-string v5, "pref_cover_main_sync"

    const-string v6, "pref_quick_access_finder_setting"

    const-string v7, "pref_lock_screen_layout"

    const-string v8, "pref_notification_panel_setting"

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$get_mediaPage$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_0

    :sswitch_1
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$get_badgeType$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    iget-boolean v9, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {v1, v9}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$toBadgeType(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Z)Lcom/honeyspace/sdk/source/BadgeType;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_0

    :sswitch_2
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_0

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$get_addNewAppAutomatic$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :sswitch_3
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$get_coverMainSync$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    iget-boolean v1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :sswitch_4
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$get_quickAccessFinder$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :sswitch_5
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$get_workspaceLock$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :sswitch_6
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_0

    :cond_7
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    invoke-static {v0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$get_showNotificationPanel$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$key:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_1

    goto/16 :goto_1

    :sswitch_7
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto/16 :goto_1

    :cond_8
    invoke-static {}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$getMEDIA_PAGE$cp()Lj1/d;

    move-result-object v0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    goto/16 :goto_2

    :sswitch_8
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto/16 :goto_1

    :cond_9
    invoke-static {}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$getAPP_ICON_BADGES$cp()Lj1/d;

    move-result-object v0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    goto/16 :goto_2

    :sswitch_9
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_1

    :cond_a
    invoke-static {}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$getADD_ICON_TO_HOME$cp()Lj1/d;

    move-result-object v0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    goto/16 :goto_2

    :sswitch_a
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_1

    :cond_b
    invoke-static {}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$getCOVER_MAIN_SYNC$cp()Lj1/d;

    move-result-object v0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    goto :goto_2

    :sswitch_b
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_1

    :cond_c
    invoke-static {}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$getQUICK_ACCESS_FINDER$cp()Lj1/d;

    move-result-object v0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    goto :goto_2

    :sswitch_c
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_1

    :cond_d
    invoke-static {}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$getLOCK_SCREEN_LAYOUT$cp()Lj1/d;

    move-result-object v0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    goto :goto_2

    :sswitch_d
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_1

    :cond_e
    invoke-static {}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->access$getNOTIFICATION_PANEL_SETTING$cp()Lj1/d;

    move-result-object v0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$value:Z

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    goto :goto_2

    :goto_1
    iget-object p1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;->$key:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[save boolean value] not support key : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x758d49a3 -> :sswitch_6
        -0x3ca6761b -> :sswitch_5
        -0x366c717c -> :sswitch_4
        -0x1e52df43 -> :sswitch_3
        0x2e177d7 -> :sswitch_2
        0x2948507c -> :sswitch_1
        0x449e35a8 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x758d49a3 -> :sswitch_d
        -0x3ca6761b -> :sswitch_c
        -0x366c717c -> :sswitch_b
        -0x1e52df43 -> :sswitch_a
        0x2e177d7 -> :sswitch_9
        0x2948507c -> :sswitch_8
        0x449e35a8 -> :sswitch_7
    .end sparse-switch
.end method
