.class public final Lm9/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/databinding/adapters/TextViewBindingAdapter$OnTextChanged;


# instance fields
.field public final a:Lm9/a;


# direct methods
.method public constructor <init>(Lm9/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm9/b;->a:Lm9/a;

    return-void
.end method


# virtual methods
.method public final onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 7

    iget-object p0, p0, Lm9/b;->a:Lm9/a;

    check-cast p0, Ld9/k0;

    iget-object p0, p0, Ld9/i0;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    const/4 p2, 0x1

    const/4 p3, 0x0

    if-eqz p0, :cond_0

    move p4, p2

    goto :goto_0

    :cond_0
    move p4, p3

    :goto_0
    if-eqz p4, :cond_c

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p4, "inputText"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p4

    if-lez p4, :cond_1

    move p4, p2

    goto :goto_1

    :cond_1
    move p4, p3

    :goto_1
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Laa/l;

    const/4 v6, 0x0

    invoke-direct {v3, p0, p4, v6}, Laa/l;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;ZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p4

    if-lez p4, :cond_2

    move p4, p2

    goto :goto_2

    :cond_2
    move p4, p3

    :goto_2
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Laa/j;

    invoke-direct {v3, p0, p4, v6}, Laa/j;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;ZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p4

    if-lez p4, :cond_3

    move p4, p2

    goto :goto_3

    :cond_3
    move p4, p3

    :goto_3
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Laa/k;

    invoke-direct {v3, p0, p4, v6}, Laa/k;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;ZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-static {p1}, Ldn/n;->K0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldn/n;->M0(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p4, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->t:Ljava/lang/String;

    invoke-static {p1, p4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onSearchTextChanged: skip same word "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_4
    iput-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->t:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p4

    if-nez p4, :cond_5

    move p4, p2

    goto :goto_4

    :cond_5
    move p4, p3

    :goto_4
    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->e:Lo9/k0;

    if-eqz p4, :cond_6

    sget-object p4, Li9/c;->e:Li9/c;

    const-string v1, "1002"

    const-string v2, "INPUT_INIT"

    invoke-virtual {p4, v1, v2}, Li9/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p4, Laa/n;

    invoke-direct {p4, v0}, Laa/n;-><init>(Lo9/r;)V

    goto :goto_5

    :cond_6
    iget-object p4, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->q:Ljava/lang/String;

    invoke-static {p1, p4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_7

    new-instance p4, Laa/o;

    invoke-direct {p4, v0, p2}, Laa/o;-><init>(Lo9/k0;I)V

    goto :goto_5

    :cond_7
    new-instance p4, Laa/o;

    invoke-direct {p4, v0, p3}, Laa/o;-><init>(Lo9/k0;I)V

    :goto_5
    iput-object p4, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->p:Laa/p;

    iget-object p4, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->q:Ljava/lang/String;

    invoke-static {p1, p4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_8

    iput-object v6, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->q:Ljava/lang/String;

    :cond_8
    iget-object p4, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->p:Laa/p;

    invoke-virtual {p4, p1}, Laa/p;->b(Ljava/lang/String;)V

    iget-object p4, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->k:Lf9/u0;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Lf9/u0;->b()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p4, Lf9/u0;->p:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p4, Lf9/u0;->B:Ljava/lang/String;

    if-eqz p1, :cond_9

    iget-object v1, p4, Lf9/u0;->m:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :cond_9
    iget-object p1, p4, Lf9/u0;->C:Ljava/lang/String;

    if-eqz p1, :cond_a

    iget-object v1, p4, Lf9/u0;->n:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :cond_a
    iget-object p1, p4, Lf9/u0;->D:Ljava/lang/String;

    if-eqz p1, :cond_b

    iget-object v1, p4, Lf9/u0;->o:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :cond_b
    iget-object p1, p4, Lf9/u0;->u:Ljava/lang/String;

    iget-object v1, p4, Lf9/u0;->v:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p4, Lf9/u0;->E:Lcom/samsung/android/rubin/sdk/module/generalcollection/RunestoneCollectionApi;

    iget-object v1, p4, Lf9/u0;->l:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Lcom/samsung/android/rubin/sdk/module/generalcollection/RunestoneCollectionApi;->sendLog(Ljava/lang/String;Ljava/util/Map;)Lcom/samsung/android/rubin/sdk/common/result/ApiResult;

    iget-boolean p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->r:Z

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->s:Lg9/a;

    iget-boolean p1, p1, Lg9/a;->b:Z

    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->j:Lo9/k;

    iget-object v1, v0, Lo9/k;->b:Ljava/lang/String;

    const-string v2, "initializeSettingProvider: index & init"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-array p2, p2, [Lo9/i;

    iget-object v1, v0, Lo9/k;->c:Landroid/net/Uri;

    const-string v2, "SETTINGS_URI"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "isDexMode"

    invoke-virtual {v2, v3, p1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    new-instance p1, Lo9/i;

    const-string v3, "Settings"

    const-string v4, "startIndexing"

    invoke-direct {p1, v3, v1, v4, v2}, Lo9/i;-><init>(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;)V

    aput-object p1, p2, p3

    invoke-static {p2}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object p2, v0, Lo9/k;->a:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string v1, "context.contentResolver"

    invoke-static {p2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p2, p1}, Lo9/k;->a(Landroid/content/ContentResolver;Ljava/util/ArrayList;)V

    invoke-virtual {p4}, Lf9/u0;->c()V

    iput-boolean p3, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->r:Z

    :cond_c
    :goto_6
    return-void
.end method
