.class public final Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;
.super Landroidx/appcompat/app/a;
.source "SourceFile"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity$a;
    }
.end annotation


# static fields
.field public static final synthetic j:I


# instance fields
.field public final e:Lmm/j;

.field public final h:Lmm/j;

.field public i:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroidx/appcompat/app/a;-><init>()V

    new-instance v0, Lg1/y;

    const/4 v1, 0x7

    invoke-direct {v0, v1, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->e:Lmm/j;

    new-instance v0, Lcom/android/homescreen/easyWidget/b;

    invoke-direct {v0, p0}, Lcom/android/homescreen/easyWidget/b;-><init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->h:Lmm/j;

    return-void
.end method


# virtual methods
.method public final h()I
    .locals 0

    iget-object p0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final onBackInvoked()V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "appWidgetId"

    invoke-virtual {p0}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->h()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 10

    invoke-super {p0, p1}, Landroidx/fragment/app/d0;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->h()I

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0d005d

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0a01d9

    invoke-static {v0, p1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    const-string v4, "Missing required view with ID: "

    if-eqz v3, :cond_f

    const v5, 0x7f0a0662

    invoke-static {v5, p1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_e

    const v5, 0x7f0a0236

    invoke-static {v5, v6}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    if-eqz v7, :cond_d

    const v5, 0x7f0a02c5

    invoke-static {v5, v6}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/LinearLayout;

    if-eqz v7, :cond_d

    const v5, 0x7f0a041c

    invoke-static {v5, v6}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/RadioButton;

    if-eqz v7, :cond_d

    const v5, 0x7f0a041b

    invoke-static {v5, v6}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/RadioGroup;

    if-eqz v7, :cond_d

    const v5, 0x7f0a041d

    invoke-static {v5, v6}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/RadioButton;

    if-eqz v7, :cond_d

    const v5, 0x7f0a05b3

    invoke-static {v5, v6}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/Switch;

    if-eqz v7, :cond_d

    const v5, 0x7f0a0661

    invoke-static {v5, v6}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/LinearLayout;

    if-eqz v7, :cond_d

    const v5, 0x7f0a066e

    invoke-static {v5, v6}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    if-eqz v7, :cond_d

    const v5, 0x7f0a066f

    invoke-static {v5, v6}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/SeekBar;

    if-eqz v7, :cond_d

    const v5, 0x7f0a0670

    invoke-static {v5, v6}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    if-eqz v7, :cond_d

    check-cast v6, Landroid/widget/ScrollView;

    const v5, 0x7f0a066c

    invoke-static {v5, p1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_e

    const v5, 0x7f0a0051

    invoke-static {v5, v6}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    if-eqz v7, :cond_c

    const v5, 0x7f0a0056

    invoke-static {v5, v6}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/ImageButton;

    if-eqz v8, :cond_c

    new-instance v4, Lfe/g;

    check-cast v6, Landroid/widget/LinearLayout;

    const/16 v5, 0xe

    invoke-direct {v4, v6, v7, v8, v5}, Lfe/g;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    check-cast p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    const-string v5, "binding.root"

    invoke-static {p1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->i:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    iget-object v5, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->h:Lmm/j;

    invoke-virtual {v5}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-virtual {p0}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->h()I

    move-result v6

    invoke-interface {v5, v6}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getEasyModeWidgetDataSource(I)Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    move-result-object v5

    invoke-virtual {p1, v5}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->setDataSource(Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;)V

    iget-object p1, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->i:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    const-string v5, "mSettingsView"

    if-eqz p1, :cond_b

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/a;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->i:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v6, Lp4/b;

    invoke-direct {v6, p0, v3}, Lp4/b;-><init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;Landroid/widget/FrameLayout;)V

    invoke-virtual {p1, v6}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object p1, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->i:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    if-eqz p1, :cond_9

    invoke-virtual {p0}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->h()I

    move-result v3

    iput v3, p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->h:I

    new-instance v3, Lp4/m;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "context"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v7, 0x1

    invoke-direct {v3, v6, v7}, Lp4/m;-><init>(Landroid/content/Context;Z)V

    iput-object v3, p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->e:Lp4/m;

    iget v6, p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->h:I

    iget-object v8, p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->o:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    const-string v9, "dataSource"

    if-eqz v8, :cond_8

    invoke-virtual {v3, v8, v6}, Lp4/m;->b(Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v3, "findViewById(R.id.easy_mode_widget_preview)"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->k:Landroid/widget/FrameLayout;

    iget-object v0, p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->n:Landroid/widget/RadioGroup;

    if-eqz v0, :cond_7

    new-instance v3, Lp4/c;

    invoke-direct {v3, p1}, Lp4/c;-><init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;)V

    invoke-virtual {v0, v3}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    iget-object v0, p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->j:Landroid/widget/SeekBar;

    if-eqz v0, :cond_6

    new-instance v3, Lp4/h;

    invoke-direct {v3, p1}, Lp4/h;-><init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;)V

    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    iget-object v0, p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->l:Landroid/widget/Switch;

    const-string v3, "darkSwitch"

    if-eqz v0, :cond_5

    new-instance v6, Lp4/d;

    invoke-direct {v6, v2, p1}, Lp4/d;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v6}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-object v0, p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->m:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_4

    new-instance v2, Le2/a;

    const/4 v6, 0x2

    invoke-direct {v2, v6, p1}, Le2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->l:Landroid/widget/Switch;

    if-eqz v0, :cond_3

    iget-object p1, p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->o:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getDarkModeMatch()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Switch;->setChecked(Z)V

    iget-object p1, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->i:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->d()V

    iget-object p1, v4, Lfe/g;->j:Ljava/lang/Object;

    check-cast p1, Landroid/widget/ImageButton;

    new-instance v0, Le2/a;

    invoke-direct {v0, v7, p0}, Le2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_1
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    const-string p0, "darkSwitchContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    const-string p0, "seekBar"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    const-string p0, "themeRadioGroup"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_8
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_9
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_a
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_b
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_c
    invoke-virtual {v6}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v5}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/NullPointerException;

    invoke-virtual {v4, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_d
    invoke-virtual {v6}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v5}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/NullPointerException;

    invoke-virtual {v4, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_e
    move v0, v5

    :cond_f
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/NullPointerException;

    invoke-virtual {v4, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final onPause()V
    .locals 1

    invoke-super {p0}, Landroidx/fragment/app/d0;->onPause()V

    invoke-virtual {p0}, Landroid/app/Activity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V

    return-void
.end method

.method public final onResume()V
    .locals 2

    invoke-super {p0}, Landroidx/fragment/app/d0;->onResume()V

    invoke-virtual {p0}, Landroid/app/Activity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1, p0}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    return-void
.end method

.method public final onStop()V
    .locals 0

    invoke-super {p0}, Landroidx/appcompat/app/a;->onStop()V

    iget-object p0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->i:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->c()V

    return-void

    :cond_0
    const-string p0, "mSettingsView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
