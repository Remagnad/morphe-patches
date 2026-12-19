.class public final synthetic Lq4/o0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ls2/i;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/android/homescreen/settings/SettingsFragment;

.field public final synthetic i:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;I)V
    .locals 0

    iput p3, p0, Lq4/o0;->e:I

    iput-object p1, p0, Lq4/o0;->h:Lcom/android/homescreen/settings/SettingsFragment;

    iput-object p2, p0, Lq4/o0;->i:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Landroidx/preference/Preference;Ljava/io/Serializable;)Z
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget v3, v0, Lq4/o0;->e:I

    const-wide/16 v4, 0x1

    const-wide/16 v6, 0x0

    iget-object v8, v0, Lq4/o0;->i:Ljava/lang/String;

    const/4 v9, 0x0

    const-string v10, "null cannot be cast to non-null type kotlin.Boolean"

    const-string v11, "<anonymous parameter 0>"

    iget-object v0, v0, Lq4/o0;->h:Lcom/android/homescreen/settings/SettingsFragment;

    const-string v12, "this$0"

    const/4 v15, 0x1

    packed-switch v3, :pswitch_data_0

    move/from16 v20, v15

    goto/16 :goto_1

    :pswitch_0
    sget v3, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v16

    invoke-virtual {v0}, Lcom/android/homescreen/settings/SettingsFragment;->t()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v17

    const/16 v18, 0x0

    new-instance v1, Lq4/u0;

    invoke-direct {v1, v0, v8, v2, v9}, Lq4/u0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V

    const/16 v20, 0x2

    const/16 v21, 0x0

    move-object/from16 v19, v1

    invoke-static/range {v16 .. v21}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v0}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v14, "601"

    const-string v3, "6018"

    invoke-static {v2, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    move-wide/from16 v16, v4

    goto :goto_0

    :cond_0
    move-wide/from16 v16, v6

    :goto_0
    new-array v2, v15, [Lmm/f;

    new-instance v4, Lmm/f;

    const-string v5, "Location"

    const-string v6, "2"

    invoke-direct {v4, v5, v6}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x0

    aput-object v4, v2, v5

    invoke-static {v2}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object v18

    const/16 v19, 0x10

    move-object v13, v1

    check-cast v13, Landroid/content/ContextWrapper;

    move-object v12, v0

    move/from16 v20, v15

    move-object v15, v3

    invoke-static/range {v12 .. v19}, Lcom/android/homescreen/settings/SettingsFragment;->u(Lcom/android/homescreen/settings/SettingsFragment;Landroid/content/ContextWrapper;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashMap;I)V

    return v20

    :pswitch_1
    move/from16 v20, v15

    sget v3, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, v2

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v0}, Lcom/android/homescreen/settings/SettingsFragment;->s()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getBADGE_ENABLE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v10

    invoke-virtual {v0}, Lcom/android/homescreen/settings/SettingsFragment;->t()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v11

    const/4 v12, 0x0

    new-instance v13, Lq4/x0;

    invoke-direct {v13, v0, v8, v2, v9}, Lq4/x0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V

    const/4 v14, 0x2

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return v20

    :goto_1
    sget v3, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v0, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v14, "701"

    const-string v15, "7005"

    invoke-static {v2, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v2

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_1

    move-wide/from16 v16, v4

    goto :goto_2

    :cond_1
    move-wide/from16 v16, v6

    :goto_2
    const/16 v18, 0x0

    const/16 v19, 0x30

    move-object v13, v1

    check-cast v13, Landroid/content/ContextWrapper;

    move-object v12, v0

    invoke-static/range {v12 .. v19}, Lcom/android/homescreen/settings/SettingsFragment;->u(Lcom/android/homescreen/settings/SettingsFragment;Landroid/content/ContextWrapper;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashMap;I)V

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/homescreen/settings/SettingsFragment;->t()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    const/4 v4, 0x0

    new-instance v5, Lq4/v0;

    invoke-direct {v5, v0, v8, v2, v9}, Lq4/v0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x2

    const/4 v6, 0x0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move v5, v0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return v20

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
