.class public final Lcom/android/homescreen/settings/BnrSetupActivity;
.super Lq4/s;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# static fields
.field public static final synthetic A:I


# instance fields
.field public generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final m:Ljava/lang/String;

.field public final n:Lmm/j;

.field public o:Landroid/widget/RadioButton;

.field public p:Landroid/widget/RadioButton;

.field public q:Landroid/widget/RelativeLayout;

.field public r:Landroid/widget/LinearLayout;

.field public s:Landroid/widget/LinearLayout;

.field public saLogging:Lcom/honeyspace/common/log/SALogging;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public t:Landroid/widget/TextView;

.field public u:Landroid/widget/TextView;

.field public v:Landroid/widget/TextView;

.field public w:Landroid/widget/TextView;

.field public x:Z

.field public y:Landroid/widget/ImageView;

.field public z:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lq4/s;-><init>()V

    const-string v0, "BnrSetupActivity"

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->m:Ljava/lang/String;

    new-instance v0, Lq4/l;

    invoke-direct {v0, p0}, Lq4/l;-><init>(Lcom/android/homescreen/settings/BnrSetupActivity;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->n:Lmm/j;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->m:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Ljava/lang/String;Z)I
    .locals 7

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->q:Landroid/widget/RelativeLayout;

    const/4 v2, 0x0

    const-string v3, "rootLayout"

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    iget-object v4, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->q:Landroid/widget/RelativeLayout;

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "getValueByFractionName width = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", height = "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v1, "fraction"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, p1, v1, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iget-object p0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->q:Landroid/widget/RelativeLayout;

    if-eqz p2, :cond_1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    :goto_0
    const/4 p2, 0x1

    invoke-virtual {v0, p1, p0, p2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p0

    float-to-int p0, p0

    return p0

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final i(Ljava/lang/String;Z)I
    .locals 5

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/homescreen/settings/BnrSetupActivity;->j()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/homescreen/settings/BnrSetupActivity;->j()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getValueByFractionNameTablet width = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", height = "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v1, "fraction"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0}, Lcom/android/homescreen/settings/BnrSetupActivity;->j()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p0

    :goto_0
    const/4 p2, 0x1

    invoke-virtual {v0, p1, p0, p2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public final j()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "applicationContext"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    const-class v2, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {v0, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0
.end method

.method public final k()Z
    .locals 1

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    const/4 v0, 0x5

    if-eq v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final l(Z)V
    .locals 12

    iget-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->o:Landroid/widget/RadioButton;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    xor-int/lit8 v2, p1, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->p:Landroid/widget/RadioButton;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iput-boolean p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->x:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "performOnClick : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string p1, "applicationContext"

    invoke-static {v3, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "702"

    iget-boolean p0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->x:Z

    if-eqz p0, :cond_0

    const-string p0, "7124"

    goto :goto_0

    :cond_0
    const-string p0, "7123"

    :goto_0
    move-object v5, p0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x38

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :cond_1
    const-string p0, "saLogging"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    const-string p0, "homeOnlyRadioButton"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    const-string p0, "homeAppsRadioButton"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 7

    invoke-super {p0, p1}, Ldm/b;->onCreate(Landroid/os/Bundle;)V

    sget-object p1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldm/b;->h:Lcom/google/android/setupdesign/GlifLayout;

    const v1, 0x7f1303cc

    invoke-virtual {v0, v1}, Lcom/google/android/setupdesign/GlifLayout;->setHeaderText(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldm/b;->h:Lcom/google/android/setupdesign/GlifLayout;

    const v1, 0x7f1303cb

    invoke-virtual {v0, v1}, Lcom/google/android/setupdesign/GlifLayout;->setHeaderText(I)V

    :goto_0
    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08040b

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p0, Ldm/b;->h:Lcom/google/android/setupdesign/GlifLayout;

    invoke-virtual {v1, v0}, Lcom/google/android/setupdesign/GlifLayout;->setIcon(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Ldm/b;->h:Lcom/google/android/setupdesign/GlifLayout;

    invoke-virtual {v0}, Lcom/google/android/setupdesign/GlifLayout;->getHeaderTextView()Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/android/homescreen/settings/BnrSetupActivity;->k()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f0d002c

    invoke-virtual {p0, v0}, Ldm/b;->setContentView(I)V

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_2

    const v0, 0x7f0d002d

    invoke-virtual {p0, v0}, Ldm/b;->setContentView(I)V

    goto :goto_1

    :cond_2
    const v0, 0x7f0d002b

    invoke-virtual {p0, v0}, Ldm/b;->setContentView(I)V

    :goto_1
    const v0, 0x7f0a0162

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.contents)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->q:Landroid/widget/RelativeLayout;

    const v0, 0x7f0a05ab

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.suw_bnr_setup_description)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->v:Landroid/widget/TextView;

    const v0, 0x7f0a027a

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.home_apps)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->s:Landroid/widget/LinearLayout;

    const v0, 0x7f0a0285

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.home_screen_only)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->r:Landroid/widget/LinearLayout;

    const v0, 0x7f0a0320

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.mode_home_apps_radio)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->o:Landroid/widget/RadioButton;

    const v0, 0x7f0a0322

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.mode_home_only_radio)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->p:Landroid/widget/RadioButton;

    const v0, 0x7f0a05ad

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.suw_home_only_text)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->u:Landroid/widget/TextView;

    const v0, 0x7f0a05ac

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.suw_home_apps_text)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->t:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->n:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->x:Z

    const v0, 0x7f0a027b

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.home_apps_preview_image)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->y:Landroid/widget/ImageView;

    const v0, 0x7f0a0280

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.home_only_preview_image)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->z:Landroid/widget/ImageView;

    iget-boolean v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->x:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "homeOnlyMode : "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/homescreen/settings/BnrSetupActivity;->k()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_4

    const v0, 0x7f0a05aa

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v3, "findViewById(R.id.suw_bn\u2026n_only_setup_description)"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->w:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->w:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    :cond_3
    const-string p0, "homeOnlyDescText"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    :goto_2
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p1

    const/4 v0, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v4, "applicationContext"

    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v4, 0x20

    if-ne p1, v4, :cond_5

    move p1, v3

    goto :goto_3

    :cond_5
    move p1, v0

    :goto_3
    const-string v4, "homeOnlyImagePreview"

    const-string v5, "homeAppsImagePreview"

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->y:Landroid/widget/ImageView;

    if-eqz p1, :cond_7

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f08040d

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->z:Landroid/widget/ImageView;

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f08040e

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    :cond_6
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_7
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_8
    iget-object p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->y:Landroid/widget/ImageView;

    if-eqz p1, :cond_a

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f08040f

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->z:Landroid/widget/ImageView;

    if-eqz p1, :cond_9

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f080410

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    :cond_9
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_a
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_b
    :goto_4
    iget-object p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->o:Landroid/widget/RadioButton;

    const-string v4, "homeAppsRadioButton"

    if-eqz p1, :cond_14

    iget-boolean v5, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->x:Z

    xor-int/2addr v5, v3

    invoke-virtual {p1, v5}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget-object p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->p:Landroid/widget/RadioButton;

    const-string v5, "homeOnlyRadioButton"

    if-eqz p1, :cond_13

    iget-boolean v6, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->x:Z

    invoke-virtual {p1, v6}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget-object p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->s:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_12

    new-instance v6, Lq4/k;

    invoke-direct {v6, p0, v3}, Lq4/k;-><init>(Lcom/android/homescreen/settings/BnrSetupActivity;I)V

    invoke-virtual {p1, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->r:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_11

    new-instance v3, Lq4/k;

    invoke-direct {v3, p0, v1}, Lq4/k;-><init>(Lcom/android/homescreen/settings/BnrSetupActivity;I)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->o:Landroid/widget/RadioButton;

    if-eqz p1, :cond_10

    new-instance v1, Lq4/k;

    const/4 v3, 0x3

    invoke-direct {v1, p0, v3}, Lq4/k;-><init>(Lcom/android/homescreen/settings/BnrSetupActivity;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->p:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    new-instance v1, Lq4/k;

    const/4 v2, 0x4

    invoke-direct {v1, p0, v2}, Lq4/k;-><init>(Lcom/android/homescreen/settings/BnrSetupActivity;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lq4/k;

    invoke-direct {p1, p0, v0}, Lq4/k;-><init>(Lcom/android/homescreen/settings/BnrSetupActivity;I)V

    iget-object v1, p0, Ldm/b;->i:Li7/b;

    iget-object v2, p0, Ldm/b;->e:Ldm/b;

    const v3, 0x7f130072

    if-nez v1, :cond_c

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Li7/b;

    const/4 v2, 0x5

    invoke-direct {v1, v0, p1, v2}, Li7/b;-><init>(Ljava/lang/String;Landroid/view/View$OnClickListener;I)V

    iput-object v1, p0, Ldm/b;->i:Li7/b;

    goto :goto_5

    :cond_c
    iput v0, v1, Li7/b;->i:I

    iget-object v1, v1, Li7/b;->l:Lf/o;

    if-eqz v1, :cond_d

    iget-object v4, v1, Lf/o;->h:Ljava/lang/Object;

    check-cast v4, Li7/a;

    iget-object v4, v4, Li7/a;->f:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_d

    iget v5, v1, Lf/o;->e:I

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    if-eqz v4, :cond_d

    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lf/o;->h:Ljava/lang/Object;

    check-cast v0, Li7/a;

    invoke-virtual {v0}, Li7/a;->b()V

    :cond_d
    iget-object v0, p0, Ldm/b;->i:Li7/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    iput-object v1, v0, Li7/b;->h:Ljava/lang/CharSequence;

    iget-object v0, v0, Li7/b;->l:Lf/o;

    if-eqz v0, :cond_e

    iget-object v2, v0, Lf/o;->h:Ljava/lang/Object;

    check-cast v2, Li7/a;

    iget-object v2, v2, Li7/a;->f:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_e

    iget v0, v0, Lf/o;->e:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    if-eqz v0, :cond_e

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_e
    iget-object v0, p0, Ldm/b;->i:Li7/b;

    iput-object p1, v0, Li7/b;->k:Landroid/view/View$OnClickListener;

    :goto_5
    iget-object p1, p0, Ldm/b;->h:Lcom/google/android/setupdesign/GlifLayout;

    const-class v0, Li7/a;

    invoke-virtual {p1, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p1

    check-cast p1, Li7/a;

    iget-object p0, p0, Ldm/b;->i:Li7/b;

    invoke-virtual {p1, p0}, Li7/a;->l(Li7/b;)V

    return-void

    :cond_f
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_10
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_11
    const-string p0, "homeOnlyLayout"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_12
    const-string p0, "homeAppsLayout"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_13
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_14
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 19

    move-object/from16 v0, p0

    if-eqz p1, :cond_18

    sget-object v1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    const/4 v2, 0x0

    const-string v4, "homeOnlyText"

    const-string v5, "homeAppsText"

    const-string v6, "descText"

    const-string v7, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams"

    const-string v8, "homeAppsLayout"

    const-string v9, "homeOnlyLayout"

    const-string v10, "homeOnlyRadioButton"

    const/4 v11, 0x1

    if-eqz v1, :cond_a

    const-string v1, "suw_bnr_content_text_home_apps_mgl_ratio_tablet"

    invoke-virtual {v0, v1, v2}, Lcom/android/homescreen/settings/BnrSetupActivity;->i(Ljava/lang/String;Z)I

    move-result v1

    const-string v12, "suw_bnr_content_text_home_apps_mgr_ratio_tablet"

    invoke-virtual {v0, v12, v2}, Lcom/android/homescreen/settings/BnrSetupActivity;->i(Ljava/lang/String;Z)I

    move-result v12

    const-string v13, "suw_bnr_mode_home_apps_width_radio_tablet"

    invoke-virtual {v0, v13, v2}, Lcom/android/homescreen/settings/BnrSetupActivity;->i(Ljava/lang/String;Z)I

    move-result v13

    const-string v14, "suw_bnr_content_text_home_apps_height_ratio"

    invoke-virtual {v0, v14, v11}, Lcom/android/homescreen/settings/BnrSetupActivity;->i(Ljava/lang/String;Z)I

    move-result v14

    const-string v15, "suw_bnr_content_text_home_apps_text_height_ratio"

    invoke-virtual {v0, v15, v11}, Lcom/android/homescreen/settings/BnrSetupActivity;->i(Ljava/lang/String;Z)I

    move-result v15

    const-string v3, "suw_bnr_mode_home_apps_mgr_radio_tablet"

    invoke-virtual {v0, v3, v2}, Lcom/android/homescreen/settings/BnrSetupActivity;->i(Ljava/lang/String;Z)I

    move-result v3

    const-string v2, "suw_bnr_mode_home_only_mgt_radio_tablet"

    invoke-virtual {v0, v2, v11}, Lcom/android/homescreen/settings/BnrSetupActivity;->i(Ljava/lang/String;Z)I

    move-result v2

    move-object/from16 v16, v8

    const-string v8, "suw_bnr_content_top_padding_ratio_main_display_tablet"

    invoke-virtual {v0, v8, v11}, Lcom/android/homescreen/settings/BnrSetupActivity;->i(Ljava/lang/String;Z)I

    move-result v8

    move-object/from16 v17, v5

    const-string v5, "suw_bnr_mode_home_apps_mgt_radio_tablet"

    invoke-virtual {v0, v5, v11}, Lcom/android/homescreen/settings/BnrSetupActivity;->i(Ljava/lang/String;Z)I

    move-result v5

    move-object/from16 v18, v6

    const-string v6, "suw_bnr_description_text_height_ratio"

    invoke-virtual {v0, v6, v11}, Lcom/android/homescreen/settings/BnrSetupActivity;->i(Ljava/lang/String;Z)I

    move-result v6

    iget-object v11, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->s:Landroid/widget/LinearLayout;

    if-eqz v11, :cond_9

    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    invoke-static {v11, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v11, Landroid/widget/LinearLayout$LayoutParams;

    iput v1, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->height:I

    iput v5, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object v5, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->s:Landroid/widget/LinearLayout;

    if-eqz v5, :cond_8

    invoke-virtual {v5, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v5, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->s:Landroid/widget/LinearLayout;

    if-eqz v5, :cond_7

    const/4 v11, 0x0

    invoke-virtual {v5, v11, v8, v11, v8}, Landroid/view/View;->setPadding(IIII)V

    iget-object v5, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->u:Landroid/widget/TextView;

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-static {v5, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    iput v15, v5, Landroid/widget/LinearLayout$LayoutParams;->height:I

    iget-object v5, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->v:Landroid/widget/TextView;

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-static {v5, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->height:I

    iget-object v5, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->r:Landroid/widget/LinearLayout;

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-static {v5, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v12, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v14, v5, Landroid/widget/LinearLayout$LayoutParams;->height:I

    iget-object v1, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->r:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_3

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v8, v2, v8}, Landroid/view/View;->setPadding(IIII)V

    iget-object v1, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->o:Landroid/widget/RadioButton;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-static {v1, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    iput v13, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v1, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->p:Landroid/widget/RadioButton;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-static {v1, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    iput v13, v1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v1, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->t:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-static {v1, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    iput v15, v1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    goto/16 :goto_4

    :cond_0
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_1
    const/4 v0, 0x0

    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2
    const/4 v0, 0x0

    const-string v1, "homeAppsRadioButton"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_3
    const/4 v0, 0x0

    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_4
    const/4 v0, 0x0

    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5
    const/4 v0, 0x0

    invoke-static/range {v18 .. v18}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_6
    const/4 v0, 0x0

    invoke-static/range {v17 .. v17}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_7
    const/4 v0, 0x0

    invoke-static/range {v16 .. v16}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_8
    const/4 v0, 0x0

    invoke-static/range {v16 .. v16}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_9
    const/4 v0, 0x0

    invoke-static/range {v16 .. v16}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_a
    move-object/from16 v17, v5

    move-object/from16 v18, v6

    move-object/from16 v16, v8

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/BnrSetupActivity;->k()Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v1, "suw_bnr_content_top_padding_ratio_main_display"

    invoke-virtual {v0, v1, v11}, Lcom/android/homescreen/settings/BnrSetupActivity;->h(Ljava/lang/String;Z)I

    move-result v1

    goto :goto_0

    :cond_b
    const-string v1, "suw_bnr_content_top_padding_ratio"

    invoke-virtual {v0, v1, v11}, Lcom/android/homescreen/settings/BnrSetupActivity;->h(Ljava/lang/String;Z)I

    move-result v1

    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/BnrSetupActivity;->k()Z

    move-result v2

    if-eqz v2, :cond_c

    const-string v2, "suw_bnr_text_top_padding_ratio_main_display"

    invoke-virtual {v0, v2, v11}, Lcom/android/homescreen/settings/BnrSetupActivity;->h(Ljava/lang/String;Z)I

    move-result v2

    goto :goto_1

    :cond_c
    const-string v2, "suw_bnr_text_top_padding_ratio"

    invoke-virtual {v0, v2, v11}, Lcom/android/homescreen/settings/BnrSetupActivity;->h(Ljava/lang/String;Z)I

    move-result v2

    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/BnrSetupActivity;->k()Z

    move-result v3

    if-eqz v3, :cond_d

    const/4 v3, 0x0

    goto :goto_2

    :cond_d
    iget-object v3, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->p:Landroid/widget/RadioButton;

    if-eqz v3, :cond_17

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    :goto_2
    const-string v5, "suw_bnr_content_text_home_apps_width_ratio"

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6}, Lcom/android/homescreen/settings/BnrSetupActivity;->h(Ljava/lang/String;Z)I

    move-result v5

    const-string v8, "suw_bnr_content_text_home_only_width_ratio"

    invoke-virtual {v0, v8, v6}, Lcom/android/homescreen/settings/BnrSetupActivity;->h(Ljava/lang/String;Z)I

    move-result v8

    const-string v10, "suw_bnr_content_left_padding_ratio"

    invoke-virtual {v0, v10, v6}, Lcom/android/homescreen/settings/BnrSetupActivity;->h(Ljava/lang/String;Z)I

    move-result v10

    const-string v12, "suw_bnr_content_right_padding_ratio"

    invoke-virtual {v0, v12, v6}, Lcom/android/homescreen/settings/BnrSetupActivity;->h(Ljava/lang/String;Z)I

    move-result v12

    const-string v13, "suw_bnr_content_gap_padding_ratio"

    invoke-virtual {v0, v13, v6}, Lcom/android/homescreen/settings/BnrSetupActivity;->h(Ljava/lang/String;Z)I

    move-result v13

    const-string v6, "suw_bnr_description_text_top_padding_ratio"

    invoke-virtual {v0, v6, v11}, Lcom/android/homescreen/settings/BnrSetupActivity;->h(Ljava/lang/String;Z)I

    move-result v6

    const-string v14, "suw_bnr_description_text_bottom_padding_ratio"

    invoke-virtual {v0, v14, v11}, Lcom/android/homescreen/settings/BnrSetupActivity;->h(Ljava/lang/String;Z)I

    move-result v11

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/BnrSetupActivity;->k()Z

    move-result v14

    if-eqz v14, :cond_12

    iget-object v6, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->s:Landroid/widget/LinearLayout;

    if-eqz v6, :cond_11

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    invoke-static {v6, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Landroid/widget/LinearLayout$LayoutParams;

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v13, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object v5, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->s:Landroid/widget/LinearLayout;

    if-eqz v5, :cond_10

    invoke-virtual {v5, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v5, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->r:Landroid/widget/LinearLayout;

    if-eqz v5, :cond_f

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-static {v5, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->width:I

    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v12, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v1, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->r:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_e

    invoke-virtual {v1, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v7, 0x0

    goto :goto_3

    :cond_e
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_f
    const/4 v0, 0x0

    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_10
    const/4 v0, 0x0

    invoke-static/range {v16 .. v16}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_11
    const/4 v0, 0x0

    invoke-static/range {v16 .. v16}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_12
    iget-object v5, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->r:Landroid/widget/LinearLayout;

    if-eqz v5, :cond_16

    const/4 v7, 0x0

    invoke-virtual {v5, v7, v1, v7, v7}, Landroid/view/View;->setPadding(IIII)V

    iget-object v1, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->v:Landroid/widget/TextView;

    if-eqz v1, :cond_15

    invoke-virtual {v1, v3, v6, v7, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    :goto_3
    iget-object v1, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->u:Landroid/widget/TextView;

    if-eqz v1, :cond_14

    invoke-virtual {v1, v3, v2, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, v0, Lcom/android/homescreen/settings/BnrSetupActivity;->t:Landroid/widget/TextView;

    if-eqz v1, :cond_13

    invoke-virtual {v1, v3, v2, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    goto :goto_4

    :cond_13
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_14
    const/4 v0, 0x0

    invoke-static/range {v17 .. v17}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_15
    const/4 v0, 0x0

    invoke-static/range {v18 .. v18}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_16
    const/4 v0, 0x0

    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_17
    const/4 v0, 0x0

    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_18
    :goto_4
    invoke-super/range {p0 .. p1}, Ldm/b;->onWindowFocusChanged(Z)V

    return-void
.end method
