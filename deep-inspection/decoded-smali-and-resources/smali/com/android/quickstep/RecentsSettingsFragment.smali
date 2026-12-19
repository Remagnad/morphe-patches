.class public final Lcom/android/quickstep/RecentsSettingsFragment;
.super Landroidx/preference/PreferenceFragmentCompat;
.source "SourceFile"


# static fields
.field public static final synthetic A:I


# instance fields
.field public x:Landroidx/preference/SwitchPreferenceCompat;

.field public y:Landroidx/preference/Preference;

.field public final z:Lmm/j;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/preference/PreferenceFragmentCompat;-><init>()V

    sget-object v0, Lq/a;->C:Lq/a;

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/quickstep/RecentsSettingsFragment;->z:Lmm/j;

    return-void
.end method


# virtual methods
.method public final l(Ljava/lang/String;)V
    .locals 8

    const v0, 0x7f160025

    invoke-virtual {p0, v0, p1}, Landroidx/preference/PreferenceFragmentCompat;->n(ILjava/lang/String;)V

    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v0, "com.honeyspace.recents.data.prefs"

    iput-object v0, p1, Ls2/z;->f:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p1, Ls2/z;->c:Landroid/content/SharedPreferences;

    const-string p1, "pref_overview_recommended_apps"

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    iput-object p1, p0, Lcom/android/quickstep/RecentsSettingsFragment;->x:Landroidx/preference/SwitchPreferenceCompat;

    const-string p1, "pref_contact_us"

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/android/quickstep/RecentsSettingsFragment;->y:Landroidx/preference/Preference;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/android/quickstep/RecentsSettingsFragment;->o()Lx4/j;

    move-result-object v1

    invoke-virtual {v1, p1}, Lx4/j;->a(Landroid/content/Context;)V

    :cond_0
    invoke-virtual {p0}, Lcom/android/quickstep/RecentsSettingsFragment;->o()Lx4/j;

    move-result-object p1

    iget-boolean p1, p1, Lx4/j;->e:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "prefSuggestedApps"

    if-eqz p1, :cond_2

    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object p1, p1, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    if-eqz p1, :cond_8

    iget-object v4, p0, Lcom/android/quickstep/RecentsSettingsFragment;->x:Landroidx/preference/SwitchPreferenceCompat;

    if-eqz v4, :cond_1

    invoke-virtual {p1, v4}, Landroidx/preference/PreferenceGroup;->c0(Landroidx/preference/Preference;)V

    goto/16 :goto_3

    :cond_1
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-virtual {p0}, Lcom/android/quickstep/RecentsSettingsFragment;->o()Lx4/j;

    move-result-object p1

    iget-boolean p1, p1, Lx4/j;->h:Z

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/android/quickstep/RecentsSettingsFragment;->x:Landroidx/preference/SwitchPreferenceCompat;

    if-eqz p1, :cond_3

    invoke-virtual {p1, v2}, Landroidx/preference/Preference;->H(Z)V

    goto :goto_0

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/android/quickstep/RecentsSettingsFragment;->x:Landroidx/preference/SwitchPreferenceCompat;

    if-eqz p1, :cond_10

    iget-object p1, p1, Landroidx/preference/Preference;->h:Ls2/z;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ls2/z;->c()Landroid/content/SharedPreferences;

    move-result-object p1

    goto :goto_1

    :cond_5
    move-object p1, v0

    :goto_1
    if-eqz p1, :cond_7

    iget-object v4, p0, Lcom/android/quickstep/RecentsSettingsFragment;->x:Landroidx/preference/SwitchPreferenceCompat;

    if-eqz v4, :cond_6

    iget-object v4, v4, Landroidx/preference/Preference;->s:Ljava/lang/String;

    invoke-interface {p1, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    goto :goto_2

    :cond_6
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_7
    move-object p1, v0

    :goto_2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "requireContext()"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v5, v1, [Ljava/lang/Object;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v2

    new-instance v6, Ltf/d;

    invoke-direct {v6, v4}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance v4, Ltf/a;

    invoke-direct {v4}, Ltf/a;-><init>()V

    const-string v7, "Suggested apps setting"

    iput-object v7, v4, Ltf/a;->a:Ljava/lang/String;

    iput-object v5, v4, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v6, v4}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    iget-object v4, p0, Lcom/android/quickstep/RecentsSettingsFragment;->x:Landroidx/preference/SwitchPreferenceCompat;

    if-eqz v4, :cond_f

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v4, p1}, Landroidx/preference/TwoStatePreference;->X(Z)V

    iget-object p1, p0, Lcom/android/quickstep/RecentsSettingsFragment;->x:Landroidx/preference/SwitchPreferenceCompat;

    if-eqz p1, :cond_e

    new-instance v3, Ln0/f;

    invoke-direct {v3, v1, p0}, Ln0/f;-><init>(ILjava/lang/Object;)V

    iput-object v3, p1, Landroidx/preference/Preference;->k:Ls2/i;

    :cond_8
    :goto_3
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_9

    goto :goto_4

    :cond_9
    sget-object v3, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    const-string v4, "com.samsung.android.voc"

    invoke-virtual {v3, p1, v4}, Lcom/honeyspace/ui/common/util/PackageUtils;->isAppEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-virtual {v3, p1, v4}, Lcom/honeyspace/ui/common/util/PackageUtils;->getVersionCode(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    const v3, 0xa220268

    if-lt p1, v3, :cond_a

    goto :goto_5

    :cond_a
    :goto_4
    move v1, v2

    :goto_5
    if-eqz v1, :cond_c

    iget-object p1, p0, Lcom/android/quickstep/RecentsSettingsFragment;->y:Landroidx/preference/Preference;

    if-eqz p1, :cond_b

    new-instance v0, Lx4/i;

    invoke-direct {v0, p0, v2}, Lx4/i;-><init>(Landroidx/preference/PreferenceFragmentCompat;I)V

    iput-object v0, p1, Landroidx/preference/Preference;->l:Ls2/j;

    goto :goto_6

    :cond_b
    const-string p0, "prefContactUs"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_c
    const-string p1, "pref_category_recents_options_menu_contactus"

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/PreferenceCategory;

    if-eqz p1, :cond_d

    iget-object p0, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object p0, p0, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    if-eqz p0, :cond_d

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceGroup;->c0(Landroidx/preference/Preference;)V

    :cond_d
    :goto_6
    return-void

    :cond_e
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_f
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_10
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final o()Lx4/j;
    .locals 0

    iget-object p0, p0, Lcom/android/quickstep/RecentsSettingsFragment;->z:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lx4/j;

    return-object p0
.end method

.method public final onResume()V
    .locals 5

    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/quickstep/RecentsSettingsFragment;->o()Lx4/j;

    move-result-object v1

    invoke-virtual {v1, v0}, Lx4/j;->a(Landroid/content/Context;)V

    :cond_0
    invoke-virtual {p0}, Lcom/android/quickstep/RecentsSettingsFragment;->o()Lx4/j;

    move-result-object v0

    iget-boolean v0, v0, Lx4/j;->e:Z

    const/4 v1, 0x0

    const-string v2, "prefSuggestedApps"

    if-eqz v0, :cond_2

    iget-object v0, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object v0, v0, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    if-eqz v0, :cond_9

    iget-object p0, p0, Lcom/android/quickstep/RecentsSettingsFragment;->x:Landroidx/preference/SwitchPreferenceCompat;

    if-eqz p0, :cond_1

    invoke-virtual {v0, p0}, Landroidx/preference/PreferenceGroup;->c0(Landroidx/preference/Preference;)V

    goto :goto_4

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    const-string v0, "pref_overview_recommended_apps"

    invoke-virtual {p0, v0}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object v0

    instance-of v3, v0, Landroidx/preference/SwitchPreferenceCompat;

    if-eqz v3, :cond_3

    check-cast v0, Landroidx/preference/SwitchPreferenceCompat;

    goto :goto_0

    :cond_3
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_5

    iget-object v0, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object v0, v0, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    if-eqz v0, :cond_5

    iget-object v3, p0, Lcom/android/quickstep/RecentsSettingsFragment;->x:Landroidx/preference/SwitchPreferenceCompat;

    if-eqz v3, :cond_4

    invoke-virtual {v0, v3}, Landroidx/preference/PreferenceGroup;->X(Landroidx/preference/Preference;)V

    goto :goto_1

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/android/quickstep/RecentsSettingsFragment;->x:Landroidx/preference/SwitchPreferenceCompat;

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lcom/android/quickstep/RecentsSettingsFragment;->o()Lx4/j;

    move-result-object v3

    iget-boolean v3, v3, Lx4/j;->h:Z

    const/4 v4, 0x1

    xor-int/2addr v3, v4

    invoke-virtual {v0, v3}, Landroidx/preference/Preference;->H(Z)V

    iget-object v0, p0, Lcom/android/quickstep/RecentsSettingsFragment;->x:Landroidx/preference/SwitchPreferenceCompat;

    if-eqz v0, :cond_a

    iget-object v3, v0, Landroidx/preference/Preference;->h:Ls2/z;

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Ls2/z;->c()Landroid/content/SharedPreferences;

    move-result-object v3

    goto :goto_2

    :cond_6
    move-object v3, v1

    :goto_2
    if-eqz v3, :cond_8

    iget-object p0, p0, Lcom/android/quickstep/RecentsSettingsFragment;->x:Landroidx/preference/SwitchPreferenceCompat;

    if-eqz p0, :cond_7

    iget-object p0, p0, Landroidx/preference/Preference;->s:Ljava/lang/String;

    invoke-interface {v3, p0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    goto :goto_3

    :cond_7
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_8
    const/4 p0, 0x0

    :goto_3
    invoke-virtual {v0, p0}, Landroidx/preference/TwoStatePreference;->X(Z)V

    :cond_9
    :goto_4
    return-void

    :cond_a
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_b
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
