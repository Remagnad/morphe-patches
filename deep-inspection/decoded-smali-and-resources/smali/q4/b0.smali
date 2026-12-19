.class public final synthetic Lq4/b0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/appcompat/widget/x3;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroidx/appcompat/app/a;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/app/a;I)V
    .locals 0

    iput p2, p0, Lq4/b0;->a:I

    iput-object p1, p0, Lq4/b0;->b:Landroidx/appcompat/app/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 20

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget v2, v0, Lq4/b0;->a:I

    const/4 v3, 0x1

    iget-object v0, v0, Lq4/b0;->b:Landroidx/appcompat/app/a;

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast v0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;

    sget v2, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->u:I

    const-string v2, "this$0"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v4

    iget-object v5, v0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    if-eqz v5, :cond_2

    const/4 v6, 0x0

    new-instance v7, Lq4/d0;

    invoke-direct {v7, v0, v1, v2}, Lq4/d0;-><init>(Lcom/android/homescreen/settings/MinusOnePageSettingActivity;ZLkotlin/coroutines/Continuation;)V

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v0, v1}, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->k(Z)V

    iget-object v10, v0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz v10, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v11

    const-string v0, "applicationContext"

    invoke-static {v11, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v12, "601"

    const-string v13, "6018"

    if-eqz v1, :cond_0

    const-wide/16 v0, 0x1

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    move-wide v14, v0

    const/16 v16, 0x0

    new-array v0, v3, [Lmm/f;

    new-instance v1, Lmm/f;

    const-string v2, "Location"

    const-string v3, "2"

    invoke-direct {v1, v2, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {v0}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object v17

    const/16 v18, 0x10

    const/16 v19, 0x0

    invoke-static/range {v10 .. v19}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :cond_1
    const-string v0, "saLogging"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    const-string v0, "ioDispatcher"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :goto_1
    check-cast v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgeScreenSettingsMain;

    sget v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgeScreenSettingsMain;->n:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v1, :cond_3

    const/16 v2, 0x12c

    goto :goto_2

    :cond_3
    const/16 v2, 0x64

    :goto_2
    iget-object v4, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgeScreenSettingsMain;->k:Ly0/g;

    invoke-virtual {v4, v3}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v4, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgeScreenSettingsMain;->k:Ly0/g;

    invoke-static/range {p1 .. p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    int-to-long v5, v2

    invoke-virtual {v4, v3, v5, v6}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v1, :cond_4

    const-string v3, "1"

    goto :goto_3

    :cond_4
    const-string v3, "0"

    :goto_3
    const-string v4, "EG_101"

    const-string v5, "EG_1002"

    invoke-static {v2, v4, v5, v3}, Lgi/k;->Q(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgeScreenSettingsMain;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;

    iput-boolean v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->D:Z

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->p()V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->A:Landroidx/preference/Preference;

    if-nez v1, :cond_5

    goto :goto_4

    :cond_5
    iget-boolean v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->D:Z

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->H(Z)V

    :goto_4
    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->q()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
