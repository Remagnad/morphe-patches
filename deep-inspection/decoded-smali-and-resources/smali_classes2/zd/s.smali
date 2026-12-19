.class public final Lzd/s;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lzd/s;->i:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lzd/s;

    iget-object p0, p0, Lzd/s;->i:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    invoke-direct {v0, p0, p2}, Lzd/s;-><init>(Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lzd/s;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/channels/ProducerScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lzd/s;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lzd/s;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lzd/s;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lzd/s;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lzd/s;->h:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/channels/ProducerScope;

    new-instance v1, Lq8/h;

    const/4 v3, 0x2

    iget-object v4, p0, Lzd/s;->i:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    invoke-direct {v1, v4, p1, v3}, Lq8/h;-><init>(Ljava/lang/Object;Lkotlinx/coroutines/channels/ProducerScope;I)V

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->e()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3, v1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    new-instance v3, Li1/a;

    const/16 v5, 0x18

    invoke-direct {v3, v5, v4, v1}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput v2, p0, Lzd/s;->e:I

    invoke-static {p1, v3, p0}, Lkotlinx/coroutines/channels/ProduceKt;->awaitClose(Lkotlinx/coroutines/channels/ProducerScope;Lum/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
