.class public final Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;
.super Lcom/honeyspace/search/ui/setting/Hilt_SettingsPreferenceFragment;
.source "SourceFile"

# interfaces
.implements Ls2/j;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# static fields
.field public static final synthetic F:I


# instance fields
.field public final C:Ljava/lang/String;

.field public D:Landroidx/preference/Preference;

.field public E:I

.field public historyManager:Lf9/y;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public runeStoneManager:Lf9/u0;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public searchableManager:Lf9/p1;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public sharedPreferenceManager:Lf9/t0;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Lcom/honeyspace/search/ui/setting/Hilt_SettingsPreferenceFragment;-><init>()V

    const-string v0, "SettingsPreferenceFragment"

    iput-object v0, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->C:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final d(Landroidx/preference/Preference;)Z
    .locals 6

    const-string v0, "preference"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Landroidx/preference/Preference;->s:Ljava/lang/String;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0xee62f97

    iget-object v2, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->C:Ljava/lang/String;

    const-string v3, "packageName"

    if-eq v0, v1, :cond_6

    const v1, 0x26354d4f

    if-eq v0, v1, :cond_4

    const v1, 0x6d90b0fd

    if-eq v0, v1, :cond_0

    goto/16 :goto_3

    :cond_0
    const-string v0, "key_contact_us"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/Hilt_SettingsPreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/content/ContextWrapper;

    invoke-static {p1}, Lqh/a;->y(Landroid/content/ContextWrapper;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_3

    :cond_2
    new-instance p1, Landroid/content/Intent;

    const-string v0, "voc://view/contactUs"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v0, "com.samsung.android.app.galaxyfinder"

    invoke-virtual {p1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "appId"

    const-string v1, "8qlx97lj1g"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "appName"

    const-string v1, "S Finder"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "feedbackType"

    const-string v1, "ask"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_3
    const-string p0, "resolveActivity for contactUs is null"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    sget-object p0, Li9/c;->e:Li9/c;

    const-string p1, "113"

    invoke-virtual {p0, p1}, Li9/c;->d(Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    const-string v0, "key_privacy_notice"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_3

    :cond_5
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v0

    const-class v1, Lcom/honeyspace/search/ui/honeypot/presentation/privacy/SearchPrivacyPolicyDetailsActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    :cond_6
    const-string v0, "key_customization_service"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_3

    :cond_7
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.samsung.android.rubin.CS_SETTINGS"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget v0, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->E:I

    const/4 v1, 0x3

    const/4 v4, 0x2

    const-string v5, "targetPage"

    if-eq v0, v1, :cond_9

    if-ne v0, v4, :cond_8

    goto :goto_1

    :cond_8
    const/4 v0, 0x1

    invoke-virtual {p1, v5, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_2

    :cond_9
    :goto_1
    invoke-virtual {p1, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :goto_2
    const-string v0, "uiPackageName"

    const-string v1, "com.sec.android.app.launcher"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :try_start_0
    sget-object v0, Li9/c;->e:Li9/c;

    const-string v1, "512"

    invoke-virtual {v0, v1}, Li9/c;->d(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "activity not found : intent = "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_a
    :goto_3
    const/4 p0, 0x0

    return p0
.end method

.method public final l(Ljava/lang/String;)V
    .locals 6

    const v0, 0x7f160028

    invoke-virtual {p0, v0, p1}, Landroidx/preference/PreferenceFragmentCompat;->n(ILjava/lang/String;)V

    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v0, "key_show_suggested_apps"

    invoke-virtual {p1, v0}, Ls2/z;->a(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object v0

    invoke-virtual {v0}, Lf9/t0;->f()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/preference/TwoStatePreference;->X(Z)V

    new-instance v0, Lca/x;

    const/4 v1, 0x5

    invoke-direct {v0, p0, v1}, Lca/x;-><init>(Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;I)V

    iput-object v0, p1, Landroidx/preference/Preference;->k:Ls2/i;

    :cond_0
    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v0, "key_show_search_suggestion"

    invoke-virtual {p1, v0}, Ls2/z;->a(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    const/4 v0, 0x2

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object v1

    invoke-virtual {v1}, Lf9/t0;->d()Z

    move-result v1

    invoke-virtual {p1, v1}, Landroidx/preference/TwoStatePreference;->X(Z)V

    new-instance v1, Lca/x;

    invoke-direct {v1, p0, v0}, Lca/x;-><init>(Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;I)V

    iput-object v1, p1, Landroidx/preference/Preference;->k:Ls2/i;

    :cond_1
    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v1, "key_show_suggested_settings"

    invoke-virtual {p1, v1}, Ls2/z;->a(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object v1

    invoke-virtual {v1}, Lf9/t0;->e()Z

    move-result v1

    invoke-virtual {p1, v1}, Landroidx/preference/TwoStatePreference;->X(Z)V

    new-instance v1, Lca/x;

    const/4 v2, 0x6

    invoke-direct {v1, p0, v2}, Lca/x;-><init>(Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;I)V

    iput-object v1, p1, Landroidx/preference/Preference;->k:Ls2/i;

    :cond_2
    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v1, "key_show_app_options_searches"

    invoke-virtual {p1, v1}, Ls2/z;->a(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object v1

    invoke-virtual {v1}, Lf9/t0;->a()Z

    move-result v1

    invoke-virtual {p1, v1}, Landroidx/preference/TwoStatePreference;->X(Z)V

    new-instance v1, Lca/x;

    const/4 v2, 0x4

    invoke-direct {v1, p0, v2}, Lca/x;-><init>(Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;I)V

    iput-object v1, p1, Landroidx/preference/Preference;->k:Ls2/i;

    :cond_3
    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v1, "key_show_downloads_screenshots"

    invoke-virtual {p1, v1}, Ls2/z;->a(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    const/4 v1, 0x1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object v2

    invoke-virtual {v2}, Lf9/t0;->b()Z

    move-result v2

    invoke-virtual {p1, v2}, Landroidx/preference/TwoStatePreference;->X(Z)V

    new-instance v2, Lca/x;

    invoke-direct {v2, p0, v1}, Lca/x;-><init>(Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;I)V

    iput-object v2, p1, Landroidx/preference/Preference;->k:Ls2/i;

    :cond_4
    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v2, "key_show_search_history"

    invoke-virtual {p1, v2}, Ls2/z;->a(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    const/4 v2, 0x0

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object v3

    invoke-virtual {v3}, Lf9/t0;->c()Z

    move-result v3

    invoke-virtual {p1, v3}, Landroidx/preference/TwoStatePreference;->X(Z)V

    new-instance v3, Lca/x;

    invoke-direct {v3, p0, v2}, Lca/x;-><init>(Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;I)V

    iput-object v3, p1, Landroidx/preference/Preference;->k:Ls2/i;

    :cond_5
    invoke-static {}, Lf9/o;->a()Z

    move-result p1

    const-string v3, "pref_default"

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v4, "key_show_hot_words"

    invoke-virtual {p1, v4}, Ls2/z;->a(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    if-eqz p1, :cond_7

    invoke-virtual {p1, v1}, Landroidx/preference/Preference;->T(Z)V

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object v4

    iget-object v4, v4, Lf9/t0;->a:Landroid/content/Context;

    invoke-virtual {v4, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "show_hot_words"

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {p1, v4}, Landroidx/preference/TwoStatePreference;->X(Z)V

    new-instance v4, Lca/x;

    const/4 v5, 0x7

    invoke-direct {v4, p0, v5}, Lca/x;-><init>(Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;I)V

    iput-object v4, p1, Landroidx/preference/Preference;->k:Ls2/i;

    :cond_7
    :goto_0
    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v4, "key_show_hidden_apps"

    invoke-virtual {p1, v4}, Ls2/z;->a(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    if-eqz p1, :cond_8

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->q()Lf9/t0;

    move-result-object v4

    iget-object v4, v4, Lf9/t0;->a:Landroid/content/Context;

    invoke-virtual {v4, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "show_hidden_apps"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {p1, v2}, Landroidx/preference/TwoStatePreference;->X(Z)V

    new-instance v2, Lca/x;

    const/4 v3, 0x3

    invoke-direct {v2, p0, v3}, Lca/x;-><init>(Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;I)V

    iput-object v2, p1, Landroidx/preference/Preference;->k:Ls2/i;

    :cond_8
    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v2, "key_reset_settings"

    invoke-virtual {p1, v2}, Ls2/z;->a(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    if-eqz p1, :cond_9

    new-instance v2, Lx4/i;

    invoke-direct {v2, p0, v0}, Lx4/i;-><init>(Landroidx/preference/PreferenceFragmentCompat;I)V

    iput-object v2, p1, Landroidx/preference/Preference;->l:Ls2/j;

    :cond_9
    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v0, "key_customization_service"

    invoke-virtual {p1, v0}, Ls2/z;->a(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_b

    iget-object v2, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->runeStoneManager:Lf9/u0;

    if-eqz v2, :cond_a

    sget-object v0, Lcom/samsung/android/rubin/sdk/RunestoneSDK;->INSTANCE:Lcom/samsung/android/rubin/sdk/RunestoneSDK;

    iget-object v2, v2, Lf9/u0;->e:Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/samsung/android/rubin/sdk/RunestoneSDK;->isRunestonePackageAvailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p1, v1}, Landroidx/preference/Preference;->T(Z)V

    iput-object p0, p1, Landroidx/preference/Preference;->l:Ls2/j;

    goto :goto_1

    :cond_a
    const-string p0, "runeStoneManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_b
    move-object p1, v0

    :cond_c
    :goto_1
    iput-object p1, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->D:Landroidx/preference/Preference;

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->r()V

    invoke-static {}, Lf9/o;->a()Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_4

    :cond_d
    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v0, "key_privacy_notice"

    invoke-virtual {p1, v0}, Ls2/z;->a(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    if-eqz p1, :cond_10

    invoke-virtual {p1, v1}, Landroidx/preference/Preference;->T(Z)V

    iget-object v0, p1, Landroidx/preference/Preference;->R:Landroidx/preference/PreferenceGroup;

    if-nez v0, :cond_e

    goto :goto_2

    :cond_e
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->T(Z)V

    :goto_2
    iget-object v0, p1, Landroidx/preference/Preference;->R:Landroidx/preference/PreferenceGroup;

    if-nez v0, :cond_f

    goto :goto_3

    :cond_f
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f130277

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/preference/Preference;->S(Ljava/lang/CharSequence;)V

    :goto_3
    iput-object p0, p1, Landroidx/preference/Preference;->l:Ls2/j;

    :cond_10
    :goto_4
    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/Hilt_SettingsPreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/content/ContextWrapper;

    invoke-static {p1}, Lqh/a;->y(Landroid/content/ContextWrapper;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_5

    :cond_11
    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v0, "key_contact_us"

    invoke-virtual {p1, v0}, Ls2/z;->a(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    if-eqz p1, :cond_12

    invoke-virtual {p1, v1}, Landroidx/preference/Preference;->T(Z)V

    iput-object p0, p1, Landroidx/preference/Preference;->l:Ls2/j;

    :cond_12
    :goto_5
    return-void
.end method

.method public final onResume()V
    .locals 0

    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->r()V

    return-void
.end method

.method public final q()Lf9/t0;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->sharedPreferenceManager:Lf9/t0;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "sharedPreferenceManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final r()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->D:Landroidx/preference/Preference;

    if-eqz v0, :cond_6

    iget-boolean v0, v0, Landroidx/preference/Preference;->E:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->runeStoneManager:Lf9/u0;

    const-string v1, "runeStoneManager"

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lf9/u0;->c()V

    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->runeStoneManager:Lf9/u0;

    if-eqz v0, :cond_4

    iget v1, v0, Lf9/u0;->A:I

    iget v3, v0, Lf9/u0;->h:I

    if-ne v1, v3, :cond_0

    invoke-virtual {v0}, Lf9/u0;->c()V

    :cond_0
    iget v0, v0, Lf9/u0;->A:I

    iput v0, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->E:I

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->D:Landroidx/preference/Preference;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    const v1, 0x7f130274

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->P(I)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->D:Landroidx/preference/Preference;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    const v1, 0x7f130273

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->P(I)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->D:Landroidx/preference/Preference;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    const v1, 0x7f130272

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->P(I)V

    :goto_0
    iget-object v0, p0, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->D:Landroidx/preference/Preference;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f0605dc

    invoke-virtual {p0, v1, v2}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroidx/preference/Preference;->G(I)V

    goto :goto_1

    :cond_4
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_6
    :goto_1
    return-void
.end method

.method public final setArguments(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    if-eqz p1, :cond_0

    const-string p0, ":is_from_settings"

    invoke-virtual {p1, p0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    :cond_0
    return-void
.end method
