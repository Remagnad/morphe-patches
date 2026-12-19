.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HideContentOnLockScreenFragment;
.super Landroidx/preference/PreferenceFragmentCompat;
.source "SourceFile"


# instance fields
.field public x:Landroidx/preference/PreferenceCategory;

.field public final y:Lw6/f;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroidx/preference/PreferenceFragmentCompat;-><init>()V

    new-instance v0, Lw6/f;

    const/16 v1, 0xb

    invoke-direct {v0, v1, p0}, Lw6/f;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HideContentOnLockScreenFragment;->y:Lw6/f;

    return-void
.end method


# virtual methods
.method public final l(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f160018

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->k(I)V

    const p1, 0x7f1301f7

    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->b(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/PreferenceCategory;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HideContentOnLockScreenFragment;->x:Landroidx/preference/PreferenceCategory;

    return-void
.end method
