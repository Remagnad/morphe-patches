.class public final Lcom/android/homescreen/settings/HomeScreenSettingsActivity;
.super Lq4/t;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# static fields
.field public static final synthetic s:I


# instance fields
.field public final m:Ljava/lang/String;

.field public n:Z

.field public o:Lcl/i;

.field public final p:Lmm/j;

.field public q:Z

.field public final r:Lmm/j;

.field public saLogging:Lcom/honeyspace/common/log/SALogging;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lq4/t;-><init>(I)V

    const-string v0, "SettingsActivity"

    iput-object v0, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->m:Ljava/lang/String;

    new-instance v0, Lq4/x;

    invoke-direct {v0, p0}, Lq4/x;-><init>(Lcom/android/homescreen/settings/HomeScreenSettingsActivity;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->p:Lmm/j;

    new-instance v0, Lg1/y;

    const/16 v1, 0xa

    invoke-direct {v0, v1, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->r:Lmm/j;

    return-void
.end method


# virtual methods
.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    const/16 v3, 0x54

    if-ne v2, v3, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-nez v2, :cond_3

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v2

    if-ne v2, v0, :cond_1

    move v1, v0

    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    const/16 v2, 0x22

    if-ne v1, v2, :cond_2

    goto :goto_1

    :cond_2
    invoke-super {p0, p1}, Landroidx/appcompat/app/a;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    :cond_3
    :goto_1
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.settings.APP_SEARCH_SETTINGS"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const-string p1, "Unable to launch. Settings Search"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_2
    return v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->m:Ljava/lang/String;

    return-object p0
.end method

.method public final k()V
    .locals 4

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x14000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.android.settings"

    const-string v3, "com.android.settings.Settings"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string v1, ":settings:show_fragment"

    const-string v2, "com.android.settings.DisplaySettings"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to launch intent= "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->n:Z

    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/d0;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p3, -0x1

    if-ne p2, p3, :cond_0

    const/16 p2, 0xa

    if-ne p1, p2, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method public final onBackPressed()V
    .locals 4

    iget-object v0, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->p:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq4/z;

    check-cast v0, Lgl/q;

    invoke-virtual {v0}, Lgl/q;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->q:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    :cond_0
    invoke-super {p0}, Landroidx/activity/i;->onBackPressed()V

    goto :goto_0

    :cond_1
    iget-boolean v1, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->n:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->q:Z

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    invoke-virtual {p0}, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->k()V

    goto :goto_0

    :cond_2
    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getPreviousState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_4

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "StartEdit"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_4
    invoke-virtual {p0, v2}, Landroid/app/Activity;->setResult(I)V

    :cond_5
    :goto_0
    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->resetState()V

    invoke-super {p0}, Landroidx/activity/i;->onBackPressed()V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 6

    invoke-super {p0, p1}, Lq4/i;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    sget-object v0, Lmm/n;->a:Lmm/n;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    const p1, 0x7f0d01bf

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setContentView(I)V

    move-object p1, v0

    goto :goto_1

    :cond_1
    move-object p1, v1

    :goto_1
    if-nez p1, :cond_2

    const p1, 0x7f0d01be

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setContentView(I)V

    :cond_2
    const p1, 0x7f0a060e

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v2, "findViewById(R.id.toolbar)"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "getIntent()"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "StartEdit"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    iget-object v3, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->p:Lmm/j;

    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lq4/z;

    check-cast v3, Lgl/q;

    invoke-virtual {v3}, Lgl/q;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/honeyspace/sdk/HoneyScreenManager;->setSettingsValue(Z)V

    iput-boolean v2, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->n:Z

    iget-object v2, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->r:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/SPayHandler;

    const/4 v3, 0x1

    invoke-virtual {v2, v4, v3}, Lcom/honeyspace/ui/common/SPayHandler;->updateSpayHandler(ZZ)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v5, "BackFromGrid"

    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->q:Z

    new-instance v2, Lcl/i;

    invoke-direct {v2}, Lcl/i;-><init>()V

    iput-object v2, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->o:Lcl/i;

    const v2, 0x7f0a0456

    invoke-virtual {p0, v2}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iget-object v5, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->o:Lcl/i;

    if-eqz v5, :cond_c

    const-string v5, "view"

    invoke-static {v2, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v2}, Lcl/i;->a(Landroid/app/Activity;Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    invoke-static {p0}, Loc/a;->s(Landroid/content/Context;)Ly3/a;

    move-result-object v2

    iget-object v2, v2, Ly3/a;->a:Ly3/f;

    check-cast v2, Ly3/m;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v2, Ly3/m;->c:Ly3/j;

    if-eqz v2, :cond_3

    check-cast v2, Ly3/i;

    invoke-virtual {v2, p0}, Ly3/i;->b(Landroid/app/Activity;)Z

    move-result v2

    goto :goto_2

    :cond_3
    move v2, v4

    :goto_2
    if-eqz v2, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v2, v3}, Lf/b;->n(Z)V

    :cond_5
    :goto_3
    iget-boolean v2, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->n:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_4

    :cond_6
    move-object v2, v1

    :goto_4
    if-eqz v2, :cond_7

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    const v1, 0x7f13010d

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setTitle(I)V

    move-object v1, v0

    :cond_7
    if-nez v1, :cond_8

    const v0, 0x7f13011b

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(I)V

    :cond_8
    const v0, 0x7f0a0142

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    if-nez v0, :cond_9

    invoke-virtual {p0}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    goto :goto_5

    :cond_9
    invoke-virtual {p0}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->screenHeightDp:I

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v1

    if-nez v1, :cond_a

    const/16 v1, 0x1e0

    if-ge v0, v1, :cond_a

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v1, 0x400

    invoke-virtual {p0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    :cond_a
    const/16 p0, 0x244

    if-ge v0, p0, :cond_b

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.google.android.material.appbar.CollapsingToolbarLayout.LayoutParams"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lf6/d;

    iput v4, p0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_b
    :goto_5
    return-void

    :cond_c
    const-string p0, "screenUtils"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p0

    return p0

    :cond_0
    if-eqz p1, :cond_1

    const v0, 0x7f130221

    const/4 v1, 0x0

    invoke-interface {p1, v1, v1, v1, v0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v0

    if-eqz v0, :cond_1

    const v1, 0x7f0802aa

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setShowAsAction(I)V

    new-instance v1, Lq4/w;

    invoke-direct {v1, p0}, Lq4/w;-><init>(Lcom/android/homescreen/settings/HomeScreenSettingsActivity;)V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    :cond_1
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p0

    return p0
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 11

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_2

    iget-boolean v0, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->n:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->k()V

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Lq4/i;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    :goto_0
    iget-object v1, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz v1, :cond_1

    const-string v3, "701"

    const-string v4, "7001"

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x38

    const/4 v10, 0x0

    move-object v2, p0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    const/4 p0, 0x1

    return p0

    :cond_1
    const-string p0, "saLogging"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_2
    invoke-super {p0, p1}, Lq4/i;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method
