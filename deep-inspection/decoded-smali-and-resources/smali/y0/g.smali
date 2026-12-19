.class public final Ly0/g;
.super Landroid/os/Handler;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Ly0/g;->a:I

    iput-object p2, p0, Ly0/g;->b:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;Landroid/os/Looper;)V
    .locals 1

    const/16 v0, 0x8

    iput v0, p0, Ly0/g;->a:I

    .line 3
    iput-object p1, p0, Ly0/g;->b:Ljava/lang/Object;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/os/Looper;I)V
    .locals 0

    .line 2
    iput p3, p0, Ly0/g;->a:I

    iput-object p1, p0, Ly0/g;->b:Ljava/lang/Object;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final dispatchMessage(Landroid/os/Message;)V
    .locals 3

    iget v0, p0, Ly0/g;->a:I

    iget-object v1, p0, Ly0/g;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    return-void

    :pswitch_0
    const-string p0, "msg"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p0, p1, Landroid/os/Message;->what:I

    if-nez p0, :cond_0

    check-cast v1, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

    iget-object p0, v1, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->h:Llk/a;

    check-cast p0, Llk/t;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Llk/k;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Llk/k;-><init>(Llk/t;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    new-instance p1, Llk/l;

    invoke-direct {p1, v0}, Llk/l;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->catch(Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type kotlinx.coroutines.flow.Flow<com.honeyspace.ui.common.Outcome<kotlin.Pair<com.honeyspace.sdk.source.entity.ComponentKey, kotlin.Int>>>"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Lsk/f;

    invoke-direct {p1, v1, v0}, Lsk/f;-><init>(Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {v1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void

    :pswitch_1
    iget p0, p1, Landroid/os/Message;->what:I

    if-nez p0, :cond_1

    check-cast v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;

    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Landroid/app/Activity;

    sget p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->F:I

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "FromPanel"

    iget-boolean v2, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->y:Z

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v0, ":settings:fragment_args_key"

    iget-object v1, v1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->B:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const v0, 0x8000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final handleMessage(Landroid/os/Message;)V
    .locals 9

    iget v0, p0, Ly0/g;->a:I

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x2

    const/4 v3, 0x0

    iget-object v4, p0, Ly0/g;->b:Ljava/lang/Object;

    const/4 v5, 0x1

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    return-void

    :pswitch_0
    iget p0, p1, Landroid/os/Message;->what:I

    if-ne p0, v5, :cond_1

    check-cast v4, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgeScreenSettingsMain;

    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    sget p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/EdgeScreenSettingsMain;->n:I

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startService : launchCocktailFromPanel "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "Edge.EdgeScreenSettingsMain"

    invoke-static {v4, p1, v0}, Loc/a;->C(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    new-instance p0, Landroid/content/Intent;

    const-class p1, Lcom/samsung/app/honeyspace/edge/CocktailBarService;

    invoke-direct {p0, v4, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4, p0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v5}, Lzn/a;->a0(Landroid/content/Context;I)V

    goto :goto_0

    :cond_0
    invoke-virtual {v4}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v3}, Lzn/a;->a0(Landroid/content/Context;I)V

    :cond_1
    :goto_0
    return-void

    :pswitch_1
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "handleMessage: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CommandView"

    invoke-static {v0, p0}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    iget p0, p1, Landroid/os/Message;->what:I

    if-eqz p0, :cond_3

    if-eq p0, v5, :cond_2

    goto :goto_1

    :cond_2
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    :cond_3
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Runnable;

    invoke-interface {p0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    :goto_1
    return-void

    :pswitch_2
    iget p0, p1, Landroid/os/Message;->what:I

    const/16 p1, 0x64

    if-ne p0, p1, :cond_6

    check-cast v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;

    invoke-virtual {v4}, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->R()Z

    move-result p0

    if-eqz p0, :cond_6

    iget-object p0, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->D:Lcom/google/android/material/appbar/AppBarLayout;

    invoke-virtual {p0}, Lcom/google/android/material/appbar/AppBarLayout;->getUpNestedPreScrollRange()I

    move-result p0

    neg-int p0, p0

    iget-object p1, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->E:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iget-object v0, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->D:Lcom/google/android/material/appbar/AppBarLayout;

    iput p0, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->b0:I

    new-instance p0, Landroid/view/animation/PathInterpolator;

    const v6, 0x3e4ccccd    # 0.2f

    const v7, 0x3e2e147b    # 0.17f

    invoke-direct {p0, v7, v7, v6, v1}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    iget-object v1, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->D:Lcom/google/android/material/appbar/AppBarLayout;

    invoke-virtual {v1}, Lcom/google/android/material/appbar/AppBarLayout;->g()F

    move-result v1

    iget-object v6, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->D:Lcom/google/android/material/appbar/AppBarLayout;

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v6

    neg-int v6, v6

    int-to-float v6, v6

    add-float/2addr v6, v1

    new-array v1, v5, [I

    aput v3, v1, v3

    iget-object v7, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->c0:Landroid/animation/ValueAnimator;

    if-nez v7, :cond_4

    new-instance v7, Landroid/animation/ValueAnimator;

    invoke-direct {v7}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object v7, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->c0:Landroid/animation/ValueAnimator;

    new-instance v8, Lf6/l;

    invoke-direct {v8, v4, v1, p1, v0}, Lf6/l;-><init>(Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;[ILandroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)V

    invoke-virtual {v7, v8}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    goto :goto_2

    :cond_4
    invoke-virtual {v7}, Landroid/animation/ValueAnimator;->cancel()V

    :goto_2
    iget-object p1, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->c0:Landroid/animation/ValueAnimator;

    new-instance v0, Landroidx/appcompat/widget/e;

    const/4 v1, 0x4

    invoke-direct {v0, v1, v4}, Landroidx/appcompat/widget/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    iget-object p1, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->c0:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x96

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object p1, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->c0:Landroid/animation/ValueAnimator;

    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    iget-object p0, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->c0:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    iget-object p0, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->c0:Landroid/animation/ValueAnimator;

    new-array p1, v2, [I

    iget-boolean v0, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->Z:Z

    if-eqz v0, :cond_5

    iget-object v0, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->D:Lcom/google/android/material/appbar/AppBarLayout;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    neg-int v0, v0

    goto :goto_3

    :cond_5
    float-to-int v0, v6

    :goto_3
    aput v0, p1, v3

    float-to-int v0, v6

    aput v0, p1, v5

    invoke-virtual {p0, p1}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    iget-object p0, v4, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->c0:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    :cond_6
    return-void

    :pswitch_3
    iget p0, p1, Landroid/os/Message;->what:I

    if-eq p0, v5, :cond_7

    goto :goto_4

    :cond_7
    check-cast v4, Landroidx/preference/PreferenceFragmentCompat;

    iget-object p0, v4, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object p0, p0, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    if-eqz p0, :cond_8

    iget-object p1, v4, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Landroidx/preference/b;

    invoke-direct {v0, p0}, Landroidx/preference/b;-><init>(Landroidx/preference/PreferenceScreen;)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    invoke-virtual {p0}, Landroidx/preference/PreferenceGroup;->s()V

    :cond_8
    :goto_4
    return-void

    :pswitch_4
    iget p0, p1, Landroid/os/Message;->what:I

    if-eq p0, v5, :cond_9

    goto :goto_5

    :cond_9
    check-cast v4, Landroidx/preference/PreferenceFragment;

    iget-object p0, v4, Landroidx/preference/PreferenceFragment;->h:Ls2/z;

    iget-object p0, p0, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    if-eqz p0, :cond_a

    iget-object p1, v4, Landroidx/preference/PreferenceFragment;->i:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Landroidx/preference/b;

    invoke-direct {v0, p0}, Landroidx/preference/b;-><init>(Landroidx/preference/PreferenceScreen;)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    invoke-virtual {p0}, Landroidx/preference/PreferenceGroup;->s()V

    :cond_a
    :goto_5
    return-void

    :pswitch_5
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    iget p0, p1, Landroid/os/Message;->what:I

    const/16 p1, 0x3e8

    if-eq p0, p1, :cond_11

    const/16 p1, 0x3e9

    if-eq p0, p1, :cond_b

    goto/16 :goto_7

    :cond_b
    check-cast v4, Landroidx/picker/widget/SeslDatePicker;

    iget p0, v4, Landroidx/picker/widget/SeslDatePicker;->x:I

    if-ne p0, v5, :cond_c

    const/4 p0, 0x0

    invoke-static {v4, p0, v3}, Landroidx/picker/widget/SeslDatePicker;->d(Landroidx/picker/widget/SeslDatePicker;FZ)V

    invoke-static {v4, p0, v3}, Landroidx/picker/widget/SeslDatePicker;->a(Landroidx/picker/widget/SeslDatePicker;FZ)V

    iget-object p0, v4, Landroidx/picker/widget/SeslDatePicker;->W:Landroid/widget/TextView;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->sendAccessibilityEvent(I)V

    goto/16 :goto_7

    :cond_c
    invoke-static {}, Lk9/a;->K()I

    move-result p0

    const/4 p1, -0x1

    iget-object v0, v4, Landroidx/picker/widget/SeslDatePicker;->j0:Landroid/widget/ImageButton;

    iget-object v2, v4, Landroidx/picker/widget/SeslDatePicker;->i0:Landroid/widget/ImageButton;

    if-eq p0, p1, :cond_d

    invoke-static {p0, v2}, Lzn/a;->X(ILandroid/view/View;)V

    invoke-static {p0, v0}, Lzn/a;->X(ILandroid/view/View;)V

    :cond_d
    invoke-virtual {v4}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f13030e

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroidx/appcompat/widget/t4;->a(Landroid/view/View;Ljava/lang/CharSequence;)V

    invoke-virtual {v4}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f13030f

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/appcompat/widget/t4;->a(Landroid/view/View;Ljava/lang/CharSequence;)V

    iget p0, v4, Landroidx/picker/widget/SeslDatePicker;->O:I

    if-lez p0, :cond_e

    iget p1, v4, Landroidx/picker/widget/SeslDatePicker;->P:I

    sub-int/2addr p1, v5

    if-ge p0, p1, :cond_e

    invoke-static {v4, v1, v5}, Landroidx/picker/widget/SeslDatePicker;->d(Landroidx/picker/widget/SeslDatePicker;FZ)V

    invoke-static {v4, v1, v5}, Landroidx/picker/widget/SeslDatePicker;->a(Landroidx/picker/widget/SeslDatePicker;FZ)V

    goto/16 :goto_7

    :cond_e
    iget p1, v4, Landroidx/picker/widget/SeslDatePicker;->P:I

    const v0, 0x3ecccccd    # 0.4f

    if-ne p1, v5, :cond_f

    invoke-static {v4, v0, v3}, Landroidx/picker/widget/SeslDatePicker;->d(Landroidx/picker/widget/SeslDatePicker;FZ)V

    invoke-static {v4, v0, v3}, Landroidx/picker/widget/SeslDatePicker;->a(Landroidx/picker/widget/SeslDatePicker;FZ)V

    invoke-virtual {v4}, Landroidx/picker/widget/SeslDatePicker;->l()V

    goto/16 :goto_7

    :cond_f
    if-nez p0, :cond_10

    invoke-static {v4, v0, v3}, Landroidx/picker/widget/SeslDatePicker;->d(Landroidx/picker/widget/SeslDatePicker;FZ)V

    invoke-static {v4, v1, v5}, Landroidx/picker/widget/SeslDatePicker;->a(Landroidx/picker/widget/SeslDatePicker;FZ)V

    invoke-virtual {v4}, Landroidx/picker/widget/SeslDatePicker;->l()V

    goto/16 :goto_7

    :cond_10
    sub-int/2addr p1, v5

    if-ne p0, p1, :cond_15

    invoke-static {v4, v1, v5}, Landroidx/picker/widget/SeslDatePicker;->d(Landroidx/picker/widget/SeslDatePicker;FZ)V

    invoke-static {v4, v0, v3}, Landroidx/picker/widget/SeslDatePicker;->a(Landroidx/picker/widget/SeslDatePicker;FZ)V

    invoke-virtual {v4}, Landroidx/picker/widget/SeslDatePicker;->l()V

    goto :goto_7

    :cond_11
    check-cast v4, Landroidx/picker/widget/SeslDatePicker;

    iget-object p0, v4, Landroidx/picker/widget/SeslDatePicker;->t:Ljava/util/Calendar;

    invoke-virtual {p0, v5}, Ljava/util/Calendar;->get(I)I

    move-result p0

    invoke-virtual {v4}, Landroidx/picker/widget/SeslDatePicker;->getMaxYear()I

    move-result p1

    if-gt p0, p1, :cond_15

    iget-object p0, v4, Landroidx/picker/widget/SeslDatePicker;->t:Ljava/util/Calendar;

    invoke-virtual {p0, v5}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {v4}, Landroidx/picker/widget/SeslDatePicker;->getMinYear()I

    move-result v0

    if-ge p1, v0, :cond_12

    goto :goto_7

    :cond_12
    invoke-static {v4, p0}, Landroidx/picker/widget/SeslDatePicker;->b(Landroidx/picker/widget/SeslDatePicker;Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, v4, Landroidx/picker/widget/SeslDatePicker;->W:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v4, p0}, Landroidx/picker/widget/SeslDatePicker;->b(Landroidx/picker/widget/SeslDatePicker;Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object p0

    iget-object v1, v4, Landroidx/picker/widget/SeslDatePicker;->q:Ljava/util/Calendar;

    invoke-static {v4, v1}, Landroidx/picker/widget/SeslDatePicker;->b(Landroidx/picker/widget/SeslDatePicker;Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13

    iget-object p0, v4, Landroidx/picker/widget/SeslDatePicker;->U:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_13
    iget p0, v4, Landroidx/picker/widget/SeslDatePicker;->x:I

    if-nez p0, :cond_14

    const p0, 0x7f130312

    goto :goto_6

    :cond_14
    const p0, 0x7f130311

    :goto_6
    iget-object v1, v4, Landroidx/picker/widget/SeslDatePicker;->h:Landroid/content/Context;

    invoke-virtual {v1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_15
    :goto_7
    return-void

    :pswitch_6
    iget p0, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x0

    if-eq p0, v5, :cond_18

    if-eq p0, v2, :cond_17

    const/4 v1, 0x3

    if-eq p0, v1, :cond_16

    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown message "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_16
    invoke-static {v4}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v0

    :cond_17
    invoke-static {v4}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v0

    :cond_18
    invoke-static {v4}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
