.class public final synthetic Landroidx/emoji2/text/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p3, p0, Landroidx/emoji2/text/l;->e:I

    iput-object p1, p0, Landroidx/emoji2/text/l;->h:Ljava/lang/Object;

    iput-object p2, p0, Landroidx/emoji2/text/l;->i:Ljava/lang/Object;

    iput-object p4, p0, Landroidx/emoji2/text/l;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    iget v0, p0, Landroidx/emoji2/text/l;->e:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    iget-object v0, p0, Landroidx/emoji2/text/l;->h:Ljava/lang/Object;

    check-cast v0, Ly1/a;

    iget-object v1, p0, Landroidx/emoji2/text/l;->i:Ljava/lang/Object;

    check-cast v1, Landroidx/lifecycle/LiveData;

    iget-object p0, p0, Landroidx/emoji2/text/l;->j:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    iget-object v2, v0, Ly1/a;->c:Ljava/lang/Object;

    check-cast v2, Landroidx/lifecycle/LifecycleOwner;

    new-instance v3, Lfd/d0;

    const/4 v4, 0x2

    invoke-direct {v3, v4, v0, p0}, Lfd/d0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v3}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void

    :pswitch_1
    iget-object v0, p0, Landroidx/emoji2/text/l;->h:Ljava/lang/Object;

    check-cast v0, Lcg/b;

    iget-object v1, p0, Landroidx/emoji2/text/l;->i:Ljava/lang/Object;

    check-cast v1, Landroid/content/ComponentName;

    iget-object p0, p0, Landroidx/emoji2/text/l;->j:Ljava/lang/Object;

    check-cast p0, Lag/b;

    const-string v2, "this$0"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$widgetComponentName"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$feedbackType"

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "widget_component_name"

    invoke-virtual {v2, v3, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    iget p0, p0, Lag/b;->e:I

    const-string v1, "feedback_type"

    invoke-virtual {v2, v1, p0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    sget-object p0, Lag/a;->a:Landroid/net/Uri;

    iget-object v0, v0, Lcg/b;->a:Lzf/a;

    check-cast v0, Lzf/b;

    const-string v1, "submit_feedback_widget"

    invoke-virtual {v0, p0, v1, v2}, Lzf/b;->a(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    return-void

    :pswitch_2
    iget-object v0, p0, Landroidx/emoji2/text/l;->h:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    iget-object v3, p0, Landroidx/emoji2/text/l;->i:Ljava/lang/Object;

    check-cast v3, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    iget-object p0, p0, Landroidx/emoji2/text/l;->j:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    sget v4, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->v:I

    const-string v4, "$info"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "this$0"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "$vm"

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->getTasks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v1, :cond_2

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getRecentsView()Lie/f;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lie/f;->getRunningTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object v2

    :cond_0
    if-nez v2, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->q:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_1
    const-string p0, "startSingleTask success"

    invoke-static {v3, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    return-void

    :pswitch_3
    iget-object v0, p0, Landroidx/emoji2/text/l;->h:Ljava/lang/Object;

    check-cast v0, Leb/w2;

    iget-object v2, p0, Landroidx/emoji2/text/l;->i:Ljava/lang/Object;

    check-cast v2, Landroid/content/Context;

    iget-object p0, p0, Landroidx/emoji2/text/l;->j:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    const-string v3, "this$0"

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$context"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$accessibilityUtils"

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, Leb/w2;->h:Leb/u1;

    if-eqz v3, :cond_3

    invoke-interface {v3}, Leb/s1;->c()V

    :cond_3
    invoke-virtual {v0, v2, p0, v1}, Leb/w2;->k(Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Z)Lmm/n;

    invoke-virtual {v0}, Leb/w2;->c()V

    return-void

    :pswitch_4
    iget-object v0, p0, Landroidx/emoji2/text/l;->h:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, Landroidx/emoji2/text/l;->i:Ljava/lang/Object;

    check-cast v1, Lf9/t0;

    iget-object p0, p0, Landroidx/emoji2/text/l;->j:Ljava/lang/Object;

    check-cast p0, Lf9/p1;

    sget-object v2, Li9/c;->e:Li9/c;

    const-string v3, "$context"

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$preferenceManager"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$searchableManager"

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v2, v0, v1, p0}, Li9/c;->j(Landroid/content/Context;Lf9/t0;Lf9/p1;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fail to register: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-void

    :pswitch_5
    iget-object v0, p0, Landroidx/emoji2/text/l;->h:Ljava/lang/Object;

    check-cast v0, Li8/g;

    iget-object v1, p0, Landroidx/emoji2/text/l;->i:Ljava/lang/Object;

    check-cast v1, Landroid/view/ViewGroup;

    iget-object p0, p0, Landroidx/emoji2/text/l;->j:Ljava/lang/Object;

    check-cast p0, Landroid/widget/ImageView;

    const-string v3, "this$0"

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$root"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "$this_apply"

    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v0, Li8/g;->s:Landroid/widget/ImageView;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void

    :pswitch_6
    iget-object v0, p0, Landroidx/emoji2/text/l;->h:Ljava/lang/Object;

    check-cast v0, Lcom/android/systemui/shared/navigationbar/RegionSamplingHelper;

    iget-object v1, p0, Landroidx/emoji2/text/l;->i:Ljava/lang/Object;

    check-cast v1, Landroid/view/SurfaceControl;

    iget-object p0, p0, Landroidx/emoji2/text/l;->j:Ljava/lang/Object;

    check-cast p0, Landroid/graphics/Rect;

    invoke-static {v0, v1, p0}, Lcom/android/systemui/shared/navigationbar/RegionSamplingHelper;->b(Lcom/android/systemui/shared/navigationbar/RegionSamplingHelper;Landroid/view/SurfaceControl;Landroid/graphics/Rect;)V

    return-void

    :pswitch_7
    iget-object v0, p0, Landroidx/emoji2/text/l;->h:Ljava/lang/Object;

    check-cast v0, Lt5/e;

    iget-object v1, p0, Landroidx/emoji2/text/l;->i:Ljava/lang/Object;

    check-cast v1, Luh/a;

    iget-object p0, p0, Landroidx/emoji2/text/l;->j:Ljava/lang/Object;

    check-cast p0, Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_1
    iget-object v0, v0, Lt5/e;->e:Landroid/content/Context;

    invoke-static {v0}, Lxn/s;->l(Landroid/content/Context;)Landroidx/emoji2/text/k;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v2, v0, Landroidx/emoji2/text/f;->a:Landroidx/emoji2/text/i;

    check-cast v2, Landroidx/emoji2/text/s;

    iget-object v3, v2, Landroidx/emoji2/text/s;->j:Ljava/lang/Object;

    monitor-enter v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iput-object p0, v2, Landroidx/emoji2/text/s;->l:Ljava/util/concurrent/Executor;

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    iget-object v0, v0, Landroidx/emoji2/text/f;->a:Landroidx/emoji2/text/i;

    new-instance v2, Landroidx/emoji2/text/m;

    invoke-direct {v2, v1, p0}, Landroidx/emoji2/text/m;-><init>(Luh/a;Ljava/util/concurrent/ThreadPoolExecutor;)V

    invoke-interface {v0, v2}, Landroidx/emoji2/text/i;->b(Luh/a;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw v0

    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "EmojiCompat font provider not available on this device."

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    invoke-virtual {v1, v0}, Luh/a;->S(Ljava/lang/Throwable;)V

    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    :goto_1
    return-void

    :goto_2
    iget-object v0, p0, Landroidx/emoji2/text/l;->h:Ljava/lang/Object;

    check-cast v0, Lwh/b;

    iget-object v3, p0, Landroidx/emoji2/text/l;->i:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object p0, p0, Landroidx/emoji2/text/l;->j:Ljava/lang/Object;

    check-cast p0, Lsh/c;

    sget v4, Lwh/b;->o:I

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    const-string v6, " result="

    const-string v7, "CommandWrapper"

    const-string v8, "actCommand: "

    :try_start_6
    new-instance v9, Landroid/os/Bundle;

    invoke-direct {v9}, Landroid/os/Bundle;-><init>()V

    const-string v10, "action"

    invoke-virtual {p0}, Lsh/c;->d()Landroid/os/Bundle;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " commandAction="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    invoke-virtual {v5}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v10

    const-string v11, "method_ACTION"

    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v4, p0}, Lhi/a;->e(Landroid/content/Context;Lsh/c;)Lsh/c;

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    const-string v13, "action"

    invoke-virtual {p0}, Lsh/c;->d()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {v4, v13, p0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-virtual {v9, v10, v11, v12, v4}, Landroid/content/ContentResolver;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_5

    const-string v4, "response_code"

    invoke-virtual {p0, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    if-eq v4, v1, :cond_6

    const-string v1, "response_message"

    invoke-virtual {p0, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " noResponse"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_3

    :catch_1
    new-instance p0, Ljava/lang/Exception;

    const-string v1, "error actCommand "

    invoke-static {v1, v5}, Landroidx/appcompat/widget/b3;->e(Ljava/lang/String;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_6
    :goto_3
    iget-object p0, v0, Lwh/b;->j:Lwh/a;

    if-eqz p0, :cond_9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, v0, Lwh/b;->k:J

    iget-object p0, v0, Lwh/b;->j:Lwh/a;

    check-cast p0, Landroidx/picker/widget/g;

    iget-object v0, p0, Landroidx/picker/widget/g;->h:Ljava/lang/Object;

    check-cast v0, Ly1/a;

    iget-object p0, p0, Landroidx/picker/widget/g;->i:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object v0, v0, Ly1/a;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lvh/c;

    iget-object p0, p0, Lvh/c;->c:Lo9/e;

    goto :goto_4

    :cond_7
    move-object p0, v2

    :goto_4
    if-eqz p0, :cond_9

    const-string v0, "onActCommand: "

    invoke-static {v0, v3}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lo9/e;->b:Lo9/f;

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lo9/f;->j:Ljava/util/ArrayList;

    invoke-static {v0, v3}, Lnm/m;->D0(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "onActCommand: update onAct"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lo9/f;->h:Ly1/a;

    invoke-virtual {v0, v3}, Ly1/a;->d(Ljava/lang/String;)V

    :cond_8
    iget-object v0, p0, Lo9/f;->e:Landroidx/lifecycle/LifecycleRegistry;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleKt;->getCoroutineScope(Landroidx/lifecycle/Lifecycle;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lo9/d;

    invoke-direct {v7, p0, v2}, Lo9/d;-><init>(Lo9/f;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    if-eqz v3, :cond_9

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_9

    sget-object v0, Li9/c;->e:Li9/c;

    const-string v1, "513"

    invoke-virtual {v0, v1, p0}, Li9/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
