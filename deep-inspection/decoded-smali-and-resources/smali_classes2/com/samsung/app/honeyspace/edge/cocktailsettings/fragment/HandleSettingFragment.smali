.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;
.super Landroidx/preference/PreferenceFragmentCompat;
.source "SourceFile"


# static fields
.field public static final synthetic P:I


# instance fields
.field public A:Lzj/b;

.field public B:I

.field public C:I

.field public D:Z

.field public E:Landroidx/preference/DropDownPreference;

.field public F:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

.field public G:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

.field public H:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

.field public I:Landroidx/preference/SwitchPreferenceCompat;

.field public J:Landroidx/preference/SwitchPreferenceCompat;

.field public K:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

.field public L:I

.field public M:I

.field public N:I

.field public O:Ljava/lang/String;

.field public x:Landroid/content/Context;

.field public y:Landroid/app/Activity;

.field public z:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/preference/PreferenceFragmentCompat;-><init>()V

    return-void
.end method


# virtual methods
.method public final l(Ljava/lang/String;)V
    .locals 6

    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object p1, p1, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroidx/preference/PreferenceGroup;->b0()V

    :cond_0
    const p1, 0x7f160015

    :try_start_0
    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->k(I)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    const p1, 0x7f1300d0

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->J:Landroidx/preference/SwitchPreferenceCompat;

    const/4 v0, 0x2

    if-eqz p1, :cond_1

    new-instance v1, Lrj/c;

    invoke-direct {v1, p0, v0}, Lrj/c;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;I)V

    iput-object v1, p1, Landroidx/preference/Preference;->k:Ls2/i;

    :cond_1
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    invoke-static {p1}, Lk9/c;->F(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->B:I

    const p1, 0x7f1300d1

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/DropDownPreference;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->E:Landroidx/preference/DropDownPreference;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_2

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const v4, 0x7f130351

    invoke-virtual {p0, v4}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v4, 0x7f130352

    invoke-virtual {p0, v4}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/CharSequence;

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/CharSequence;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/CharSequence;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/CharSequence;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->E:Landroidx/preference/DropDownPreference;

    invoke-virtual {v3, v4}, Landroidx/preference/DropDownPreference;->b0([Ljava/lang/CharSequence;)V

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->E:Landroidx/preference/DropDownPreference;

    iput-object p1, v3, Landroidx/preference/ListPreference;->k0:[Ljava/lang/CharSequence;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v4, 0x7f0605c9

    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v3, p1}, Landroidx/preference/Preference;->G(I)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->E:Landroidx/preference/DropDownPreference;

    new-instance v3, Lrj/c;

    invoke-direct {v3, p0, v1}, Lrj/c;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;I)V

    iput-object v3, p1, Landroidx/preference/Preference;->k:Ls2/i;

    :cond_2
    const p1, 0x7f1300d5

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->G:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    const p1, 0x7f1300d4

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    if-eqz p1, :cond_3

    iput-boolean v1, p1, Landroidx/preference/Preference;->W:Z

    iput v2, p1, Landroidx/preference/Preference;->Y:I

    iput-boolean v1, p1, Landroidx/preference/Preference;->X:Z

    iput-boolean v1, p1, Landroidx/preference/Preference;->Z:Z

    :cond_3
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->G:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    const/16 v3, 0x64

    if-eqz p1, :cond_5

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->A:Lzj/b;

    iput-object v4, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->l0:Lzj/b;

    iget v4, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->e0:I

    if-eq v3, v4, :cond_4

    iput v3, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->e0:I

    invoke-virtual {p1}, Landroidx/preference/Preference;->q()V

    :cond_4
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->G:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    new-instance v4, Lcom/android/systemui/plugins/omni/b;

    const/16 v5, 0xb

    invoke-direct {v4, v5}, Lcom/android/systemui/plugins/omni/b;-><init>(I)V

    iput-object v4, p1, Landroidx/preference/Preference;->k:Ls2/i;

    :cond_5
    const p1, 0x7f1300d3

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->F:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    const p1, 0x7f1300d2

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    if-eqz p1, :cond_6

    iput-boolean v1, p1, Landroidx/preference/Preference;->W:Z

    iput v2, p1, Landroidx/preference/Preference;->Y:I

    iput-boolean v1, p1, Landroidx/preference/Preference;->X:Z

    iput-boolean v1, p1, Landroidx/preference/Preference;->Z:Z

    :cond_6
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->F:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    iget v4, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->e0:I

    if-eq v3, v4, :cond_7

    iput v3, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->e0:I

    invoke-virtual {p1}, Landroidx/preference/Preference;->q()V

    :cond_7
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->F:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->A:Lzj/b;

    iput-object v3, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->l0:Lzj/b;

    new-instance v3, Lcom/android/systemui/plugins/omni/b;

    const/16 v4, 0xa

    invoke-direct {v3, v4}, Lcom/android/systemui/plugins/omni/b;-><init>(I)V

    iput-object v3, p1, Landroidx/preference/Preference;->k:Ls2/i;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    invoke-static {p1}, Lhi/a;->b0(Landroid/content/Context;)Z

    move-result p1

    const/16 v3, 0xc

    if-nez p1, :cond_8

    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object p1, p1, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    const v4, 0x7f1300d6

    invoke-virtual {p0, v4}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroidx/preference/PreferenceGroup;->c0(Landroidx/preference/Preference;)V

    goto :goto_0

    :cond_8
    const p1, 0x7f1300d7

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->I:Landroidx/preference/SwitchPreferenceCompat;

    if-eqz p1, :cond_9

    new-instance v4, Lrj/c;

    const/4 v5, 0x3

    invoke-direct {v4, p0, v5}, Lrj/c;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;I)V

    iput-object v4, p1, Landroidx/preference/Preference;->k:Ls2/i;

    invoke-virtual {p1, v3}, Landroidx/preference/Preference;->F(I)V

    :cond_9
    :goto_0
    const p1, 0x7f1300cf

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->K:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    const p1, 0x7f1300ce

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    if-eqz p1, :cond_a

    iput-boolean v1, p1, Landroidx/preference/Preference;->W:Z

    const/16 v4, 0xf

    iput v4, p1, Landroidx/preference/Preference;->Y:I

    iput-boolean v1, p1, Landroidx/preference/Preference;->X:Z

    iput-boolean v1, p1, Landroidx/preference/Preference;->Z:Z

    :cond_a
    sget-boolean p1, Lxj/a;->e:Z

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->K:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    invoke-virtual {p1, v1}, Landroidx/preference/Preference;->T(Z)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->K:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->A:Lzj/b;

    iput-object v4, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->j0:Lzj/b;

    goto :goto_1

    :cond_b
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->K:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    invoke-virtual {p1, v2}, Landroidx/preference/Preference;->T(Z)V

    :goto_1
    const p1, 0x7f1300d9

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->H:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    const p1, 0x7f1300d8

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    if-eqz p1, :cond_c

    iput-boolean v1, p1, Landroidx/preference/Preference;->W:Z

    iput v2, p1, Landroidx/preference/Preference;->Y:I

    iput-boolean v1, p1, Landroidx/preference/Preference;->X:Z

    iput-boolean v1, p1, Landroidx/preference/Preference;->Z:Z

    :cond_c
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->H:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    if-eqz p1, :cond_e

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->A:Lzj/b;

    iput-object v1, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->l0:Lzj/b;

    iget v1, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->e0:I

    if-eq v0, v1, :cond_d

    iput v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->e0:I

    invoke-virtual {p1}, Landroidx/preference/Preference;->q()V

    :cond_d
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->H:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    new-instance v0, Lrj/c;

    invoke-direct {v0, p0, v2}, Lrj/c;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;I)V

    iput-object v0, p1, Landroidx/preference/Preference;->k:Ls2/i;

    invoke-virtual {p1, v3}, Landroidx/preference/Preference;->F(I)V

    goto :goto_2

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Failed to add preference. "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Edge.HandleSettingFragment"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_e
    :goto_2
    return-void
.end method

.method public final o()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->E:Landroidx/preference/DropDownPreference;

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->B:I

    invoke-virtual {v0, v1}, Landroidx/preference/DropDownPreference;->c0(I)V

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->B:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->E:Landroidx/preference/DropDownPreference;

    const v1, 0x7f130351

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/preference/ListPreference;->Q(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->E:Landroidx/preference/DropDownPreference;

    const v1, 0x7f130352

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/preference/ListPreference;->Q(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public final onAttach(Landroid/content/Context;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/app/Activity;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->y:Landroid/app/Activity;

    :cond_0
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->K:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    if-eqz p0, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->f0:Landroid/widget/GridView;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->Y(Landroid/widget/GridView;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->g0:Lr2/b;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->g0:Lr2/b;

    invoke-virtual {p1}, Landroid/app/Dialog;->hide()V

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->Z()V

    :cond_0
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 3

    invoke-super {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->onCreate(Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->y:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result p1

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->D:Z

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_6

    const-string v0, "preferenceKey"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v2, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "key_handle_vibration"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_1
    const-string v0, "key_handle_position"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_2
    const-string v0, "key_handle_transparency"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_3
    const-string v0, "key_handle_size"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_4
    const-string v0, "key_handle_lock"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const p1, 0x7f1300d7

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :pswitch_1
    const p1, 0x7f1300d1

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :pswitch_2
    const p1, 0x7f1300d5

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :pswitch_3
    const p1, 0x7f1300d3

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :pswitch_4
    const p1, 0x7f1300d0

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_1
    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->O:Ljava/lang/String;

    :cond_6
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->z:Landroid/os/Handler;

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x64edf0fe -> :sswitch_4
        -0x64ead628 -> :sswitch_3
        -0x209131d1 -> :sswitch_2
        0x507b1f80 -> :sswitch_1
        0x5447371b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onDetach()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->y:Landroid/app/Activity;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDetach()V

    return-void
.end method

.method public final onPause()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->B:I

    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    const-string v3, "handler_area"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/samsung/app/honeyspace/edge/settings/EdgeSettingProvider;->e:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    return-void
.end method

.method public final onResume()V
    .locals 19

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->onResume()V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->y:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v1

    iput-boolean v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->D:Z

    iget-object v1, v0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object v1, v1, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    if-nez v1, :cond_0

    goto/16 :goto_a

    :cond_0
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    invoke-static {v1}, Lk9/c;->F(Landroid/content/Context;)I

    move-result v1

    iput v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->B:I

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    invoke-static {v1}, Lk9/c;->O(Landroid/content/Context;)I

    move-result v1

    iput v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->C:I

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    const-string v2, "largest"

    invoke-static {v1, v2}, Luh/a;->w(Landroid/content/Context;Ljava/lang/String;)F

    move-result v2

    invoke-static {v1, v2}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->L:I

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    const-string v2, "smallest"

    invoke-static {v1, v2}, Luh/a;->w(Landroid/content/Context;Ljava/lang/String;)F

    move-result v2

    invoke-static {v1, v2}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->M:I

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    invoke-static {v1}, Luh/a;->x(Landroid/content/Context;)I

    move-result v1

    iput v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->N:I

    iget-boolean v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->D:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->J:Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->H(Z)V

    goto :goto_0

    :cond_1
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->J:Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->H(Z)V

    :goto_0
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    invoke-static {v1}, Luh/a;->t(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->J:Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {v1, v3}, Landroidx/preference/TwoStatePreference;->X(Z)V

    goto :goto_1

    :cond_2
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->J:Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {v1, v2}, Landroidx/preference/TwoStatePreference;->X(Z)V

    :goto_1
    iget-boolean v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->D:Z

    if-eqz v1, :cond_3

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->E:Landroidx/preference/DropDownPreference;

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->H(Z)V

    goto :goto_2

    :cond_3
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->E:Landroidx/preference/DropDownPreference;

    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->H(Z)V

    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->o()V

    iget-boolean v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->D:Z

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->G:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->H(Z)V

    goto :goto_3

    :cond_4
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->G:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->H(Z)V

    :goto_3
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->G:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    iget v4, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->C:I

    invoke-virtual {v1, v4, v3}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->X(IZ)V

    iget-boolean v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->D:Z

    if-eqz v1, :cond_5

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->F:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->H(Z)V

    goto :goto_4

    :cond_5
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->F:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->H(Z)V

    :goto_4
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    invoke-static {v1}, Luh/a;->v(Landroid/content/Context;)F

    move-result v4

    invoke-static {v1, v4}, Lhk/y;->n(Landroid/content/Context;F)I

    move-result v1

    iget v4, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->M:I

    sub-int/2addr v1, v4

    const/high16 v5, 0x42c80000    # 100.0f

    int-to-float v1, v1

    mul-float/2addr v1, v5

    iget v5, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->L:I

    sub-int/2addr v5, v4

    int-to-float v4, v5

    div-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget-object v4, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->F:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    invoke-virtual {v4, v1, v3}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->X(IZ)V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->A:Lzj/b;

    if-eqz v1, :cond_6

    iget v4, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->B:I

    check-cast v1, Lqj/e;

    iget-object v1, v1, Lqj/e;->a:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;

    iput v4, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->o:I

    iget-object v5, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    const/4 v7, 0x0

    iget v8, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    iget v9, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->q:I

    iget v10, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    iget v11, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->w:I

    iget-object v6, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->h:Landroid/view/View;

    invoke-virtual/range {v5 .. v11}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->b(Landroid/view/View;IIIII)V

    iget-object v12, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    const/4 v14, 0x1

    iget v15, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    iget v4, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->q:I

    iget v5, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    iget v6, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->w:I

    iget-object v13, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->j:Landroid/view/View;

    move/from16 v16, v4

    move/from16 v17, v5

    move/from16 v18, v6

    invoke-virtual/range {v12 .. v18}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->b(Landroid/view/View;IIIII)V

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->j()V

    :cond_6
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->I:Landroidx/preference/SwitchPreferenceCompat;

    if-eqz v1, :cond_c

    iget-boolean v4, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->D:Z

    if-eqz v4, :cond_7

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->H(Z)V

    goto :goto_5

    :cond_7
    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->H(Z)V

    :goto_5
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    invoke-static {v1}, Lhi/a;->b0(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_c

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->x:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Lcom/samsung/app/honeyspace/edge/settings/EdgeSettingProvider;->l:Landroid/net/Uri;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_9

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_8

    move v4, v3

    goto :goto_6

    :cond_8
    move v4, v2

    :goto_6
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_8

    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw v2

    :cond_9
    if-eqz v1, :cond_a

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_a
    move v4, v2

    :goto_8
    if-eqz v4, :cond_b

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->I:Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {v1, v3}, Landroidx/preference/TwoStatePreference;->X(Z)V

    goto :goto_9

    :cond_b
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->I:Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {v1, v2}, Landroidx/preference/TwoStatePreference;->X(Z)V

    :cond_c
    :goto_9
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->K:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    iget-boolean v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->D:Z

    iput-boolean v2, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->k0:Z

    iget-object v1, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->d0:Lwj/b;

    if-eqz v1, :cond_d

    invoke-virtual {v1}, Lwj/b;->notifyDataSetChanged()V

    :cond_d
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->H:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    if-eqz v1, :cond_e

    iget-boolean v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->D:Z

    xor-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->H(Z)V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->H:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;

    iget v2, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->N:I

    invoke-virtual {v1, v2, v3}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->X(IZ)V

    :cond_e
    :goto_a
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->O:Ljava/lang/String;

    iget-object v2, v0, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v2, :cond_11

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v2

    if-eqz v2, :cond_11

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_b

    :cond_f
    iget-object v2, v0, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v2

    check-cast v2, Landroidx/preference/b;

    invoke-virtual {v2, v1}, Landroidx/preference/b;->d(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_10

    iget-object v3, v0, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    :cond_10
    iget-object v3, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->z:Landroid/os/Handler;

    new-instance v4, Lt2/a;

    const/4 v5, 0x4

    invoke-direct {v4, v0, v1, v2, v5}, Lt2/a;-><init>(Landroidx/preference/PreferenceFragmentCompat;Ljava/lang/String;II)V

    const-wide/16 v1, 0x258

    invoke-virtual {v3, v4, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_11
    :goto_b
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HandleSettingFragment;->O:Ljava/lang/String;

    return-void
.end method
