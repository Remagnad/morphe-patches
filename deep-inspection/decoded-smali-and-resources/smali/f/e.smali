.class public final synthetic Lf/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lf/e;->e:I

    iput-object p2, p0, Lf/e;->h:Ljava/lang/Object;

    iput-object p3, p0, Lf/e;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 20

    move-object/from16 v0, p0

    iget v1, v0, Lf/e;->e:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_f

    :pswitch_1
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lxb/m0;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Lrb/a;

    const-string v3, "this$0"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$it"

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v5, "it.root"

    invoke-static {v0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3, v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeView(Landroid/view/View;Landroid/view/View;)V

    iput-object v2, v1, Lxb/m0;->I:Lrb/a;

    invoke-virtual {v1}, Lxb/m0;->getCurrentChangeState()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v1, v4}, Lxb/m0;->p(Z)Lmm/n;

    :cond_0
    return-void

    :pswitch_2
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lxb/m0;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Landroid/widget/FrameLayout;

    const-string v2, "this$0"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$it"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getBackgroundManager()Lcom/honeyspace/sdk/BackgroundManager;

    move-result-object v2

    new-instance v5, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v6

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v7

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v8

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v9

    invoke-direct {v5, v6, v7, v8, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-interface {v2, v5}, Lcom/honeyspace/sdk/BackgroundManager;->getCapturedBlurBitmap(Landroid/graphics/Rect;)Landroid/graphics/Bitmap;

    move-result-object v16

    if-eqz v16, :cond_1

    new-instance v11, Landroid/view/View;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v11, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lxb/m0;->c()Lac/i;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getBlurShape()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v11, v4}, Landroid/view/View;->setClipToOutline(Z)V

    new-instance v2, Landroid/app/ActionBar$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4}, Landroid/app/ActionBar$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v11, v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    sget-object v10, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemBlurInfoWrapper;

    const/4 v12, 0x1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0b0059

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x58

    const/16 v19, 0x0

    invoke-static/range {v10 .. v19}, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->setSemBlurInfo$default(Lcom/honeyspace/common/utils/SemBlurInfoWrapper;Landroid/view/View;ILjava/lang/Integer;Ljava/lang/Integer;Ljava/util/List;Landroid/graphics/Bitmap;Ljava/lang/Float;ILjava/lang/Object;)V

    :cond_1
    return-void

    :pswitch_3
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    sget v2, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->u:I

    const-string v2, "$it"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "this$0"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->D()Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;->changeMarkerColor(Z)V

    return-void

    :pswitch_4
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Lka/q;

    const-string v3, "$item"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "this$0"

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v3

    if-eqz v3, :cond_2

    move-object v3, v1

    check-cast v3, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/FolderItem;->isLocked()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->getRemoveLockedFolder()Lum/a;

    move-result-object v0

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_2
    iget-object v3, v0, Lka/q;->l:Lkotlinx/coroutines/CoroutineScope;

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lka/o;

    invoke-direct {v6, v0, v1, v2}, Lka/o;-><init>(Lka/q;Lcom/honeyspace/sdk/source/entity/BaseItem;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    const/4 v7, 0x0

    move-object v1, v3

    move-object v2, v4

    move-object v3, v5

    move-object v4, v6

    move v5, v0

    move-object v6, v7

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_0
    return-void

    :pswitch_5
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->a(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;Landroid/view/View;)V

    return-void

    :pswitch_6
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Runnable;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Runnable;

    invoke-static {v1, v0}, Lcom/honeyspace/transition/utils/ReleaseCheck;->a(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void

    :pswitch_7
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/transition/floating/FloatingWidgetView;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v1, v0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->a(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/view/ViewGroup;)V

    return-void

    :pswitch_8
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/transition/floating/FloatingIconView;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v1, v0}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->b(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/view/ViewGroup;)V

    return-void

    :pswitch_9
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Landroid/animation/AnimatorSet;

    invoke-static {v1, v0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate$playCancelAnimation$2;->a(Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;Landroid/animation/AnimatorSet;)V

    return-void

    :pswitch_a
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/transition/ShellTransitionManager;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    invoke-static {v1, v0}, Lcom/honeyspace/transition/ShellTransitionManager;->d(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V

    return-void

    :pswitch_b
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Runnable;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/transition/ShellAnimationRunner;

    invoke-static {v1, v0}, Lcom/honeyspace/transition/ShellAnimationRunner;->c(Ljava/lang/Runnable;Lcom/honeyspace/transition/ShellAnimationRunner;)V

    return-void

    :pswitch_c
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    sget-object v2, Li9/c;->e:Li9/c;

    const-string v2, "$eventId"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$detail"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    invoke-direct {v2}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;-><init>()V

    const-string v3, "FD_"

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->setEventId(Ljava/lang/String;)Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->setDimension(Ljava/util/Map;)Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->build()Ljava/util/Map;

    move-result-object v0

    const-string v1, "EventBuilder()\n         \u2026                 .build()"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Li9/c;->e:Li9/c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Li9/c;->h(Ljava/util/Map;)V

    return-void

    :pswitch_d
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Landroid/view/MotionEvent;

    invoke-static {v1, v0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->g(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/view/MotionEvent;)V

    return-void

    :pswitch_e
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/core/repository/t;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/honeyspace/core/repository/t;->a(Lcom/honeyspace/core/repository/t;Ljava/lang/String;)V

    return-void

    :pswitch_f
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Li8/g;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Landroid/widget/ImageView;

    invoke-static {v1, v0}, Li8/g;->a(Li8/g;Landroid/widget/ImageView;)V

    return-void

    :pswitch_10
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/common/stub/SamsungAccountManager;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/honeyspace/common/stub/SamsungAccountManager;->a(Lcom/honeyspace/common/stub/SamsungAccountManager;Landroid/content/Context;)V

    return-void

    :pswitch_11
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lcom/android/systemui/shared/navigationbar/RegionSamplingHelper;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Landroid/view/SurfaceControl;

    invoke-static {v1, v0}, Lcom/android/systemui/shared/navigationbar/RegionSamplingHelper;->c(Lcom/android/systemui/shared/navigationbar/RegionSamplingHelper;Landroid/view/SurfaceControl;)V

    return-void

    :pswitch_12
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Runnable;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lf/s0;

    const-string v0, "$command"

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2}, Lf/s0;->a()V

    return-void

    :catchall_0
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2}, Lf/s0;->a()V

    throw v1

    :pswitch_13
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lf3/x;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/String;

    sget v2, Lf3/w;->h:I

    const-string v2, "this$0"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$tables"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Lf3/x;->b:Lf3/u;

    array-length v2, v0

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "tables"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v1, Lf3/u;->j:Lm/g;

    monitor-enter v2

    :try_start_1
    iget-object v1, v1, Lf3/u;->j:Lm/g;

    invoke-virtual {v1}, Lm/g;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_1
    move-object v5, v1

    check-cast v5, Lm/e;

    invoke-virtual {v5}, Lm/e;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v5}, Lm/e;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    const-string v6, "(observer, wrapper)"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lf3/s;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lf3/t;

    check-cast v6, Lf3/f;

    iget v6, v6, Lf3/f;->b:I

    packed-switch v6, :pswitch_data_1

    move v6, v3

    goto :goto_2

    :pswitch_14
    move v6, v4

    :goto_2
    if-nez v6, :cond_3

    invoke-virtual {v5, v0}, Lf3/t;->b([Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :cond_4
    monitor-exit v2

    return-void

    :catchall_1
    move-exception v0

    monitor-exit v2

    throw v0

    :pswitch_15
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Landroidx/profileinstaller/ProfileInstallerInitializer;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v1}, Lt2/h;->a(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    const/16 v5, 0x3e8

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    new-instance v4, Lt2/e;

    invoke-direct {v4, v0, v3}, Lt2/e;-><init>(Landroid/content/Context;I)V

    add-int/lit16 v2, v2, 0x1388

    int-to-long v2, v2

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :pswitch_16
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Landroidx/picker/widget/k;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Landroidx/recyclerview/widget/t1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setItemAnimator ="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Landroidx/picker/widget/k;->b:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    invoke-static {v1, v2}, Lx1/b;->a(Lx1/a;Ljava/lang/String;)V

    iget-object v1, v1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/t1;)V

    return-void

    :pswitch_17
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Landroidx/lifecycle/DispatchQueue;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Runnable;

    invoke-static {v1, v0}, Landroidx/lifecycle/DispatchQueue;->a(Landroidx/lifecycle/DispatchQueue;Ljava/lang/Runnable;)V

    return-void

    :pswitch_18
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Ln1/j;

    sget-object v2, Ln1/c;->a:Ln1/b;

    const-string v2, "$violation"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Policy violation with PENALTY_DEATH in "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FragmentStrictMode"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    throw v0

    :pswitch_19
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Landroid/support/v4/media/n;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Lx0/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ly0/e0;

    iget-object v3, v1, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v3, Landroid/view/View;

    invoke-direct {v2, v3}, Ly0/e0;-><init>(Landroid/view/View;)V

    iget-object v1, v1, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v1, Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx0/a;

    invoke-interface {v3, v2}, Lx0/a;->accept(Ljava/lang/Object;)V

    goto :goto_3

    :cond_5
    invoke-interface {v0, v2}, Lx0/a;->accept(Ljava/lang/Object;)V

    sget v0, Ly0/e0;->c:I

    return-void

    :pswitch_1a
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lgi/k;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Typeface;

    invoke-virtual {v1, v0}, Lgi/k;->K(Landroid/graphics/Typeface;)V

    return-void

    :pswitch_1b
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Landroid/view/ViewGroup;

    sget v5, Landroidx/appcompat/widget/Toolbar;->h0:I

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Ly0/e0;

    invoke-direct {v5, v0}, Ly0/e0;-><init>(Landroid/view/View;)V

    iget-object v6, v1, Landroidx/appcompat/widget/Toolbar;->j:Landroidx/appcompat/widget/AppCompatImageButton;

    invoke-virtual {v1, v6}, Landroidx/appcompat/widget/Toolbar;->q(Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_6

    iget-object v6, v1, Landroidx/appcompat/widget/Toolbar;->j:Landroidx/appcompat/widget/AppCompatImageButton;

    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v6

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v7

    iget-object v8, v1, Landroidx/appcompat/widget/Toolbar;->j:Landroidx/appcompat/widget/AppCompatImageButton;

    invoke-virtual {v8}, Landroid/view/View;->getBottom()I

    move-result v8

    sub-int/2addr v7, v8

    iget-object v1, v1, Landroidx/appcompat/widget/Toolbar;->j:Landroidx/appcompat/widget/AppCompatImageButton;

    invoke-static {v3, v6, v3, v7}, Ly0/c0;->a(IIII)Ly0/c0;

    move-result-object v6

    invoke-virtual {v5, v1, v6}, Ly0/e0;->a(Landroid/view/View;Ly0/c0;)V

    move v1, v4

    goto :goto_4

    :cond_6
    move v1, v3

    :goto_4
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    move v7, v3

    :goto_5
    if-ge v7, v6, :cond_8

    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    instance-of v9, v8, Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v9, :cond_7

    move-object v2, v8

    goto :goto_6

    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_8
    :goto_6
    if-eqz v2, :cond_b

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_b

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    move v7, v3

    :goto_7
    if-ge v7, v6, :cond_b

    invoke-virtual {v2, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/View;->getVisibility()I

    move-result v9

    if-nez v9, :cond_a

    invoke-virtual {v8}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-nez v7, :cond_9

    move v9, v1

    goto :goto_8

    :cond_9
    move v9, v3

    :goto_8
    invoke-static {v9, v1, v3, v1}, Ly0/c0;->a(IIII)Ly0/c0;

    move-result-object v1

    invoke-virtual {v5, v8, v1}, Ly0/e0;->a(Landroid/view/View;Ly0/c0;)V

    move v1, v4

    :cond_a
    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_b
    if-eqz v1, :cond_c

    invoke-virtual {v0, v5}, Landroid/view/View;->setTouchDelegate(Landroid/view/TouchDelegate;)V

    :cond_c
    return-void

    :pswitch_1c
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lf/s0;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_2
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v1}, Lf/s0;->a()V

    return-void

    :catchall_2
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1}, Lf/s0;->a()V

    throw v2

    :pswitch_1d
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Landroid/widget/LinearLayout;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_d

    goto/16 :goto_e

    :cond_d
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v5

    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6, v3, v3, v5, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    invoke-static {v1, v9}, Ly0/e0;->b(Landroid/view/View;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_e
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v8

    if-nez v8, :cond_f

    new-instance v8, Ly0/z;

    invoke-direct {v8, v3, v6}, Ly0/z;-><init>(ILandroid/graphics/Rect;)V

    goto :goto_a

    :cond_f
    new-instance v8, Ly0/z;

    invoke-direct {v8, v4, v6}, Ly0/z;-><init>(ILandroid/graphics/Rect;)V

    :goto_a
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v6

    sub-int/2addr v6, v4

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Rect;

    new-instance v9, Landroid/graphics/Rect;

    iget v10, v6, Landroid/graphics/Rect;->right:I

    sub-int v10, v5, v10

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    add-int/2addr v10, v5

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    sub-int v6, v2, v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    add-int/2addr v6, v2

    invoke-direct {v9, v10, v6, v5, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2, v3, v3, v3, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v5, Landroid/support/v4/media/n;

    invoke-direct {v5, v1}, Landroid/support/v4/media/n;-><init>(Landroid/widget/LinearLayout;)V

    move v1, v3

    :goto_b
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v1, v6, :cond_10

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Rect;

    add-int/lit8 v9, v1, 0x1

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Rect;

    iget v11, v8, Ly0/z;->a:I

    iget-object v12, v8, Ly0/z;->b:Landroid/graphics/Rect;

    packed-switch v11, :pswitch_data_2

    goto :goto_c

    :pswitch_1e
    iget v11, v6, Landroid/graphics/Rect;->left:I

    iget v2, v2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v11, v2

    iget v2, v6, Landroid/graphics/Rect;->top:I

    iget v13, v12, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v13

    iget v10, v10, Landroid/graphics/Rect;->left:I

    iget v13, v6, Landroid/graphics/Rect;->right:I

    sub-int/2addr v10, v13

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    div-int/lit8 v10, v10, 0x2

    iget v12, v12, Landroid/graphics/Rect;->bottom:I

    iget v13, v6, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v12, v13

    invoke-static {v11, v2, v10, v12}, Ly0/c0;->a(IIII)Ly0/c0;

    move-result-object v2

    goto :goto_d

    :goto_c
    iget v11, v6, Landroid/graphics/Rect;->left:I

    iget v13, v12, Landroid/graphics/Rect;->left:I

    sub-int/2addr v11, v13

    iget v13, v6, Landroid/graphics/Rect;->top:I

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v13, v2

    iget v2, v12, Landroid/graphics/Rect;->right:I

    iget v12, v6, Landroid/graphics/Rect;->right:I

    sub-int/2addr v2, v12

    iget v10, v10, Landroid/graphics/Rect;->top:I

    iget v12, v6, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v10, v12

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    div-int/lit8 v10, v10, 0x2

    invoke-static {v11, v13, v2, v10}, Ly0/c0;->a(IIII)Ly0/c0;

    move-result-object v2

    :goto_d
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v10, v5, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v10, Ljava/util/Queue;

    new-instance v11, Ly0/a0;

    invoke-direct {v11, v1, v2}, Ly0/a0;-><init>(Landroid/view/View;Ly0/c0;)V

    invoke-interface {v10, v11}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    move-object v2, v6

    move v1, v9

    goto :goto_b

    :cond_10
    move-object v2, v5

    :goto_e
    if-eqz v2, :cond_11

    iget-object v0, v2, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Landroidx/activity/l;

    invoke-direct {v1, v4, v0}, Landroidx/activity/l;-><init>(ILjava/lang/Object;)V

    iget-object v0, v2, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    new-instance v3, Lf/e;

    const/4 v4, 0x4

    invoke-direct {v3, v4, v2, v1}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_11
    return-void

    :goto_f
    iget-object v1, v0, Lf/e;->h:Ljava/lang/Object;

    check-cast v1, Lbd/e;

    iget-object v0, v0, Lf/e;->i:Ljava/lang/Object;

    check-cast v0, Lfd/v0;

    const-string v2, "$this_setCurrentItem"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "this$0"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lfd/v0;->r:Lbd/c;

    if-eqz v0, :cond_12

    iget-object v0, v0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v0

    goto :goto_10

    :cond_12
    move v0, v3

    :goto_10
    iget-object v1, v1, Lbd/e;->j:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v1, v0, v3}, Landroidx/viewpager2/widget/ViewPager2;->b(IZ)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_0
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_14
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_1e
    .end packed-switch
.end method
