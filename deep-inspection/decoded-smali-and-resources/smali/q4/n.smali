.class public final Lq4/n;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;


# direct methods
.method public constructor <init>(Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lq4/n;->e:Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lq4/n;

    iget-object p0, p0, Lq4/n;->e:Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

    invoke-direct {p1, p0, p2}, Lq4/n;-><init>(Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lq4/n;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lq4/n;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lq4/n;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lq4/n;->e:Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

    invoke-virtual {p0}, Lq4/i;->i()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getCoverMainSync()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-ne p1, v1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    iget-object v2, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    const/4 v3, 0x0

    const-string v4, "binding"

    if-eqz v2, :cond_1b

    iget-object v5, v2, Lw8/c0;->p:Ljava/lang/Object;

    check-cast v5, Landroidx/appcompat/widget/Toolbar;

    const v6, 0x7f13009e

    invoke-virtual {p0, v6}, Landroid/app/Activity;->setTitle(I)V

    invoke-virtual {p0, v5}, Landroidx/appcompat/app/a;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v5, v1}, Lf/b;->n(Z)V

    :cond_1
    iget-object v5, v2, Lw8/c0;->n:Ljava/lang/Object;

    check-cast v5, Landroid/widget/LinearLayout;

    const-string v6, "coverMainSyncPreview"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Lq4/i;->j(Landroid/widget/LinearLayout;)V

    iget-object v5, v2, Lw8/c0;->c:Ljava/lang/Object;

    check-cast v5, Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v5, v1}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v5}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    const/16 v7, 0x66

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/16 v6, 0x1f4

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setWidth(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v5

    invoke-interface {v5}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Display;->getRotation()I

    move-result v5

    iget-object v6, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    const-string v7, "deviceStatusSource"

    if-eqz v6, :cond_1a

    invoke-interface {v6, v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v6

    iget-object v8, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->o:Lmm/j;

    if-eqz v6, :cond_3

    rem-int/lit8 v5, v5, 0x2

    if-nez v5, :cond_2

    const v5, 0x7f09006a

    goto :goto_1

    :cond_2
    const v5, 0x7f09006b

    :goto_1
    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v8}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v9}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v9

    invoke-virtual {v6, v5, v9, v1}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v5

    goto :goto_4

    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v6

    if-eqz v6, :cond_5

    rem-int/lit8 v5, v5, 0x2

    if-nez v5, :cond_4

    const v5, 0x7f09006c

    goto :goto_2

    :cond_4
    const v5, 0x7f09006d

    :goto_2
    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v8}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v9}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v9

    invoke-virtual {v6, v5, v9, v1}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v5

    goto :goto_4

    :cond_5
    rem-int/lit8 v5, v5, 0x2

    if-nez v5, :cond_6

    const v5, 0x7f09006e

    goto :goto_3

    :cond_6
    const v5, 0x7f09006f

    :goto_3
    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v8}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v9}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v9

    invoke-virtual {v6, v5, v9, v1}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v5

    :goto_4
    iget-object v6, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v6, :cond_19

    iget-object v6, v6, Lw8/c0;->o:Ljava/lang/Object;

    check-cast v6, Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    float-to-int v5, v5

    iput v5, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v6, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v6, :cond_18

    iget-object v6, v6, Lw8/c0;->n:Ljava/lang/Object;

    check-cast v6, Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    iput v5, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget-object v6, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    if-eqz v6, :cond_17

    invoke-interface {v6, v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v6

    if-eqz v6, :cond_7

    const v6, 0x7f090068

    goto :goto_5

    :cond_7
    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v6

    if-eqz v6, :cond_8

    const v6, 0x7f090069

    goto :goto_5

    :cond_8
    const v6, 0x7f090067

    :goto_5
    invoke-virtual {v8}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v7}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v7

    invoke-virtual {v5, v6, v7, v1}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v5

    float-to-int v5, v5

    iget-object v6, v2, Lw8/c0;->d:Ljava/lang/Object;

    check-cast v6, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f070129

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    invoke-virtual {v6, v5, v7, v5, v0}, Landroid/view/View;->setPadding(IIII)V

    iget-object v2, v2, Lw8/c0;->e:Ljava/lang/Object;

    check-cast v2, Landroid/widget/TextView;

    const-string v5, "coverMainSyncHelpLastBackup"

    invoke-static {v2, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, ""

    if-eqz p1, :cond_f

    const v6, 0x7f130202

    :try_start_0
    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v8, "yyyy/MM/dd"

    invoke-direct {v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lq4/i;->i()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getCoverMainSyncTime()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v8

    if-eqz v8, :cond_9

    invoke-interface {v8}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_a

    :cond_9
    move-object v8, v5

    :cond_a
    invoke-virtual {v7, v8}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v7

    invoke-static {p0}, Landroid/text/format/DateFormat;->getMediumDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v8

    new-array v9, v1, [Ljava/lang/Object;

    if-eqz v7, :cond_b

    invoke-virtual {v8, v7}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    goto :goto_6

    :cond_b
    move-object v7, v3

    :goto_6
    if-nez v7, :cond_c

    move-object v7, v5

    :cond_c
    aput-object v7, v9, v0

    invoke-virtual {p0, v6, v9}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_8

    :catch_0
    new-array v7, v1, [Ljava/lang/Object;

    invoke-virtual {p0}, Lq4/i;->i()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getCoverMainSyncTime()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v8

    if-eqz v8, :cond_e

    invoke-interface {v8}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_d

    goto :goto_7

    :cond_d
    move-object v5, v8

    :cond_e
    :goto_7
    aput-object v5, v7, v0

    invoke-virtual {p0, v6, v7}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_8
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_9

    :cond_f
    const/4 v0, 0x4

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_9
    invoke-virtual {p0, p1, v1}, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->k(ZZ)V

    const v0, 0x7f06008c

    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    const-string v1, "binding.coverMainSyncOnText"

    const-string v2, "binding.coverMainSyncOffText"

    if-eqz p1, :cond_13

    iget-object p1, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz p1, :cond_12

    iget-object p1, p1, Lw8/c0;->m:Ljava/lang/Object;

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz p1, :cond_11

    iget-object p1, p1, Lw8/c0;->m:Ljava/lang/Object;

    check-cast p1, Landroid/widget/TextView;

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->m(Landroid/widget/TextView;)V

    iget-object p0, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz p0, :cond_10

    iget-object p0, p0, Lw8/c0;->j:Ljava/lang/Object;

    check-cast p0, Landroid/widget/TextView;

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->l(Landroid/widget/TextView;)V

    goto :goto_a

    :cond_10
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_11
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_12
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_13
    iget-object p1, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz p1, :cond_16

    iget-object p1, p1, Lw8/c0;->j:Ljava/lang/Object;

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz p1, :cond_15

    iget-object p1, p1, Lw8/c0;->j:Ljava/lang/Object;

    check-cast p1, Landroid/widget/TextView;

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->m(Landroid/widget/TextView;)V

    iget-object p0, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz p0, :cond_14

    iget-object p0, p0, Lw8/c0;->m:Ljava/lang/Object;

    check-cast p0, Landroid/widget/TextView;

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->l(Landroid/widget/TextView;)V

    :goto_a
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_14
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_15
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_16
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_17
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_18
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_19
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_1a
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_1b
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method
