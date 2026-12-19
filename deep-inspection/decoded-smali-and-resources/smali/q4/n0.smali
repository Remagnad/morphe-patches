.class public final synthetic Lq4/n0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ls2/j;
.implements Ls2/i;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/android/homescreen/settings/SettingsFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/android/homescreen/settings/SettingsFragment;I)V
    .locals 0

    iput p2, p0, Lq4/n0;->e:I

    iput-object p1, p0, Lq4/n0;->h:Lcom/android/homescreen/settings/SettingsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public c(Landroidx/preference/Preference;Ljava/io/Serializable;)Z
    .locals 12

    iget v0, p0, Lq4/n0;->e:I

    const-string v1, "null cannot be cast to non-null type kotlin.Boolean"

    const-string v2, "<anonymous parameter 0>"

    iget-object p0, p0, Lq4/n0;->h:Lcom/android/homescreen/settings/SettingsFragment;

    const-string v3, "this$0"

    const/4 v11, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    sget v0, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v5, "701"

    const-string v6, "7046"

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x1

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    move-wide v7, v0

    const/4 v9, 0x0

    const/16 v10, 0x30

    move-object v4, p2

    check-cast v4, Landroid/content/ContextWrapper;

    move-object v3, p0

    invoke-static/range {v3 .. v10}, Lcom/android/homescreen/settings/SettingsFragment;->u(Lcom/android/homescreen/settings/SettingsFragment;Landroid/content/ContextWrapper;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashMap;I)V

    invoke-virtual {p0}, Lcom/android/homescreen/settings/SettingsFragment;->s()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object p0

    sget-object p2, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->INSTANCE:Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->getKEY_GLOBAL_SETTING_PORTRAIT_MODE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p2

    xor-int/2addr p1, v11

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p2, p1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    return v11

    :goto_1
    sget v0, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0}, Lcom/android/homescreen/settings/SettingsFragment;->s()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object p0

    sget-object p2, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->INSTANCE:Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->getKEY_DISCOVER_STATUS_SETTING()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p2, p1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    return v11

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public d(Landroidx/preference/Preference;)Z
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lq4/n0;->e:I

    const/4 v3, 0x0

    const-string v4, "android.intent.category.HOME"

    const-string v5, "android.intent.action.MAIN"

    const-string v6, "null cannot be cast to non-null type android.app.Activity"

    const/high16 v7, 0x4000000

    const-string v8, "it"

    iget-object v15, v0, Lq4/n0;->h:Lcom/android/homescreen/settings/SettingsFragment;

    const-string v0, "this$0"

    const/4 v13, 0x1

    packed-switch v2, :pswitch_data_0

    move v4, v13

    move-object v2, v15

    goto/16 :goto_3

    :pswitch_0
    sget v2, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-virtual {v15}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "requireContext()"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/util/PackageUtils;->startDiscoverSettingsActivity(Landroid/content/Context;)V

    return v13

    :pswitch_1
    sget v2, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v15}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v11, "701"

    const-string v12, "7010"

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    const/16 v16, 0x38

    move-object v10, v0

    check-cast v10, Landroid/content/ContextWrapper;

    move-object v9, v15

    move v6, v13

    move-wide v13, v1

    move-object v15, v3

    invoke-static/range {v9 .. v16}, Lcom/android/homescreen/settings/SettingsFragment;->u(Lcom/android/homescreen/settings/SettingsFragment;Landroid/content/ContextWrapper;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashMap;I)V

    return v6

    :pswitch_2
    move v6, v13

    sget v2, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v15}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v11, "701"

    const-string v12, "7004"

    const-wide/16 v13, 0x0

    const/4 v1, 0x0

    const/16 v16, 0x38

    move-object v10, v0

    check-cast v10, Landroid/content/ContextWrapper;

    move-object v9, v15

    move-object v2, v15

    move-object v15, v1

    invoke-static/range {v9 .. v16}, Lcom/android/homescreen/settings/SettingsFragment;->u(Lcom/android/homescreen/settings/SettingsFragment;Landroid/content/ContextWrapper;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashMap;I)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v0, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "extra_enter_apps_screen_grid"

    invoke-virtual {v0, v1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {v0, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v2, v0}, Landroidx/fragment/app/Fragment;->startActivity(Landroid/content/Intent;)V

    return v6

    :pswitch_3
    move v6, v13

    move-object v2, v15

    sget v3, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v11, "701"

    const-string v12, "7003"

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x38

    move-object v10, v0

    check-cast v10, Landroid/content/ContextWrapper;

    move-object v9, v2

    invoke-static/range {v9 .. v16}, Lcom/android/homescreen/settings/SettingsFragment;->u(Lcom/android/homescreen/settings/SettingsFragment;Landroid/content/ContextWrapper;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashMap;I)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v0, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "extra_enter_home_screen_grid"

    invoke-virtual {v0, v1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {v0, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v2, v0}, Landroidx/fragment/app/Fragment;->startActivity(Landroid/content/Intent;)V

    return v6

    :pswitch_4
    move v4, v13

    move-object v2, v15

    sget v3, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v11, "701"

    const-string v12, "7011"

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x38

    move-object v10, v0

    check-cast v10, Landroid/content/ContextWrapper;

    move-object v9, v2

    invoke-static/range {v9 .. v16}, Lcom/android/homescreen/settings/SettingsFragment;->u(Lcom/android/homescreen/settings/SettingsFragment;Landroid/content/ContextWrapper;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashMap;I)V

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v0

    invoke-static {v0, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v3

    const-class v5, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

    invoke-direct {v1, v3, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    const-string v3, "Intent(activity, CoverMa\u2026.FLAG_ACTIVITY_CLEAR_TOP)"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v3, 0x64

    invoke-virtual {v2, v0, v1, v3}, Lcom/android/homescreen/settings/SettingsFragment;->z(Landroid/app/Activity;Landroid/content/Intent;I)V

    return v4

    :pswitch_5
    move v4, v13

    move-object v2, v15

    sget v5, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v11, "701"

    const-string v12, "7026"

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x38

    move-object v10, v0

    check-cast v10, Landroid/content/ContextWrapper;

    move-object v9, v2

    invoke-static/range {v9 .. v16}, Lcom/android/homescreen/settings/SettingsFragment;->u(Lcom/android/homescreen/settings/SettingsFragment;Landroid/content/ContextWrapper;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashMap;I)V

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v0

    invoke-static {v0, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v2

    const-class v5, Lcom/android/homescreen/settings/AboutPageActivity;

    invoke-direct {v1, v2, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Landroidx/activity/i;->startActivityForResult(Landroid/content/Intent;I)V

    return v4

    :pswitch_6
    move v4, v13

    move-object v2, v15

    sget v3, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "voc://view/contactUs"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v0, v3, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v1, "packageName"

    const-string v3, "com.sec.android.app.launcher"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "appId"

    const-string v3, "lwyvkp07y7"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "appName"

    const-string v3, "TouchWiz home"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_0
    iget-object v0, v2, Lcom/android/homescreen/settings/SettingsFragment;->C:Ljava/lang/String;

    const-string v1, "resolveActivity for contactUs is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return v4

    :pswitch_7
    move v3, v13

    move-object v2, v15

    sget v6, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v11, "701"

    const-string v12, "7006"

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x38

    move-object v10, v0

    check-cast v10, Landroid/content/ContextWrapper;

    move-object v9, v2

    invoke-static/range {v9 .. v16}, Lcom/android/homescreen/settings/SettingsFragment;->u(Lcom/android/homescreen/settings/SettingsFragment;Landroid/content/ContextWrapper;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashMap;I)V

    invoke-virtual {v2}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v18

    const-string v19, "007A"

    const/16 v20, -0x1

    const-string v21, ""

    if-eqz v18, :cond_2

    iget-object v0, v2, Lcom/android/homescreen/settings/SettingsFragment;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz v0, :cond_1

    const/16 v22, 0x0

    const/16 v23, 0x10

    const/16 v24, 0x0

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v24}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V

    goto :goto_1

    :cond_1
    const-string v0, "saLogging"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_2
    :goto_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v0, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, v2, Lcom/android/homescreen/settings/SettingsFragment;->D:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {v0, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v2, v0}, Landroidx/fragment/app/Fragment;->startActivity(Landroid/content/Intent;)V

    return v3

    :pswitch_8
    move v3, v13

    move-object v2, v15

    sget v4, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.samsung.settings.APP_ICON_BADGES_SETTINGS"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v0, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v2}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v11, "701"

    const-string v12, "7007"

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x38

    move-object v10, v1

    check-cast v10, Landroid/content/ContextWrapper;

    move-object v9, v2

    invoke-static/range {v9 .. v16}, Lcom/android/homescreen/settings/SettingsFragment;->u(Lcom/android/homescreen/settings/SettingsFragment;Landroid/content/ContextWrapper;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashMap;I)V

    :try_start_0
    invoke-virtual {v2, v0}, Landroidx/fragment/app/Fragment;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    move-object v1, v0

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Unable to launch. app icon badge intent="

    invoke-static {v1, v0}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v2, Lcom/android/homescreen/settings/SettingsFragment;->C:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return v3

    :pswitch_9
    move v3, v13

    move-object v2, v15

    sget v4, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v11, "701"

    const-string v12, "7002"

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x38

    move-object v10, v0

    check-cast v10, Landroid/content/ContextWrapper;

    move-object v9, v2

    invoke-static/range {v9 .. v16}, Lcom/android/homescreen/settings/SettingsFragment;->u(Lcom/android/homescreen/settings/SettingsFragment;Landroid/content/ContextWrapper;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashMap;I)V

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v0

    invoke-static {v0, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v4

    const-class v5, Lcom/android/homescreen/settings/HomeModeChangeActivity;

    invoke-direct {v1, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    const-string v4, "Intent(activity, HomeMod\u2026.FLAG_ACTIVITY_CLEAR_TOP)"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v4, 0xa

    invoke-virtual {v2, v0, v1, v4}, Lcom/android/homescreen/settings/SettingsFragment;->z(Landroid/app/Activity;Landroid/content/Intent;I)V

    return v3

    :goto_3
    sget v5, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v0

    invoke-static {v0, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroid/content/Intent;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v5

    const-class v6, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;

    invoke-direct {v1, v5, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    const-string v5, "Intent(activity, MinusOn\u2026.FLAG_ACTIVITY_CLEAR_TOP)"

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1, v3}, Lcom/android/homescreen/settings/SettingsFragment;->z(Landroid/app/Activity;Landroid/content/Intent;I)V

    return v4

    :pswitch_data_0
    .packed-switch 0x0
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
