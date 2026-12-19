.class public final Lcom/android/homescreen/settings/MinusOnePageSettingActivity;
.super Lq4/t;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# static fields
.field public static final synthetic u:I


# instance fields
.field public ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final m:Ljava/lang/String;

.field public minusOnePageUtils:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public n:Lw8/h;

.field public o:Landroid/widget/LinearLayout;

.field public final p:Lcl/i;

.field public q:Z

.field public final r:Ljava/util/ArrayList;

.field public final s:Ljava/util/ArrayList;

.field public saLogging:Lcom/honeyspace/common/log/SALogging;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public t:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lq4/t;-><init>(I)V

    const-string v0, "MinusOnePageSettingActivity"

    iput-object v0, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->m:Ljava/lang/String;

    new-instance v0, Lcl/i;

    invoke-direct {v0}, Lcl/i;-><init>()V

    iput-object v0, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->p:Lcl/i;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->r:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->s:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->m:Ljava/lang/String;

    return-object p0
.end method

.method public final k(Z)V
    .locals 9

    iget-object p0, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->o:Landroid/widget/LinearLayout;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const-string v4, "getChildAt(index)"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, p1}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_2

    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-static {v7, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Landroid/view/View;->setEnabled(Z)V

    instance-of v8, v7, Landroid/widget/ImageView;

    if-eqz v8, :cond_1

    if-eqz p1, :cond_0

    const/16 v8, 0xff

    goto :goto_2

    :cond_0
    const/16 v8, 0x66

    :goto_2
    check-cast v7, Landroid/widget/ImageView;

    invoke-virtual {v7}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void

    :cond_4
    const-string p0, "selector"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final l(Ljava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->s:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v1, 0x1

    if-ltz v1, :cond_1

    check-cast v2, Lq4/c0;

    iget-object v4, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->r:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/appcompat/widget/AppCompatRadioButton;

    iget-object v2, v2, Lq4/c0;->a:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v5, "componentName.packageName"

    invoke-static {v2, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iput v1, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->t:I

    :cond_0
    invoke-virtual {v4, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    move v1, v3

    goto :goto_0

    :cond_1
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :cond_2
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->r:Ljava/util/ArrayList;

    iget v2, v0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->t:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/appcompat/widget/AppCompatRadioButton;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    goto :goto_0

    :cond_0
    move-object v4, v2

    :goto_0
    const-string v5, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iput v4, v0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->t:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/appcompat/widget/AppCompatRadioButton;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget v1, v0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->t:I

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lq4/f0;

    invoke-direct {v8, v0, v1, v2}, Lq4/f0;-><init>(Lcom/android/homescreen/settings/MinusOnePageSettingActivity;ILkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const-string v5, "com.sec.android.app.launcher.prefs"

    invoke-virtual {v0, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    iget-object v6, v0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->s:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq4/c0;

    iget-object v1, v1, Lq4/c0;->a:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v7, "minus_one_page_changed_app"

    invoke-interface {v5, v7, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v7, v0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz v7, :cond_2

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    const-string v1, "applicationContext"

    invoke-static {v8, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "601"

    const-string v10, "6019"

    const-wide/16 v11, 0x0

    iget v0, v0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->t:I

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "appDataList[checkedIndex]"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lq4/c0;

    iget-object v0, v0, Lq4/c0;->a:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "componentName.packageName"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "com.google.android.googlequicksearchbox"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "2"

    if-eqz v0, :cond_1

    const-string v0, "1"

    move-object v13, v0

    goto :goto_1

    :cond_1
    move-object v13, v1

    :goto_1
    new-array v0, v4, [Lmm/f;

    new-instance v2, Lmm/f;

    const-string v4, "Location"

    invoke-direct {v2, v4, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v2, v0, v3

    invoke-static {v0}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object v14

    const/16 v15, 0x8

    const/16 v16, 0x0

    invoke-static/range {v7 .. v16}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :cond_2
    const-string v0, "saLogging"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->n:Lw8/h;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lw8/h;->i:Ljava/lang/Object;

    check-cast v0, Landroid/widget/ScrollView;

    const-string v1, "binding.minusOnePageSettingScrollview"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->p:Lcl/i;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, v0}, Lcl/i;->a(Landroid/app/Activity;Landroid/view/View;)V

    invoke-super {p0, p1}, Landroidx/appcompat/app/a;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void

    :cond_0
    const-string p0, "binding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 19

    move-object/from16 v1, p0

    invoke-super/range {p0 .. p1}, Lq4/i;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual/range {p0 .. p0}, Lq4/i;->i()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, v1, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->q:Z

    iget-object v2, v1, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->s:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v0, v1, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->minusOnePageUtils:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    const/4 v3, 0x0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->getResourceData()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    new-instance v5, Lq4/c0;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getAppName()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Lq4/c0;-><init>(Landroid/content/ComponentName;Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getComponentName()Landroid/content/ComponentName;

    move-result-object v5

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getAppName()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "initAppData - "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-static {v0}, Lw8/h;->f(Landroid/view/LayoutInflater;)Lw8/h;

    move-result-object v0

    iput-object v0, v1, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->n:Lw8/h;

    iget-object v4, v0, Lw8/h;->l:Ljava/lang/Object;

    check-cast v4, Landroidx/appcompat/widget/Toolbar;

    const v5, 0x7f13015c

    invoke-virtual {v1, v5}, Landroid/app/Activity;->setTitle(I)V

    invoke-virtual {v1, v4}, Landroidx/appcompat/app/a;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    invoke-virtual {v4, v5}, Lf/b;->n(Z)V

    :cond_1
    iget-object v4, v0, Lw8/h;->k:Ljava/lang/Object;

    check-cast v4, Landroidx/appcompat/widget/SeslSwitchBar;

    iget-boolean v6, v1, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->q:Z

    invoke-virtual {v4, v6}, Landroidx/appcompat/widget/SeslSwitchBar;->setChecked(Z)V

    iget-object v4, v0, Lw8/h;->k:Ljava/lang/Object;

    check-cast v4, Landroidx/appcompat/widget/SeslSwitchBar;

    new-instance v6, Lq4/b0;

    const/4 v7, 0x0

    invoke-direct {v6, v1, v7}, Lq4/b0;-><init>(Landroidx/appcompat/app/a;I)V

    invoke-virtual {v4, v6}, Landroidx/appcompat/widget/SeslSwitchBar;->a(Landroidx/appcompat/widget/x3;)V

    iget-object v0, v0, Lw8/h;->j:Ljava/lang/Object;

    check-cast v0, Landroid/widget/LinearLayout;

    const-string v4, "it"

    invoke-static {v0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v1, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->o:Landroid/widget/LinearLayout;

    const/16 v4, 0xf

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->semSetRoundedCorners(I)V

    const v6, 0x7f06011e

    invoke-virtual {v1, v6}, Landroid/content/Context;->getColor(I)I

    move-result v6

    invoke-virtual {v0, v4, v6}, Landroid/widget/LinearLayout;->semSetRoundedCornerColor(II)V

    iget-object v4, v1, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->r:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    move v8, v7

    :goto_1
    if-ge v8, v6, :cond_8

    const-string v0, "addSelectorItem"

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v9, 0x7f0d00bb

    invoke-virtual {v0, v9, v3, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const v9, 0x7f0a048b

    invoke-static {v9, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v10

    move-object v13, v10

    check-cast v13, Landroid/widget/ImageView;

    if-eqz v13, :cond_7

    move-object v14, v0

    check-cast v14, Landroid/widget/LinearLayout;

    const v9, 0x7f0a048d

    invoke-static {v9, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v10

    move-object v15, v10

    check-cast v15, Landroidx/appcompat/widget/AppCompatRadioButton;

    if-eqz v15, :cond_7

    const v9, 0x7f0a048e

    invoke-static {v9, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v10

    move-object/from16 v16, v10

    check-cast v16, Landroid/widget/TextView;

    if-eqz v16, :cond_7

    new-instance v9, Lw8/h;

    const/16 v17, 0xb

    const/16 v18, 0x0

    move-object v11, v9

    move-object v12, v14

    invoke-direct/range {v11 .. v18}, Lw8/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v10, "appDataList[index]"

    invoke-static {v0, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lq4/c0;

    iget-object v10, v9, Lw8/h;->l:Ljava/lang/Object;

    check-cast v10, Landroid/widget/TextView;

    iget-object v11, v0, Lq4/c0;->a:Landroid/content/ComponentName;

    iget-object v0, v0, Lq4/c0;->b:Ljava/lang/String;

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v9, Lw8/h;->k:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v11}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v10, "packageManager\n         \u2026omponentName.packageName)"

    invoke-static {v0, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v10, v9, Lw8/h;->i:Ljava/lang/Object;

    check-cast v10, Landroid/widget/ImageView;

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_2
    sget-object v0, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v10

    const-string v12, "applicationContext"

    invoke-static {v10, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "data.componentName.packageName"

    invoke-static {v11, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v10, v11}, Lcom/honeyspace/ui/common/util/PackageUtils;->isAppEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, v9, Lw8/h;->j:Ljava/lang/Object;

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, v9, Lw8/h;->j:Ljava/lang/Object;

    check-cast v0, Landroid/widget/LinearLayout;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v0, v10}, Landroid/view/View;->setAlpha(F)V

    goto :goto_3

    :cond_2
    iget-object v0, v9, Lw8/h;->j:Ljava/lang/Object;

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, v9, Lw8/h;->j:Ljava/lang/Object;

    check-cast v0, Landroid/widget/LinearLayout;

    const v10, 0x3e99999a    # 0.3f

    invoke-virtual {v0, v10}, Landroid/view/View;->setAlpha(F)V

    :goto_3
    iget-object v0, v9, Lw8/h;->j:Ljava/lang/Object;

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v0, v10}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v9, Lw8/h;->j:Ljava/lang/Object;

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->o:Landroid/widget/LinearLayout;

    const-string v10, "selector"

    if-eqz v0, :cond_6

    iget-object v9, v9, Lw8/h;->j:Ljava/lang/Object;

    check-cast v9, Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v0, v6, -0x1

    if-eq v8, v0, :cond_5

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v9, 0x7f0d00ba

    invoke-virtual {v0, v9, v3, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    check-cast v0, Landroid/widget/LinearLayout;

    iget-object v9, v1, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->o:Landroid/widget/LinearLayout;

    if-eqz v9, :cond_3

    invoke-virtual {v9, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_4

    :cond_3
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_4
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "rootView"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    :goto_4
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    :cond_6
    invoke-static {v10}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_7
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_8
    iget-boolean v0, v1, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->q:Z

    invoke-virtual {v1, v0}, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->k(Z)V

    invoke-virtual/range {p0 .. p0}, Lq4/i;->i()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPageContents()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v2, Lq4/e0;

    invoke-direct {v2, v1, v3}, Lq4/e0;-><init>(Lcom/android/homescreen/settings/MinusOnePageSettingActivity;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    iget-object v0, v1, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->n:Lw8/h;

    const-string v2, "binding"

    if-eqz v0, :cond_a

    iget-object v0, v0, Lw8/h;->i:Ljava/lang/Object;

    check-cast v0, Landroid/widget/ScrollView;

    const-string v4, "binding.minusOnePageSettingScrollview"

    invoke-static {v0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, v1, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->p:Lcl/i;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v0}, Lcl/i;->a(Landroid/app/Activity;Landroid/view/View;)V

    iget-object v0, v1, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->n:Lw8/h;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lw8/h;->d()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/a;->setContentView(Landroid/view/View;)V

    return-void

    :cond_9
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_a
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_b
    const-string v0, "minusOnePageUtils"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public final onResume()V
    .locals 1

    invoke-super {p0}, Landroidx/fragment/app/d0;->onResume()V

    invoke-virtual {p0}, Lq4/i;->i()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPageContents()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->l(Ljava/lang/String;)V

    return-void
.end method
