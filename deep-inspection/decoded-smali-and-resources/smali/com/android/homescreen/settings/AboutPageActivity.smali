.class public final Lcom/android/homescreen/settings/AboutPageActivity;
.super Lq4/i;
.source "SourceFile"


# static fields
.field public static final synthetic q:I


# instance fields
.field public final k:Ljava/lang/String;

.field public final l:Lmm/j;

.field public m:Ly1/a;

.field public n:Landroid/content/res/Configuration;

.field public final o:Lcl/i;

.field public p:Lq4/e1;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lq4/i;-><init>()V

    const-string v0, "AboutPageActivity"

    iput-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->k:Ljava/lang/String;

    new-instance v0, Lq4/d;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lq4/d;-><init>(Lcom/android/homescreen/settings/AboutPageActivity;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->l:Lmm/j;

    new-instance v0, Lcl/i;

    invoke-direct {v0}, Lcl/i;-><init>()V

    iput-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->o:Lcl/i;

    return-void
.end method


# virtual methods
.method public final k(Z)V
    .locals 13

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d000a

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a001c

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_e

    sget v1, Ljl/a;->t:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v1

    const v5, 0x7f0d0009

    invoke-static {v1, v4, v5}, Landroidx/databinding/ViewDataBinding;->bind(Ljava/lang/Object;Landroid/view/View;I)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    check-cast v1, Ljl/a;

    move-object v7, v0

    check-cast v7, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    const v4, 0x7f0a0085

    invoke-static {v4, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object v8, v4

    check-cast v8, Lcom/google/android/material/appbar/AppBarLayout;

    const v4, 0x7f0a0142

    invoke-static {v4, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    const v4, 0x7f0a060e

    invoke-static {v4, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Landroidx/appcompat/widget/Toolbar;

    if-eqz v10, :cond_d

    new-instance v0, Ly1/a;

    move-object v4, v0

    move-object v5, v7

    move-object v6, v1

    invoke-direct/range {v4 .. v10}, Ly1/a;-><init>(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Ljl/a;Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Lcom/google/android/material/appbar/CollapsingToolbarLayout;Landroidx/appcompat/widget/Toolbar;)V

    iput-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->m:Ly1/a;

    iget-object v0, v1, Ljl/a;->e:Landroid/widget/TextView;

    const v4, 0x7f070013

    invoke-virtual {p0, v0, v4}, Lcom/android/homescreen/settings/AboutPageActivity;->l(Landroid/widget/TextView;I)V

    iget-object v0, v1, Ljl/a;->h:Landroid/widget/TextView;

    const v4, 0x7f07002d

    invoke-virtual {p0, v0, v4}, Lcom/android/homescreen/settings/AboutPageActivity;->l(Landroid/widget/TextView;I)V

    iget-object v0, v1, Ljl/a;->l:Landroid/widget/TextView;

    invoke-virtual {p0, v0, v4}, Lcom/android/homescreen/settings/AboutPageActivity;->l(Landroid/widget/TextView;I)V

    iget-object v4, v1, Ljl/a;->i:Landroid/widget/Button;

    const v5, 0x7f070021

    invoke-virtual {p0, v4, v5}, Lcom/android/homescreen/settings/AboutPageActivity;->l(Landroid/widget/TextView;I)V

    sget-object v6, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljl/a;->c(Ljava/lang/Boolean;)V

    const v6, 0x7f130023

    invoke-virtual {p0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "getString(R.string.about_version)"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/Object;

    sget-object v9, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v10

    const-string v11, "baseContext"

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "packageName"

    invoke-static {v11, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, v10, v11}, Lcom/honeyspace/ui/common/util/PackageUtils;->getVersionName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v3

    invoke-static {v8, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "format(format, *args)"

    invoke-static {v6, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const-string v6, "window"

    const/4 v8, 0x2

    if-ne v0, v8, :cond_0

    sget-object v0, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/SystemUIControlUtils;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v10

    invoke-static {v10, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->hideStatusBar(Landroid/view/Window;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/SystemUIControlUtils;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v10

    invoke-static {v10, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Lcom/honeyspace/ui/common/util/SystemUIControlUtils;->showStatusBar(Landroid/view/Window;)V

    :goto_0
    iget-object v0, v1, Ljl/a;->q:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {p0, v0, v5}, Lcom/android/homescreen/settings/AboutPageActivity;->l(Landroid/widget/TextView;I)V

    new-instance v6, Lq4/a;

    invoke-direct {v6, p0, v3}, Lq4/a;-><init>(Lcom/android/homescreen/settings/AboutPageActivity;I)V

    invoke-virtual {v0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Ljl/a;->r:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {p0, v0, v5}, Lcom/android/homescreen/settings/AboutPageActivity;->l(Landroid/widget/TextView;I)V

    new-instance v5, Lq4/a;

    invoke-direct {v5, p0, v7}, Lq4/a;-><init>(Lcom/android/homescreen/settings/AboutPageActivity;I)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lq4/a;

    invoke-direct {v0, p0, v8}, Lq4/a;-><init>(Lcom/android/homescreen/settings/AboutPageActivity;I)V

    invoke-virtual {v4, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->m:Ly1/a;

    const-string v4, "binding"

    if-eqz v0, :cond_c

    iget-object v0, v0, Ly1/a;->f:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v7}, Lf/b;->n(Z)V

    invoke-virtual {v0, v3}, Lf/b;->r(Z)V

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v8, 0x7f06011c

    invoke-virtual {v6, v8, v2}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v6

    invoke-direct {v5, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v5}, Lf/b;->l(Landroid/graphics/drawable/ColorDrawable;)V

    invoke-virtual {v0, v5}, Lf/b;->t(Landroid/graphics/drawable/ColorDrawable;)V

    :goto_1
    iget-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->m:Ly1/a;

    if-eqz v0, :cond_b

    iget-object v0, v0, Ly1/a;->c:Ljava/lang/Object;

    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v5, Lk/e;

    const/4 v6, 0x4

    invoke-direct {v5, v6, p0}, Lk/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v5}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object v0, v1, Ljl/a;->k:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/android/homescreen/settings/AboutPageActivity;->o:Lcl/i;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, v0}, Lcl/i;->a(Landroid/app/Activity;Landroid/view/View;)V

    :cond_2
    iget-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->m:Ly1/a;

    if-eqz v0, :cond_a

    iget-object v0, v0, Ly1/a;->a:Ljava/lang/Object;

    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->setContentView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->l:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "<get-sharedPrefs>(...)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/content/SharedPreferences;

    const-string v4, "com.sec.android.app.launcher.update_result_code.pref"

    const/4 v5, -0x1

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v4, "Restored samsung Apps access result code : "

    invoke-static {v4, v1}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/android/homescreen/settings/AboutPageActivity;->k:Ljava/lang/String;

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_9

    const-string p1, "com.sec.android.app.samsungapps"

    invoke-virtual {v9, p0, p1}, Lcom/honeyspace/ui/common/util/PackageUtils;->isAppEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/content/SharedPreferences;

    const-string v0, "com.sec.android.app.launcher.update.pref"

    const-wide/16 v8, -0x1

    invoke-interface {p1, v0, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    cmp-long p1, v10, v4

    if-lez p1, :cond_3

    goto :goto_2

    :cond_3
    cmp-long p1, v10, v8

    if-eqz p1, :cond_5

    sub-long/2addr v4, v10

    sget-object p1, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v8, 0x1

    invoke-virtual {p1, v8, v9}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v8

    cmp-long p1, v4, v8

    if-lez p1, :cond_4

    goto :goto_2

    :cond_4
    move p1, v3

    goto :goto_3

    :cond_5
    :goto_2
    move p1, v7

    :goto_3
    if-nez p1, :cond_7

    :cond_6
    if-eq v1, v7, :cond_8

    :cond_7
    move v3, v7

    :cond_8
    if-eqz v3, :cond_9

    invoke-virtual {p0}, Lcom/android/homescreen/settings/AboutPageActivity;->m()V

    goto :goto_4

    :cond_9
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/homescreen/settings/AboutPageActivity;->n(Ljava/lang/Integer;)V

    :goto_4
    return-void

    :cond_a
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_b
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_c
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_d
    move v1, v4

    :cond_e
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Missing required view with ID: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final l(Landroid/widget/TextView;I)V
    .locals 1

    if-eqz p1, :cond_1

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/widget/TextView;->getTextSize()F

    move-result p2

    :goto_0
    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->fontScale:F

    div-float/2addr p2, p0

    const v0, 0x3fa66666    # 1.3f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_1

    const/4 p0, 0x0

    mul-float/2addr p2, v0

    invoke-virtual {p1, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_1
    return-void
.end method

.method public final m()V
    .locals 4

    iget-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->p:Lq4/e1;

    if-nez v0, :cond_0

    new-instance v0, Lq4/e1;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "baseContext"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lq4/e1;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->p:Lq4/e1;

    :cond_0
    iget-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->p:Lq4/e1;

    if-eqz v0, :cond_2

    new-instance v1, Lq4/d;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lq4/d;-><init>(Lcom/android/homescreen/settings/AboutPageActivity;I)V

    iget-object p0, v0, Lq4/e1;->b:Ljava/lang/String;

    const-string v3, "startCheckUpdateAvailable"

    invoke-static {p0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object v1, v0, Lq4/e1;->g:Lum/a;

    iget-object p0, v0, Lq4/e1;->f:Lq4/d1;

    if-nez p0, :cond_1

    new-instance p0, Lq4/d1;

    invoke-direct {p0, v0, v2}, Lq4/d1;-><init>(Lq4/e1;I)V

    iput-object p0, v0, Lq4/e1;->f:Lq4/d1;

    :cond_1
    iget-object p0, v0, Lq4/e1;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    if-eqz p0, :cond_2

    iget-object v1, v0, Lq4/e1;->f:Lq4/d1;

    invoke-virtual {p0, v1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->setListener(Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;)V

    iget-object v0, v0, Lq4/e1;->a:Landroid/content/Context;

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/stub/SamsungAccountManager;->bindService(Landroid/content/Context;)V

    :cond_2
    return-void
.end method

.method public final n(Ljava/lang/Integer;)V
    .locals 9

    iget-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->m:Ly1/a;

    const/4 v1, 0x0

    const-string v2, "binding"

    if-eqz v0, :cond_a

    iget-object v0, v0, Ly1/a;->b:Ljava/lang/Object;

    check-cast v0, Ljl/a;

    iget-object v3, v0, Ljl/a;->p:Landroid/widget/ProgressBar;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    const/4 v3, 0x1

    const/4 v5, 0x0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne v6, v3, :cond_1

    goto :goto_2

    :cond_1
    :goto_0
    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-nez v6, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    move v3, v5

    :goto_2
    iget-object v6, v0, Ljl/a;->r:Landroidx/appcompat/widget/AppCompatButton;

    iget-object v7, v0, Ljl/a;->h:Landroid/widget/TextView;

    iget-object v0, v0, Ljl/a;->q:Landroidx/appcompat/widget/AppCompatButton;

    if-eqz v3, :cond_4

    const v1, 0x7f13001b

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    :cond_4
    if-nez p1, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v8, 0x2

    if-ne v3, v8, :cond_6

    const v1, 0x7f130020

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f130022

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v6, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    :cond_6
    :goto_3
    iget-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->m:Ly1/a;

    if-eqz v0, :cond_9

    iget-object v0, v0, Ly1/a;->b:Ljava/lang/Object;

    check-cast v0, Ljl/a;

    iget-object v1, v0, Ljl/a;->h:Landroid/widget/TextView;

    const v2, 0x7f13001d

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f130021

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Ljl/a;->r:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v0, Ljl/a;->q:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    :goto_4
    iget-object p0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->l:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-sharedPrefs>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-eqz p0, :cond_8

    const-string v0, "com.sec.android.app.launcher.update.pref"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :cond_7
    const-string p1, "com.sec.android.app.launcher.update_result_code.pref"

    invoke-interface {p0, p1, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_8
    return-void

    :cond_9
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_a
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/appcompat/app/a;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->n:Landroid/content/res/Configuration;

    const/4 v1, 0x0

    const-string v2, "oldConfig"

    if-eqz v0, :cond_2

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    iget v3, p1, Landroid/content/res/Configuration;->orientation:I

    if-eq v0, v3, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/homescreen/settings/AboutPageActivity;->k(Z)V

    :cond_0
    iget-object p0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->n:Landroid/content/res/Configuration;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Landroid/content/res/Configuration;->setTo(Landroid/content/res/Configuration;)V

    return-void

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 2

    const v0, 0x7f060007

    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    const v0, 0x7f13001e

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/homescreen/settings/AboutPageActivity;->k(Z)V

    new-instance v0, Landroid/content/res/Configuration;

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->n:Landroid/content/res/Configuration;

    invoke-super {p0, p1}, Lq4/i;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public final onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const/high16 v1, 0x7f0f0000

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const v0, 0x7f0a0021

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    const v0, 0x7f060006

    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p0, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public final onDestroy()V
    .locals 4

    invoke-super {p0}, Landroidx/appcompat/app/a;->onDestroy()V

    iget-object v0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->p:Lq4/e1;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v2, v0, Lq4/e1;->b:Ljava/lang/String;

    const-string v3, "unbindService"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, v0, Lq4/e1;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    iget-object v3, v0, Lq4/e1;->a:Landroid/content/Context;

    if-eqz v2, :cond_0

    invoke-virtual {v2, v3}, Lcom/honeyspace/common/stub/SamsungAccountManager;->unbindService(Landroid/content/Context;)V

    :cond_0
    iget-object v2, v0, Lq4/e1;->d:Lcom/honeyspace/common/stub/ExtukManager;

    if-eqz v2, :cond_1

    invoke-virtual {v2, v3}, Lcom/honeyspace/common/stub/ExtukManager;->unbindService(Landroid/content/Context;)V

    :cond_1
    iput-object v1, v0, Lq4/e1;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    iput-object v1, v0, Lq4/e1;->d:Lcom/honeyspace/common/stub/ExtukManager;

    iput-object v1, v0, Lq4/e1;->e:Lq4/d1;

    iput-object v1, v0, Lq4/e1;->f:Lq4/d1;

    iput-object v1, v0, Lq4/e1;->g:Lum/a;

    :cond_2
    iput-object v1, p0, Lcom/android/homescreen/settings/AboutPageActivity;->p:Lq4/e1;

    return-void
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-eq v0, v1, :cond_1

    const v1, 0x7f0a0021

    if-eq v0, v1, :cond_0

    invoke-super {p0, p1}, Lq4/i;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "launcherapps"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.content.pm.LauncherApps"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/content/pm/LauncherApps;

    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->className:Ljava/lang/String;

    invoke-direct {v0, v1, p0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p0, v1, v1}, Landroid/content/pm/LauncherApps;->startAppDetailsActivity(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/graphics/Rect;Landroid/os/Bundle;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
