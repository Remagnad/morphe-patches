.class public final synthetic Landroidx/activity/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/activity/b;->e:I

    iput-object p2, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget v0, p0, Landroidx/activity/b;->e:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_3

    :pswitch_1
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-static {p0}, Lcom/honeyspace/ui/common/iconview/IconView;->d(Lcom/honeyspace/ui/common/iconview/IconView;)V

    return-void

    :pswitch_2
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/ViewDrawingMonitor;

    invoke-static {p0}, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->a(Lcom/honeyspace/ui/common/ViewDrawingMonitor;)V

    return-void

    :pswitch_3
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;

    invoke-static {p0}, Lcom/honeyspace/transition/remote/RemoteAnimationTargets;->a(Lcom/honeyspace/transition/remote/RemoteAnimationTargets;)V

    return-void

    :pswitch_4
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Landroid/animation/AnimatorSet;

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->end()V

    return-void

    :pswitch_5
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;

    invoke-static {p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->a(Lcom/honeyspace/transition/floating/FloatingWidgetView;)V

    return-void

    :pswitch_6
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Ly9/b;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ly9/b;->e:Laa/e;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Laa/e;->a()Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "showKeyboard "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v0}, Lhi/a;->d(Landroid/widget/EditText;)V

    :cond_0
    return-void

    :pswitch_7
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/AnimatableRecyclerView;

    sget v0, Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/AnimatableRecyclerView;->h:I

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    const v4, 0xffffff

    const/high16 v5, -0x80000000

    invoke-static {v4, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object v5

    if-eqz v5, :cond_1

    iput-boolean v1, v5, Landroidx/recyclerview/widget/x1;->l:Z

    :cond_1
    invoke-virtual {p0, v3, v4}, Landroid/view/View;->measure(II)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    const/4 v5, 0x2

    new-array v6, v5, [I

    aput v0, v6, v2

    aput v3, v6, v1

    invoke-static {v6}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    new-instance v1, Ly0/g1;

    invoke-direct {v1, v5, v4, p0}, Ly0/g1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget v1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/AnimatableRecyclerView;->e:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v1, Lm6/s;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p0}, Lm6/s;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/Animator;->start()V

    return-void

    :pswitch_8
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Ls9/p0;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ls9/p0;->g:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    if-eqz v0, :cond_2

    iget p0, p0, Ls9/p0;->b:I

    invoke-virtual {v0, p0}, Landroid/view/View;->canScrollVertically(I)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_2
    return-void

    :pswitch_9
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    sget-object v0, Li9/c;->e:Li9/c;

    const-string v0, "$eventId"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    invoke-direct {v0}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;-><init>()V

    const-string v1, "FD_"

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->setEventId(Ljava/lang/String;)Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/context/sdk/samsunganalytics/LogBuilders$EventBuilder;->build()Ljava/util/Map;

    move-result-object p0

    const-string v0, "EventBuilder()\n         \u2026                 .build()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Li9/c;->e:Li9/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Li9/c;->h(Ljava/util/Map;)V

    return-void

    :pswitch_a
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lf9/l0;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lf9/l0;->d()V

    return-void

    :pswitch_b
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/presentation/TaskListContainer;

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/TaskListContainer;->c(Lcom/honeyspace/gesture/presentation/TaskListContainer;)V

    return-void

    :pswitch_c
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;->c(Lcom/honeyspace/gesture/inputconsumer/RecentInputConsumer;)V

    return-void

    :pswitch_d
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->b(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)V

    return-void

    :pswitch_e
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/inputconsumer/BackInputConsumer;

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/BackInputConsumer;->c(Lcom/honeyspace/gesture/inputconsumer/BackInputConsumer;)V

    return-void

    :pswitch_f
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    invoke-static {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->a(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)V

    return-void

    :pswitch_10
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/common/boost/TaskBooster;

    invoke-static {p0}, Lcom/honeyspace/common/boost/TaskBooster;->a(Lcom/honeyspace/common/boost/TaskBooster;)V

    return-void

    :pswitch_11
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, La7/i;

    iget-object v0, p0, La7/i;->e:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v0}, Landroid/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result v0

    invoke-virtual {p0, v0}, La7/i;->t(Z)V

    iput-boolean v0, p0, La7/i;->j:Z

    return-void

    :pswitch_12
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, La7/d;

    invoke-virtual {p0, v1}, La7/d;->t(Z)V

    return-void

    :pswitch_13
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/android/systemui/shared/plugins/PluginActionManager;

    invoke-static {p0}, Lcom/android/systemui/shared/plugins/PluginActionManager;->b(Lcom/android/systemui/shared/plugins/PluginActionManager;)V

    return-void

    :pswitch_14
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/android/systemui/plugins/omni/AssistStateManager;

    invoke-static {p0}, Lcom/android/systemui/plugins/omni/AssistStateManager;->d(Lcom/android/systemui/plugins/omni/AssistStateManager;)V

    return-void

    :pswitch_15
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, La4/d0;

    iget-object v0, p0, La4/d0;->d:La4/b0;

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    iget-object v1, v0, La4/b0;->a:Ljava/lang/Object;

    if-eqz v1, :cond_5

    monitor-enter p0

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, La4/d0;->a:Ljava/util/LinkedHashSet;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La4/z;

    invoke-interface {v2, v1}, La4/z;->onResult(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_4
    monitor-exit p0

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_5
    iget-object v0, v0, La4/b0;->b:Ljava/lang/Throwable;

    monitor-enter p0

    :try_start_1
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, La4/d0;->b:Ljava/util/LinkedHashSet;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v1, "Lottie encountered an error but no failure listener was added:"

    invoke-static {v1, v0}, Lm4/b;->c(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    goto :goto_2

    :cond_6
    :try_start_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La4/z;

    invoke-interface {v2, v0}, La4/z;->onResult(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :cond_7
    monitor-exit p0

    :goto_2
    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0

    :pswitch_16
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lf3/u;

    iget-object v0, p0, Lf3/u;->m:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iput-boolean v2, p0, Lf3/u;->g:Z

    iget-object p0, p0, Lf3/u;->i:Lf3/r;

    monitor-enter p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :try_start_4
    iget-object v3, p0, Lf3/r;->b:[Z

    invoke-static {v3, v2}, Ljava/util/Arrays;->fill([ZZ)V

    iput-boolean v1, p0, Lf3/r;->d:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    monitor-exit v0

    return-void

    :catchall_2
    move-exception v1

    :try_start_6
    monitor-exit p0

    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception p0

    monitor-exit v0

    throw p0

    :pswitch_17
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lv1/b;

    sget v0, Lv1/b;->k:I

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p0, v2}, Landroid/view/View;->setPressed(Z)V

    return-void

    :pswitch_18
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/activity/p;

    invoke-virtual {p0}, Landroidx/activity/p;->b()V

    return-void

    :pswitch_19
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/activity/j;

    invoke-static {p0}, Landroidx/activity/j;->a(Landroidx/activity/j;)V

    return-void

    :pswitch_1a
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/activity/i;

    invoke-virtual {p0}, Landroidx/activity/i;->invalidateMenu()V

    return-void

    :goto_3
    iget-object p0, p0, Landroidx/activity/b;->h:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolder;

    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/DeleteFolder;->a(Lcom/honeyspace/ui/common/quickoption/DeleteFolder;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_0
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_0
        :pswitch_0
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
.end method
