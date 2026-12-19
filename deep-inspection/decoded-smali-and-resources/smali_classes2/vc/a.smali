.class public final synthetic Lvc/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lvc/i;


# direct methods
.method public synthetic constructor <init>(Lvc/i;I)V
    .locals 0

    iput p2, p0, Lvc/a;->e:I

    iput-object p1, p0, Lvc/a;->h:Lvc/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    iget p1, p0, Lvc/a;->e:I

    iget-object p0, p0, Lvc/a;->h:Lvc/i;

    const-string v0, "this$0"

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lxc/m;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lxc/m;-><init>(Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :pswitch_1
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lvc/i;->d()V

    return-void

    :pswitch_2
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lvc/i;->c()Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    move-result-object p0

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->B:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ltc/a;

    if-eqz p1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->e:Landroid/content/Context;

    iget-object v0, p1, Ltc/a;->e:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v4, "context"

    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Ltf/d;

    invoke-direct {v4, p0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance v5, Ltf/a;

    invoke-direct {v5}, Ltf/a;-><init>()V

    const-string v6, "Launch handoff app"

    iput-object v6, v5, Ltf/a;->a:Ljava/lang/String;

    iput-object v2, v5, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v4, v5}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v3

    new-instance v0, Ltf/d;

    invoke-direct {v0, p0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance v2, Ltf/a;

    invoke-direct {v2}, Ltf/a;-><init>()V

    const-string v3, "Open continuous app"

    iput-object v3, v2, Ltf/a;->a:Ljava/lang/String;

    iput-object v1, v2, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v0, v2}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    :cond_0
    iget-object p1, p1, Ltc/a;->c:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_1
    return-void

    :pswitch_3
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lvc/i;->e()V

    return-void

    :pswitch_4
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lvc/i;->f()V

    return-void

    :pswitch_5
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lvc/i;->e()V

    return-void

    :pswitch_6
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lvc/i;->f()V

    return-void

    :goto_0
    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lvc/i;->d()V

    return-void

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
