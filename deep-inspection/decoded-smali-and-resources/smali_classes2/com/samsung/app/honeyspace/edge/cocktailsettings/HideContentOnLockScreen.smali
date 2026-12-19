.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/HideContentOnLockScreen;
.super Landroidx/appcompat/app/a;
.source "SourceFile"


# instance fields
.field public e:I

.field public h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HideContentOnLockScreenFragment;

.field public i:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/appcompat/app/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/appcompat/app/a;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-static {p0}, Lhi/a;->a0(Landroid/app/Activity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p0, p1}, Lhi/a;->f(Landroid/content/Context;Landroid/view/Window;)V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroidx/fragment/app/d0;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d01c7

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setContentView(I)V

    invoke-static {p0}, Lhi/a;->a0(Landroid/app/Activity;)V

    new-instance p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HideContentOnLockScreenFragment;

    invoke-direct {p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HideContentOnLockScreenFragment;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HideContentOnLockScreen;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HideContentOnLockScreenFragment;

    invoke-virtual {p0}, Landroidx/fragment/app/d0;->getSupportFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroidx/fragment/app/a;

    invoke-direct {v0, p1}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/x0;)V

    const p1, 0x7f0a04f7

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HideContentOnLockScreen;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HideContentOnLockScreenFragment;

    invoke-virtual {v0, v1, p1}, Landroidx/fragment/app/i1;->d(Landroidx/fragment/app/Fragment;I)V

    const/4 p1, 0x0

    iput p1, v0, Landroidx/fragment/app/i1;->f:I

    invoke-virtual {v0}, Landroidx/fragment/app/a;->g()I

    const p1, 0x7f0a021f

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p0, p1}, Lhi/a;->f(Landroid/content/Context;Landroid/view/Window;)V

    return-void
.end method

.method public final onDestroy()V
    .locals 1

    invoke-super {p0}, Landroidx/appcompat/app/a;->onDestroy()V

    const/4 v0, 0x4

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HideContentOnLockScreen;->e:I

    return-void
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 1

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v0, 0x102002c

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public final onPause()V
    .locals 4

    invoke-super {p0}, Landroidx/fragment/app/d0;->onPause()V

    const/4 v0, 0x3

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HideContentOnLockScreen;->e:I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HideContentOnLockScreen;->i:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Ltm/a;->v0(Landroid/content/Context;Ljava/util/ArrayList;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HideContentOnLockScreen;->i:Ljava/util/ArrayList;

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "panelInfoList"

    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/samsung/app/honeyspace/edge/settings/PanelManagerProvider;->e:Landroid/net/Uri;

    const-string v2, "updateSecurityPanelEnabled"

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    return-void
.end method

.method public final onResume()V
    .locals 10

    invoke-super {p0}, Landroidx/fragment/app/d0;->onResume()V

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HideContentOnLockScreen;->e:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ltm/a;->k0(Landroid/content/Context;)V

    :cond_0
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ltm/a;->I(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lyj/b;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v5

    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const-string v7, "panelInfo"

    invoke-virtual {v6, v7, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    sget-object v7, Lcom/samsung/app/honeyspace/edge/settings/PanelManagerProvider;->e:Landroid/net/Uri;

    const-string v8, "isSecurityPanelEnabled"

    const/4 v9, 0x0

    invoke-virtual {v5, v7, v8, v9, v6}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v5

    if-eqz v5, :cond_1

    const-string v4, "isEnabled"

    invoke-virtual {v5, v4}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    :cond_1
    iput-boolean v4, v3, Lyj/b;->r:Z

    goto :goto_0

    :cond_2
    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HideContentOnLockScreen;->i:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HideContentOnLockScreen;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HideContentOnLockScreenFragment;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v3

    const-string v5, "Edge.HideContentOnLockScreenFragment"

    if-nez v3, :cond_3

    const-string v0, " updateEnabledPanelList getActivity() is null."

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    :cond_3
    new-instance v3, Landroid/view/ContextThemeWrapper;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v6

    const v7, 0x7f1401f0

    invoke-direct {v3, v6, v7}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    iget-object v6, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HideContentOnLockScreenFragment;->x:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v6}, Landroidx/preference/PreferenceGroup;->b0()V

    move v6, v4

    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lyj/b;

    if-nez v7, :cond_4

    const-string v7, "updatePanelItemList item is null.."

    invoke-static {v5, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_4
    new-instance v8, Lrj/d;

    invoke-direct {v8, v3}, Lrj/d;-><init>(Landroid/view/ContextThemeWrapper;)V

    iget-object v9, v7, Lyj/b;->n:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroidx/preference/Preference;->S(Ljava/lang/CharSequence;)V

    iput-object v7, v8, Lrj/d;->o0:Lyj/b;

    iget-boolean v7, v7, Lyj/b;->r:Z

    invoke-virtual {v8, v7}, Landroidx/preference/TwoStatePreference;->X(Z)V

    iget-object v7, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HideContentOnLockScreenFragment;->y:Lw6/f;

    iput-object v7, v8, Landroidx/preference/Preference;->k:Ls2/i;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    if-ne v6, v7, :cond_5

    const/16 v7, 0xc

    invoke-virtual {v8, v7}, Landroidx/preference/Preference;->F(I)V

    :cond_5
    iget-object v7, v2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/HideContentOnLockScreenFragment;->x:Landroidx/preference/PreferenceCategory;

    invoke-virtual {v7, v8}, Landroidx/preference/PreferenceGroup;->X(Landroidx/preference/Preference;)V

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_6
    :goto_3
    const v0, 0x7f0a021f

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    iput v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HideContentOnLockScreen;->e:I

    return-void
.end method
