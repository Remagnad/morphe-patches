.class public final synthetic Lq4/p0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ls2/i;
.implements Landroidx/appcompat/widget/e2;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroidx/preference/Preference;Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, Lq4/p0;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/p0;->h:Ljava/lang/Object;

    iput-object p2, p0, Lq4/p0;->i:Ljava/lang/Object;

    iput-object p3, p0, Lq4/p0;->j:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 2
    iput p3, p0, Lq4/p0;->e:I

    iput-object p1, p0, Lq4/p0;->j:Ljava/lang/Object;

    iput-object p2, p0, Lq4/p0;->i:Ljava/lang/Object;

    iput-object p4, p0, Lq4/p0;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Landroidx/preference/Preference;Ljava/io/Serializable;)Z
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget v3, v0, Lq4/p0;->e:I

    const/4 v4, 0x0

    const-string v5, "<anonymous parameter 0>"

    const-string v6, "$preference"

    const-string v7, "this$0"

    iget-object v8, v0, Lq4/p0;->h:Ljava/lang/Object;

    iget-object v9, v0, Lq4/p0;->i:Ljava/lang/Object;

    iget-object v0, v0, Lq4/p0;->j:Ljava/lang/Object;

    const/4 v10, 0x1

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    check-cast v0, Ljava/lang/String;

    check-cast v9, Lcom/android/homescreen/settings/SettingsFragment;

    check-cast v8, Landroidx/preference/Preference;

    sget v3, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v9, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "pref_lock_screen_layout"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-string v5, "null cannot be cast to non-null type kotlin.Boolean"

    const-string v6, "pref_add_icon_to_home"

    if-eqz v3, :cond_0

    iget-object v3, v9, Lcom/android/homescreen/settings/SettingsFragment;->M:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/preference/Preference;

    if-eqz v3, :cond_0

    invoke-static {v2, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v7, v2

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    xor-int/2addr v7, v10

    invoke-virtual {v3, v7}, Landroidx/preference/Preference;->H(Z)V

    :cond_0
    check-cast v8, Landroidx/preference/SwitchPreferenceCompat;

    iget-object v3, v8, Landroidx/preference/Preference;->s:Ljava/lang/String;

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "7031"

    goto :goto_0

    :sswitch_1
    const-string v1, "pref_quick_access_finder_setting"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    const-string v1, "7045"

    goto :goto_0

    :sswitch_2
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    const-string v1, "7009"

    goto :goto_0

    :sswitch_3
    const-string v1, "pref_notification_panel_setting"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    const-string v1, "7025"

    :goto_0
    move-object v14, v1

    goto :goto_2

    :cond_5
    :goto_1
    move-object v14, v4

    :goto_2
    if-eqz v14, :cond_7

    invoke-virtual {v9}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v13, "701"

    invoke-static {v2, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v2

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_6

    const-wide/16 v5, 0x1

    goto :goto_3

    :cond_6
    const-wide/16 v5, 0x0

    :goto_3
    move-wide v15, v5

    const/16 v17, 0x0

    const/16 v18, 0x30

    move-object v12, v1

    check-cast v12, Landroid/content/ContextWrapper;

    move-object v11, v9

    invoke-static/range {v11 .. v18}, Lcom/android/homescreen/settings/SettingsFragment;->u(Lcom/android/homescreen/settings/SettingsFragment;Landroid/content/ContextWrapper;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashMap;I)V

    :cond_7
    invoke-static {v9}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v19

    invoke-virtual {v9}, Lcom/android/homescreen/settings/SettingsFragment;->t()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v20

    const/16 v21, 0x0

    new-instance v1, Lq4/y0;

    invoke-direct {v1, v9, v0, v2, v4}, Lq4/y0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V

    const/16 v23, 0x2

    const/16 v24, 0x0

    move-object/from16 v22, v1

    invoke-static/range {v19 .. v24}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return v10

    :goto_4
    check-cast v8, Landroidx/preference/Preference;

    check-cast v9, Lcom/android/homescreen/settings/SettingsFragment;

    check-cast v0, Ljava/lang/String;

    sget v3, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v8, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v9, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v9, Lcom/android/homescreen/settings/SettingsFragment;->O:[Ljava/lang/String;

    invoke-static {v1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    move-object v1, v8

    check-cast v1, Landroidx/preference/DropDownPreference;

    instance-of v5, v2, Ljava/lang/String;

    if-eqz v5, :cond_8

    move-object v5, v2

    check-cast v5, Ljava/lang/String;

    goto :goto_5

    :cond_8
    move-object v5, v4

    :goto_5
    invoke-virtual {v1, v5}, Landroidx/preference/ListPreference;->Q(Ljava/lang/CharSequence;)V

    invoke-static {v2, v3}, Lnm/j;->b1(Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, v9, Lcom/android/homescreen/settings/SettingsFragment;->P:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    array-length v3, v3

    if-eq v1, v3, :cond_9

    move-object v1, v8

    check-cast v1, Landroidx/preference/DropDownPreference;

    check-cast v8, Landroidx/preference/DropDownPreference;

    invoke-virtual {v8}, Landroidx/preference/ListPreference;->m()Ljava/lang/CharSequence;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " ( by Home Up )"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroidx/preference/ListPreference;->Q(Ljava/lang/CharSequence;)V

    :cond_9
    invoke-static {v9}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v11

    invoke-virtual {v9}, Lcom/android/homescreen/settings/SettingsFragment;->t()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v12

    const/4 v13, 0x0

    new-instance v14, Lq4/t0;

    invoke-direct {v14, v9, v0, v2, v4}, Lq4/t0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x2

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setupFolderGridMode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v9, Lcom/android/homescreen/settings/SettingsFragment;->C:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v10, 0x0

    :goto_6
    return v10

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        -0x758d49a3 -> :sswitch_3
        -0x3ca6761b -> :sswitch_2
        -0x366c717c -> :sswitch_1
        0x2e177d7 -> :sswitch_0
    .end sparse-switch
.end method

.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 8

    iget-object v0, p0, Lq4/p0;->j:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/f2;

    iget-object v1, p0, Lq4/p0;->i:Ljava/lang/Object;

    check-cast v1, Laa/g;

    iget-object p0, p0, Lq4/p0;->h:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    const-string v2, "$this_apply"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "this$0"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroidx/appcompat/widget/f2;->a()V

    iget-object v0, v1, Laa/g;->m:Ly9/b;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0, v2}, Ly9/b;->a(Z)V

    :cond_0
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const/4 v0, 0x0

    const v3, 0x7f0a039f

    const-string v4, "context.resources"

    const/high16 v5, 0x10000000

    const v6, 0x8000

    const-string v7, "this@with"

    if-ne p1, v3, :cond_4

    iget-object p1, v1, Laa/g;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    if-eqz p1, :cond_8

    invoke-static {p0, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v3, "com.honeyspace.search.ui.setting.SearchMainSettingActivity"

    invoke-virtual {v1, p0, v3}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v1, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    sget-object v3, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    move v3, v0

    goto :goto_1

    :cond_2
    :goto_0
    move v3, v2

    :goto_1
    if-nez v3, :cond_3

    invoke-virtual {v1, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->b(Landroid/content/res/Resources;)Landroid/app/ActivityOptions;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    sget-object p1, Li9/c;->e:Li9/c;

    const-string v1, "111"

    invoke-virtual {p1, v1}, Li9/c;->d(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    const-string p1, "TODO: fail to startSearchSetting"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_4

    :cond_4
    const v3, 0x7f0a03a0

    if-ne p1, v3, :cond_8

    iget-object p1, v1, Laa/g;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    if-eqz p1, :cond_8

    invoke-static {p0, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_1
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v3, "com.honeyspace.search.ui.setting.SearchLocationSettingActivity"

    invoke-virtual {v1, p0, v3}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v1, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    sget-object v3, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v6

    if-nez v6, :cond_6

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_2

    :cond_5
    move v3, v0

    goto :goto_3

    :cond_6
    :goto_2
    move v3, v2

    :goto_3
    if-nez v3, :cond_7

    invoke-virtual {v1, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->b(Landroid/content/res/Resources;)Landroid/app/ActivityOptions;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    sget-object p1, Li9/c;->e:Li9/c;

    const-string v1, "112"

    invoke-virtual {p1, v1}, Li9/c;->d(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    :catch_1
    const-string p1, "TODO: fail to startTargetSetting"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_8
    :goto_4
    return v2
.end method
