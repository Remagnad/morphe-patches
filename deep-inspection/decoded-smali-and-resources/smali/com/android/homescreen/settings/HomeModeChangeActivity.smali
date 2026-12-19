.class public final Lcom/android/homescreen/settings/HomeModeChangeActivity;
.super Lq4/t;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# instance fields
.field public deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final m:Ljava/lang/String;

.field public n:Ljl/f;

.field public final o:Lcl/i;

.field public final p:Lmm/j;

.field public q:Z

.field public final r:Lmm/j;

.field public s:Landroid/os/Bundle;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lq4/t;-><init>(I)V

    const-string v1, "HomeModeChangeActivity"

    iput-object v1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->m:Ljava/lang/String;

    new-instance v1, Lcl/i;

    invoke-direct {v1}, Lcl/i;-><init>()V

    iput-object v1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->o:Lcl/i;

    new-instance v1, Lq4/u;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lq4/u;-><init>(Lcom/android/homescreen/settings/HomeModeChangeActivity;I)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->p:Lmm/j;

    new-instance v1, Lq4/u;

    invoke-direct {v1, p0, v0}, Lq4/u;-><init>(Lcom/android/homescreen/settings/HomeModeChangeActivity;I)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->r:Lmm/j;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->m:Ljava/lang/String;

    return-object p0
.end method

.method public final k(Z)I
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "applicationContext"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->m(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const p0, 0x7f08014c

    return p0

    :cond_0
    const p0, 0x7f080147

    return p0

    :cond_1
    if-eqz p1, :cond_2

    const p0, 0x7f08014b

    goto :goto_0

    :cond_2
    const p0, 0x7f080148

    :goto_0
    return p0
.end method

.method public final l()V
    .locals 12

    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    const-string v1, "binding"

    const/4 v2, 0x0

    if-eqz v0, :cond_13

    iget-object v0, v0, Ljl/f;->h:Landroid/widget/ScrollView;

    const-string v3, "binding.homeScreenModeView"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->o:Lcl/i;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, v0}, Lcl/i;->a(Landroid/app/Activity;Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz v0, :cond_12

    const v3, 0x7f13010f

    invoke-virtual {p0, v3}, Landroid/app/Activity;->setTitle(I)V

    iget-object v3, v0, Ljl/f;->d:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v3}, Landroidx/appcompat/app/a;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    invoke-virtual {v3, v4}, Lf/b;->n(Z)V

    :cond_0
    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    const v6, 0x7f0900f0

    invoke-virtual {v3, v6, v5, v4}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v3

    iget-object v5, v0, Ljl/f;->g:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    float-to-int v3, v3

    iput v3, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v5, v0, Ljl/f;->c:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    iput v3, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v5, v0, Ljl/f;->i:Landroid/widget/LinearLayout;

    const-string v6, "homeScreenPreview"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Lq4/i;->j(Landroid/widget/LinearLayout;)V

    iget-object v6, v0, Ljl/f;->f:Landroid/widget/LinearLayout;

    const-string v7, "homeScreenMode"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lq4/i;->j(Landroid/widget/LinearLayout;)V

    iget-object v6, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->s:Landroid/os/Bundle;

    iget-object v7, v0, Ljl/f;->k:Landroidx/appcompat/widget/AppCompatRadioButton;

    iget-object v8, v0, Ljl/f;->r:Landroidx/appcompat/widget/AppCompatRadioButton;

    if-eqz v6, :cond_2

    const-string v9, "SelectedMode"

    invoke-virtual {v6, v9}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v7, v4}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_0

    :cond_1
    invoke-virtual {v8, v4}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :goto_0
    sget-object v6, Lmm/n;->a:Lmm/n;

    goto :goto_1

    :cond_2
    move-object v6, v2

    :goto_1
    iget-object v9, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->p:Lmm/j;

    if-nez v6, :cond_4

    invoke-virtual {v9}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v8, v4}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_2

    :cond_3
    invoke-virtual {v7, v4}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :cond_4
    :goto_2
    iget-object v6, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz v6, :cond_11

    iget-object v6, v6, Ljl/f;->r:Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {v6}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v6

    invoke-virtual {v9}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    const/4 v10, 0x0

    if-eq v6, v9, :cond_5

    move v6, v4

    goto :goto_3

    :cond_5
    move v6, v10

    :goto_3
    iget-object v9, v0, Ljl/f;->b:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v9, v6}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v9}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    const/16 v11, 0x66

    invoke-virtual {v6, v11}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    invoke-virtual {v9}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v11, 0x7f070285

    invoke-virtual {v6, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setWidth(I)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->orientation:I

    const/4 v9, 0x2

    if-ne v6, v9, :cond_6

    goto :goto_4

    :cond_6
    move v4, v10

    :goto_4
    iput-boolean v4, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->q:Z

    if-eqz v4, :cond_7

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v4

    if-nez v4, :cond_7

    move v4, v10

    goto :goto_5

    :cond_7
    move v4, v3

    :goto_5
    iget-object v6, v0, Ljl/f;->m:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v10, v4, v10, v10}, Landroid/view/View;->setPadding(IIII)V

    iget-object v4, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->r:Lmm/j;

    invoke-virtual {v4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {v7, v2}, Landroid/widget/CompoundButton;->setButtonTintMode(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v8, v2}, Landroid/widget/CompoundButton;->setButtonTintMode(Landroid/graphics/PorterDuff$Mode;)V

    :cond_8
    sget-object v4, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f07028d

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v6

    float-to-int v6, v6

    iput v6, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_9
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "applicationContext"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->m(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_a

    iget-object v5, v0, Ljl/f;->s:Landroid/widget/ImageView;

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f070290

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v7

    float-to-int v7, v7

    iput v7, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f07028f

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v7

    float-to-int v7, v7

    iput v7, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v5, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    iget-boolean v5, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->q:Z

    if-eqz v5, :cond_d

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v4

    if-eqz v4, :cond_d

    iget-object v4, v0, Ljl/f;->e:Landroid/view/View;

    if-eqz v4, :cond_b

    invoke-virtual {v4, v10}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iput v3, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_b
    iget-object v0, v0, Ljl/f;->n:Landroid/widget/LinearLayout;

    if-nez v0, :cond_c

    goto :goto_6

    :cond_c
    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_d
    :goto_6
    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz v0, :cond_10

    iget-object v0, v0, Ljl/f;->j:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz v0, :cond_f

    iget-object v0, v0, Ljl/f;->q:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz v0, :cond_e

    iget-object v0, v0, Ljl/f;->b:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_e
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_f
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_10
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_11
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_12
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_13
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final m(Landroid/content/Context;)Z
    .locals 0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 p1, 0x20

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final n(Z)V
    .locals 3

    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    const/4 v1, 0x0

    const-string v2, "binding"

    if-eqz v0, :cond_1

    iget-object v0, v0, Ljl/f;->r:Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {v0, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz v0, :cond_0

    xor-int/lit8 v1, p1, 0x1

    iget-object v0, v0, Ljl/f;->k:Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    invoke-virtual {p0, p1}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->o(Z)V

    return-void

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final o(Z)V
    .locals 9

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    if-eqz v1, :cond_4

    invoke-static {v1, v3, v2, v4}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isMainState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v5, "applicationContext"

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->m(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    const v1, 0x7f080146

    goto :goto_0

    :cond_0
    const v1, 0x7f080144

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    const v1, 0x7f080145

    goto :goto_0

    :cond_2
    const v1, 0x7f080143

    goto :goto_0

    :cond_3
    invoke-virtual {p0, p1}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->k(Z)I

    move-result v1

    goto :goto_0

    :cond_4
    const-string p0, "deviceStatusSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_5
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    if-eqz v1, :cond_7

    if-eqz p1, :cond_6

    const v1, 0x7f08014e

    goto :goto_0

    :cond_6
    const v1, 0x7f08014a

    goto :goto_0

    :cond_7
    invoke-virtual {p0, p1}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->k(Z)I

    move-result v1

    :goto_0
    iget-object v5, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    const-string v6, "binding"

    if-eqz v5, :cond_14

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v1, v4}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iget-object v5, v5, Ljl/f;->s:Landroid/widget/ImageView;

    invoke-virtual {v5, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz v1, :cond_13

    const v5, 0x7f130113

    const v7, 0x7f130112

    if-eqz p1, :cond_8

    invoke-virtual {p0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_8
    invoke-virtual {p0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    :goto_1
    iget-object v1, v1, Ljl/f;->l:Landroid/widget/TextView;

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->q:Z

    if-eqz v1, :cond_e

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz v0, :cond_d

    iget-object v0, v0, Ljl/f;->o:Landroid/widget/LinearLayout;

    if-nez v0, :cond_9

    goto :goto_2

    :cond_9
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz v0, :cond_c

    iget-object v0, v0, Ljl/f;->p:Landroid/widget/TextView;

    if-nez v0, :cond_a

    goto :goto_4

    :cond_a
    if-eqz p1, :cond_b

    invoke-virtual {p0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_b
    invoke-virtual {p0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    :cond_c
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_d
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_e
    :goto_4
    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->p:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq p1, v0, :cond_f

    goto :goto_5

    :cond_f
    move v2, v3

    :goto_5
    iget-object p1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz p1, :cond_12

    iget-object p1, p1, Ljl/f;->b:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {p1, v2}, Landroid/view/View;->setEnabled(Z)V

    if-eqz v2, :cond_10

    const/16 p1, 0xff

    goto :goto_6

    :cond_10
    const/16 p1, 0x66

    :goto_6
    iget-object p0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz p0, :cond_11

    iget-object p0, p0, Ljl/f;->b:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    return-void

    :cond_11
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_12
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_13
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_14
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const v3, 0x7f0a0319

    if-ne v2, v3, :cond_2

    invoke-virtual {p0, v1}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n(Z)V

    goto :goto_4

    :cond_2
    :goto_1
    if-nez p1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const v3, 0x7f0a0321

    if-ne v2, v3, :cond_4

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n(Z)V

    goto :goto_4

    :cond_4
    :goto_2
    if-nez p1, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const v2, 0x7f0a027c

    if-ne p1, v2, :cond_8

    iget-object p1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz p1, :cond_7

    iget-object p1, p1, Ljl/f;->r:Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "change space to home only : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "com.honeyspace.data.prefs"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz p1, :cond_6

    const-string p1, "HomeOnly"

    goto :goto_3

    :cond_6
    const-string p1, "OneUI"

    :goto_3
    const-string v1, "pref_current_space_name"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setResult(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_4

    :cond_7
    const-string p0, "binding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_8
    :goto_4
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->s:Landroid/os/Bundle;

    if-nez v0, :cond_0

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->s:Landroid/os/Bundle;

    :cond_0
    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->s:Landroid/os/Bundle;

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    :cond_1
    invoke-super {p0, p1}, Landroidx/appcompat/app/a;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Ljl/f;->a(Landroid/view/LayoutInflater;)Ljl/f;

    move-result-object p1

    iput-object p1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    invoke-virtual {p0}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->l()V

    iget-object p1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    const/4 v0, 0x0

    const-string v1, "binding"

    if-eqz p1, :cond_3

    iget-object p1, p1, Ljl/f;->a:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz p1, :cond_2

    iget-object p1, p1, Ljl/f;->r:Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->o(Z)V

    return-void

    :cond_2
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Lq4/i;->onCreate(Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->s:Landroid/os/Bundle;

    if-eqz v0, :cond_0

    iput-object p1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->s:Landroid/os/Bundle;

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Ljl/f;->a(Landroid/view/LayoutInflater;)Ljl/f;

    move-result-object p1

    iput-object p1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    invoke-virtual {p0}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->l()V

    iget-object p1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    const/4 v0, 0x0

    const-string v1, "binding"

    if-eqz p1, :cond_2

    iget-object p1, p1, Ljl/f;->a:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz p1, :cond_1

    iget-object p1, p1, Ljl/f;->r:Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->o(Z)V

    return-void

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "outState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/activity/i;->onSaveInstanceState(Landroid/os/Bundle;)V

    iget-object p0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz p0, :cond_0

    iget-object p0, p0, Ljl/f;->k:Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {p0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    const-string v0, "SelectedMode"

    invoke-virtual {p1, v0, p0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-void

    :cond_0
    const-string p0, "binding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 1

    iget-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->n:Ljl/f;

    if-eqz v0, :cond_0

    iget-object v0, v0, Ljl/f;->r:Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {v0}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/homescreen/settings/HomeModeChangeActivity;->o(Z)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    return-void

    :cond_0
    const-string p0, "binding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
