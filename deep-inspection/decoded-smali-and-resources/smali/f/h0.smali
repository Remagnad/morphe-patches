.class public final Lf/h0;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lf/h0;->a:I

    iput-object p2, p0, Lf/h0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 9

    const/4 v0, 0x1

    iget v1, p0, Lf/h0;->a:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object p0, p0, Lf/h0;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    if-eqz p2, :cond_0

    move-object p1, p0

    check-cast p1, Lue/i;

    const-string v1, "android.intent.extra.user_handle"

    const/4 v2, -0x1

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    iput p2, p1, Lue/i;->o:I

    :cond_0
    check-cast p0, Lue/i;

    iget p1, p0, Lue/i;->o:I

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "onReceive: UserChanged, user:"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lue/i;->n:Landroid/os/UserManager;

    invoke-virtual {p1}, Landroid/os/UserManager;->getUserProfiles()Ljava/util/List;

    move-result-object p1

    const-string p2, "userManager.userProfiles"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lue/i;->i(Lue/i;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget p2, p0, Lue/i;->o:I

    if-ne p1, p2, :cond_1

    new-instance p1, Lcom/android/systemui/shared/launcher/RemoteCallbackCompat;

    new-instance p2, Ln0/f;

    const/16 v1, 0x9

    invoke-direct {p2, v1, p0}, Ln0/f;-><init>(ILjava/lang/Object;)V

    invoke-direct {p1, p2}, Lcom/android/systemui/shared/launcher/RemoteCallbackCompat;-><init>(Lcom/android/systemui/shared/launcher/RemoteCallbackCompat$OnResultListener;)V

    iget-object p0, p0, Lue/i;->l:Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->registerDedicatedCallback(Lcom/android/systemui/shared/launcher/RemoteCallbackCompat;I)V

    :cond_1
    return-void

    :pswitch_1
    check-cast p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const-string p1, "onReceive: hotseat change to SM"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Ljc/k;

    invoke-direct {v6, p0, v2}, Ljc/k;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :pswitch_2
    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lum/e;

    invoke-interface {p0, p1, p2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_3
    check-cast p0, Li8/o;

    const-string p1, "onReceive: WallpaperChanged"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean v0, p0, Li8/o;->u:Z

    invoke-virtual {p0}, Li8/o;->f()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Li8/o;->h()Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    move v0, v3

    :goto_0
    iput-boolean v0, p0, Li8/o;->y:Z

    iget-object p0, p0, Li8/o;->p:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->clear()V

    return-void

    :pswitch_4
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    check-cast p0, Lc6/b;

    iget-object p2, p0, Lc6/b;->l:Lc6/g;

    invoke-virtual {p2}, Lc6/g;->a()V

    iget-object p2, p0, Lc6/b;->m:Lc6/d;

    invoke-virtual {p2}, Lc6/g;->a()V

    invoke-virtual {p0, p1}, Lc6/b;->j(Landroid/content/Context;)V

    iget p1, p0, Lc6/b;->p:I

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lc6/b;->g()V

    :cond_3
    return-void

    :pswitch_5
    check-cast p0, Lx4/j;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Receive broadcast intent: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_4

    invoke-virtual {p0, p1}, Lx4/j;->a(Landroid/content/Context;)V

    :cond_4
    return-void

    :pswitch_6
    check-cast p0, Lf/i0;

    invoke-virtual {p0}, Lf/i0;->i()V

    return-void

    :goto_1
    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->z1:Lum/a;

    if-eqz p0, :cond_5

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void

    :cond_5
    const-string p0, "widgetShutdownTasksLambda"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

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
