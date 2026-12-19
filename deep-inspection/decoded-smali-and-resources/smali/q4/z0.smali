.class public final Lq4/z0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Landroidx/preference/PreferenceScreen;

.field public h:Landroidx/preference/Preference;

.field public i:Landroidx/preference/Preference;

.field public j:I

.field public k:I

.field public l:I

.field public final synthetic m:Lcom/android/homescreen/settings/SettingsFragment;


# direct methods
.method public constructor <init>(Lcom/android/homescreen/settings/SettingsFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lq4/z0;->m:Lcom/android/homescreen/settings/SettingsFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lq4/z0;

    iget-object p0, p0, Lq4/z0;->m:Lcom/android/homescreen/settings/SettingsFragment;

    invoke-direct {p1, p0, p2}, Lq4/z0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lq4/z0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lq4/z0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lq4/z0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lq4/z0;->l:I

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v5, :cond_1

    if-ne v1, v4, :cond_0

    iget v1, p0, Lq4/z0;->j:I

    iget-object v6, p0, Lq4/z0;->h:Landroidx/preference/Preference;

    iget-object v7, p0, Lq4/z0;->e:Landroidx/preference/PreferenceScreen;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget v1, p0, Lq4/z0;->k:I

    iget v6, p0, Lq4/z0;->j:I

    iget-object v7, p0, Lq4/z0;->i:Landroidx/preference/Preference;

    iget-object v8, p0, Lq4/z0;->h:Landroidx/preference/Preference;

    check-cast v8, Landroidx/preference/PreferenceCategory;

    iget-object v9, p0, Lq4/z0;->e:Landroidx/preference/PreferenceScreen;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lq4/z0;->m:Lcom/android/homescreen/settings/SettingsFragment;

    iget-object p1, p1, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object p1, p1, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    const-string v1, "preferenceScreen"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/preference/PreferenceGroup;->a0()I

    move-result v1

    sub-int/2addr v1, v5

    move-object v7, p1

    :goto_0
    if-ge v3, v1, :cond_c

    invoke-virtual {v7, v1}, Landroidx/preference/PreferenceGroup;->Z(I)Landroidx/preference/Preference;

    move-result-object v6

    const-string p1, "screen.getPreference(i)"

    invoke-static {v6, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p1, v6, Landroidx/preference/PreferenceCategory;

    iget-object v8, p0, Lq4/z0;->m:Lcom/android/homescreen/settings/SettingsFragment;

    if-eqz p1, :cond_9

    check-cast v6, Landroidx/preference/PreferenceCategory;

    sget p1, Lcom/android/homescreen/settings/SettingsFragment;->T:I

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, v6, Landroidx/preference/Preference;->s:Ljava/lang/String;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v9, "pref_category_about_home"

    invoke-virtual {p1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    :sswitch_1
    const-string v9, "pref_category_additional_settings"

    invoke-virtual {p1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    :sswitch_2
    const-string v9, "pref_list_chunking"

    invoke-virtual {p1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    :sswitch_3
    const-string v9, "pref_category_basic_settings"

    invoke-virtual {p1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    :cond_3
    :goto_1
    iget-object p1, v8, Lcom/android/homescreen/settings/SettingsFragment;->C:Ljava/lang/String;

    const-string v8, "Invalid preference key!!!"

    invoke-static {p1, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    invoke-virtual {v6}, Landroidx/preference/PreferenceGroup;->a0()I

    move-result p1

    sub-int/2addr p1, v5

    move-object v8, v6

    move-object v9, v7

    move v6, v1

    move v1, p1

    :goto_2
    if-ge v3, v1, :cond_8

    invoke-virtual {v8, v1}, Landroidx/preference/PreferenceGroup;->Z(I)Landroidx/preference/Preference;

    move-result-object v7

    const-string p1, "preferenceCategory.getPreference(j)"

    invoke-static {v7, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v9, p0, Lq4/z0;->e:Landroidx/preference/PreferenceScreen;

    iput-object v8, p0, Lq4/z0;->h:Landroidx/preference/Preference;

    iput-object v7, p0, Lq4/z0;->i:Landroidx/preference/Preference;

    iput v6, p0, Lq4/z0;->j:I

    iput v1, p0, Lq4/z0;->k:I

    iput v5, p0, Lq4/z0;->l:I

    iget-object p1, p0, Lq4/z0;->m:Lcom/android/homescreen/settings/SettingsFragment;

    invoke-static {p1, v7}, Lcom/android/homescreen/settings/SettingsFragment;->q(Lcom/android/homescreen/settings/SettingsFragment;Landroidx/preference/Preference;)Ljava/lang/Boolean;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_3
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, v8, Landroidx/preference/Preference;->s:Ljava/lang/String;

    const-string v10, "preferenceCategory.key"

    invoke-static {p1, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v10, p0, Lq4/z0;->m:Lcom/android/homescreen/settings/SettingsFragment;

    iget-object v10, v10, Lcom/android/homescreen/settings/SettingsFragment;->M:Ljava/util/LinkedHashMap;

    invoke-virtual {v10, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v10, p1, Landroidx/preference/PreferenceCategory;

    if-eqz v10, :cond_6

    check-cast p1, Landroidx/preference/PreferenceCategory;

    goto :goto_4

    :cond_6
    move-object p1, v2

    :goto_4
    if-eqz p1, :cond_7

    invoke-virtual {p1, v7}, Landroidx/preference/PreferenceGroup;->c0(Landroidx/preference/Preference;)V

    :cond_7
    add-int/2addr v1, v3

    goto :goto_2

    :cond_8
    move-object v7, v9

    goto :goto_6

    :cond_9
    iput-object v7, p0, Lq4/z0;->e:Landroidx/preference/PreferenceScreen;

    iput-object v6, p0, Lq4/z0;->h:Landroidx/preference/Preference;

    iput-object v2, p0, Lq4/z0;->i:Landroidx/preference/Preference;

    iput v1, p0, Lq4/z0;->j:I

    iput v4, p0, Lq4/z0;->l:I

    invoke-static {v8, v6}, Lcom/android/homescreen/settings/SettingsFragment;->q(Lcom/android/homescreen/settings/SettingsFragment;Landroidx/preference/Preference;)Ljava/lang/Boolean;

    move-result-object p1

    if-ne p1, v0, :cond_a

    return-object v0

    :cond_a
    :goto_5
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_b

    invoke-virtual {v7, v6}, Landroidx/preference/PreferenceGroup;->c0(Landroidx/preference/Preference;)V

    :cond_b
    move v6, v1

    :goto_6
    add-int/lit8 v1, v6, -0x1

    goto/16 :goto_0

    :cond_c
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x64988fa7 -> :sswitch_3
        0x60ce8fba -> :sswitch_2
        0x6b14f116 -> :sswitch_1
        0x6d17a816 -> :sswitch_0
    .end sparse-switch
.end method
