.class public final Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;
.super Lq4/t;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# instance fields
.field public deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeySpaceComponentManager:Lq8/g;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final m:Ljava/lang/String;

.field public n:Lw8/c0;

.field public final o:Lmm/j;

.field public final p:Lcl/i;

.field public saLogging:Lcom/honeyspace/common/log/SALogging;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lq4/t;-><init>(I)V

    const-string v0, "CoverMainSyncSettingsActivity"

    iput-object v0, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->m:Ljava/lang/String;

    new-instance v0, Lg1/y;

    const/16 v1, 0x9

    invoke-direct {v0, v1, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->o:Lmm/j;

    new-instance v0, Lcl/i;

    invoke-direct {v0}, Lcl/i;-><init>()V

    iput-object v0, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->p:Lcl/i;

    return-void
.end method

.method public static l(Landroid/widget/TextView;)V
    .locals 3

    const-string v0, "sec"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    const/16 v2, 0x190

    invoke-static {v0, v2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v0

    const-string v1, "create(Typeface.create(\"\u2026face.NORMAL), 400, false)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public static m(Landroid/widget/TextView;)V
    .locals 3

    const-string v0, "sec"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    const/16 v2, 0x258

    invoke-static {v0, v2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v0

    const-string v1, "create(Typeface.create(\"\u2026face.NORMAL), 600, false)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->m:Ljava/lang/String;

    return-object p0
.end method

.method public final k(ZZ)V
    .locals 11

    const/4 v0, 0x0

    if-nez p2, :cond_2

    iget-object v1, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz v1, :cond_1

    const-string v3, "707"

    if-eqz p1, :cond_0

    const-string p2, "7047"

    goto :goto_0

    :cond_0
    const-string p2, "7048"

    :goto_0
    move-object v4, p2

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x38

    const/4 v10, 0x0

    move-object v2, p0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto :goto_1

    :cond_1
    const-string p0, "saLogging"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_1
    iget-object p2, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    const-string v1, "binding"

    if-eqz p2, :cond_a

    iget-object p2, p2, Lw8/c0;->l:Ljava/lang/Object;

    check-cast p2, Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {p2, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget-object p2, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz p2, :cond_9

    iget-object p2, p2, Lw8/c0;->i:Ljava/lang/Object;

    check-cast p2, Landroidx/appcompat/widget/AppCompatRadioButton;

    xor-int/lit8 v2, p1, 0x1

    invoke-virtual {p2, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string v2, "applicationContext"

    invoke-static {p2, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p2, p2, 0x30

    const/16 v2, 0x20

    if-ne p2, v2, :cond_3

    const/4 p2, 0x1

    goto :goto_2

    :cond_3
    const/4 p2, 0x0

    :goto_2
    sget-object v2, La4/i;->l:La4/i;

    if-eqz p2, :cond_6

    if-eqz p1, :cond_4

    const-string p2, "cover_mirroring_settings_sync_on_dark.json"

    goto :goto_3

    :cond_4
    const-string p2, "cover_mirroring_settings_sync_off_dark.json"

    :goto_3
    iget-object v3, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v3, :cond_5

    iget-object v1, v3, Lw8/c0;->o:Ljava/lang/Object;

    check-cast v1, Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v1, p2}, Lcom/airbnb/lottie/LottieAnimationView;->setAnimation(Ljava/lang/String;)V

    iget-object p2, v1, Lcom/airbnb/lottie/LottieAnimationView;->t:Ljava/util/HashSet;

    invoke-virtual {p2, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object p2, v1, Lcom/airbnb/lottie/LottieAnimationView;->n:La4/x;

    invoke-virtual {p2}, La4/x;->i()V

    goto :goto_5

    :cond_5
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_6
    if-eqz p1, :cond_7

    const-string p2, "cover_mirroring_settings_sync_on_light.json"

    goto :goto_4

    :cond_7
    const-string p2, "cover_mirroring_settings_sync_off_light.json"

    :goto_4
    iget-object v3, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v3, :cond_8

    iget-object v1, v3, Lw8/c0;->o:Ljava/lang/Object;

    check-cast v1, Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v1, p2}, Lcom/airbnb/lottie/LottieAnimationView;->setAnimation(Ljava/lang/String;)V

    iget-object p2, v1, Lcom/airbnb/lottie/LottieAnimationView;->t:Ljava/util/HashSet;

    invoke-virtual {p2, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object p2, v1, Lcom/airbnb/lottie/LottieAnimationView;->n:La4/x;

    invoke-virtual {p2}, La4/x;->i()V

    :goto_5
    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lq4/p;

    invoke-direct {v4, p0, p1, v0}, Lq4/p;-><init>(Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;ZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_8
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_9
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_a
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 6

    if-eqz p2, :cond_0

    const p2, 0x7f06008c

    goto :goto_0

    :cond_0
    const p2, 0x7f06008d

    :goto_0
    invoke-virtual {p0, p2}, Landroid/content/Context;->getColor(I)I

    move-result p2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_1

    :cond_1
    move-object p1, v0

    :goto_1
    const-string v1, "binding.coverMainSyncOnText"

    const-string v2, "binding.coverMainSyncOffText"

    const-string v3, "binding"

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const v5, 0x7f0a0176

    if-ne v4, v5, :cond_6

    iget-object p1, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz p1, :cond_5

    iget-object p1, p1, Lw8/c0;->m:Ljava/lang/Object;

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz p1, :cond_4

    iget-object p1, p1, Lw8/c0;->j:Ljava/lang/Object;

    check-cast p1, Landroid/widget/TextView;

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->m(Landroid/widget/TextView;)V

    iget-object p0, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz p0, :cond_3

    iget-object p0, p0, Lw8/c0;->m:Ljava/lang/Object;

    check-cast p0, Landroid/widget/TextView;

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->l(Landroid/widget/TextView;)V

    goto :goto_3

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_4
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_6
    :goto_2
    if-nez p1, :cond_7

    goto :goto_3

    :cond_7
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const v4, 0x7f0a0173

    if-ne p1, v4, :cond_b

    iget-object p1, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz p1, :cond_a

    iget-object p1, p1, Lw8/c0;->j:Ljava/lang/Object;

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz p1, :cond_9

    iget-object p1, p1, Lw8/c0;->m:Ljava/lang/Object;

    check-cast p1, Landroid/widget/TextView;

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->m(Landroid/widget/TextView;)V

    iget-object p0, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz p0, :cond_8

    iget-object p0, p0, Lw8/c0;->j:Ljava/lang/Object;

    check-cast p0, Landroid/widget/TextView;

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->l(Landroid/widget/TextView;)V

    goto :goto_3

    :cond_8
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_9
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_a
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_b
    :goto_3
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 8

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

    const v3, 0x7f0a0173

    if-ne v2, v3, :cond_2

    invoke-virtual {p0, v1, v1}, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->k(ZZ)V

    goto :goto_3

    :cond_2
    :goto_1
    if-nez p1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const v3, 0x7f0a0176

    if-ne v2, v3, :cond_4

    const/4 p1, 0x1

    invoke-virtual {p0, p1, v1}, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->k(ZZ)V

    goto :goto_3

    :cond_4
    :goto_2
    if-nez p1, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const v1, 0x7f0a016d

    if-ne p1, v1, :cond_6

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lq4/o;

    invoke-direct {v5, p0, v0}, Lq4/o;-><init>(Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_6
    :goto_3
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lw8/c0;->q:Ljava/lang/Object;

    check-cast v0, Landroid/widget/ScrollView;

    const-string v1, "binding.coverMainSyncView"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->p:Lcl/i;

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
    .locals 29

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Lq4/i;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d0040

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a00ca

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Landroid/widget/LinearLayout;

    if-eqz v7, :cond_7

    const v2, 0x7f0a016d

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object v8, v4

    check-cast v8, Landroidx/appcompat/widget/AppCompatButton;

    if-eqz v8, :cond_7

    const v2, 0x7f0a016e

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Landroid/widget/LinearLayout;

    if-eqz v9, :cond_7

    const v2, 0x7f0a016f

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object v10, v4

    check-cast v10, Landroid/widget/TextView;

    if-eqz v10, :cond_7

    const v2, 0x7f0a0170

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Landroid/widget/TextView;

    if-eqz v11, :cond_7

    const v2, 0x7f0a0171

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object v12, v4

    check-cast v12, Landroid/widget/LinearLayout;

    if-eqz v12, :cond_7

    const v2, 0x7f0a0172

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object v13, v4

    check-cast v13, Landroid/widget/LinearLayout;

    if-eqz v13, :cond_7

    const v2, 0x7f0a0173

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object v14, v4

    check-cast v14, Landroidx/appcompat/widget/AppCompatRadioButton;

    if-eqz v14, :cond_7

    const v2, 0x7f0a0174

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object v15, v4

    check-cast v15, Landroid/widget/TextView;

    if-eqz v15, :cond_7

    const v2, 0x7f0a0175

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object/from16 v16, v4

    check-cast v16, Landroid/widget/LinearLayout;

    if-eqz v16, :cond_7

    const v2, 0x7f0a0176

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object/from16 v17, v4

    check-cast v17, Landroidx/appcompat/widget/AppCompatRadioButton;

    if-eqz v17, :cond_7

    const v2, 0x7f0a0177

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object/from16 v18, v4

    check-cast v18, Landroid/widget/TextView;

    if-eqz v18, :cond_7

    const v2, 0x7f0a0178

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object/from16 v19, v4

    check-cast v19, Landroid/widget/LinearLayout;

    if-eqz v19, :cond_7

    const v2, 0x7f0a0179

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object/from16 v20, v4

    check-cast v20, Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v20, :cond_7

    const v2, 0x7f0a017a

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object/from16 v21, v4

    check-cast v21, Landroidx/appcompat/widget/Toolbar;

    if-eqz v21, :cond_7

    const v2, 0x7f0a017b

    invoke-static {v2, v1}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    move-object/from16 v22, v4

    check-cast v22, Landroid/widget/ScrollView;

    if-eqz v22, :cond_7

    new-instance v2, Lw8/c0;

    move-object v5, v2

    move-object v6, v1

    check-cast v6, Landroid/widget/LinearLayout;

    invoke-direct/range {v5 .. v22}, Lw8/c0;-><init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/AppCompatButton;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/AppCompatRadioButton;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/AppCompatRadioButton;Landroid/widget/TextView;Landroid/widget/LinearLayout;Lcom/airbnb/lottie/LottieAnimationView;Landroidx/appcompat/widget/Toolbar;Landroid/widget/ScrollView;)V

    iput-object v2, v0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v23

    const/16 v24, 0x0

    const/16 v25, 0x0

    new-instance v1, Lq4/n;

    invoke-direct {v1, v0, v3}, Lq4/n;-><init>(Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;Lkotlin/coroutines/Continuation;)V

    const/16 v27, 0x3

    const/16 v28, 0x0

    move-object/from16 v26, v1

    invoke-static/range {v23 .. v28}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v1, v0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    const-string v2, "binding"

    if-eqz v1, :cond_6

    iget-object v1, v1, Lw8/c0;->l:Ljava/lang/Object;

    check-cast v1, Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v1, :cond_5

    iget-object v1, v1, Lw8/c0;->i:Ljava/lang/Object;

    check-cast v1, Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v1, :cond_4

    iget-object v1, v1, Lw8/c0;->l:Ljava/lang/Object;

    check-cast v1, Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {v1, v0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-object v1, v0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v1, :cond_3

    iget-object v1, v1, Lw8/c0;->i:Ljava/lang/Object;

    check-cast v1, Landroidx/appcompat/widget/AppCompatRadioButton;

    invoke-virtual {v1, v0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-object v1, v0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v1, :cond_2

    iget-object v1, v1, Lw8/c0;->c:Ljava/lang/Object;

    check-cast v1, Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v1, :cond_1

    iget-object v1, v1, Lw8/c0;->q:Ljava/lang/Object;

    check-cast v1, Landroid/widget/ScrollView;

    const-string v4, "binding.coverMainSyncView"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, v0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->p:Lcl/i;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v1}, Lcl/i;->a(Landroid/app/Activity;Landroid/view/View;)V

    iget-object v1, v0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v1, :cond_0

    iget-object v1, v1, Lw8/c0;->a:Ljava/lang/Object;

    check-cast v1, Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/a;->setContentView(Landroid/view/View;)V

    return-void

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_6
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_7
    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
