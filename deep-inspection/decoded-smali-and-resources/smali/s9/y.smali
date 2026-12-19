.class public final Ls9/y;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ls9/i0;


# direct methods
.method public synthetic constructor <init>(Ls9/i0;I)V
    .locals 0

    iput p2, p0, Ls9/y;->e:I

    iput-object p1, p0, Ls9/y;->h:Ls9/i0;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ls9/y;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 57
    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 58
    iget-object p0, p0, Ls9/y;->h:Ls9/i0;

    iget-object p0, p0, Ls9/i0;->i:Ls9/e;

    .line 59
    iget-object p0, p0, Ls9/e;->o:Lf9/k2;

    .line 60
    invoke-virtual {p0, p1}, Lf9/k2;->b(Z)V

    return-object v0

    .line 61
    :pswitch_1
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ls9/y;->invoke(Landroid/view/View;)V

    return-object v0

    .line 62
    :pswitch_2
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ls9/y;->invoke(Landroid/view/View;)V

    return-object v0

    .line 63
    :pswitch_3
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ls9/y;->invoke(Landroid/view/View;)V

    return-object v0

    .line 64
    :pswitch_4
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ls9/y;->invoke(Landroid/view/View;)V

    return-object v0

    .line 65
    :pswitch_5
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ls9/y;->invoke(Landroid/view/View;)V

    return-object v0

    .line 66
    :goto_0
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ls9/y;->invoke(Landroid/view/View;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Landroid/view/View;)V
    .locals 12

    const/4 v0, 0x0

    iget v1, p0, Ls9/y;->e:I

    const-string v2, "514"

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-string v5, "it"

    iget-object p0, p0, Ls9/y;->h:Ls9/i0;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_3

    .line 1
    :pswitch_0
    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Ls9/i0;->i:Ls9/e;

    .line 3
    iget-object p0, p0, Ls9/e;->o:Lf9/k2;

    .line 4
    invoke-virtual {p0}, Lf9/k2;->c()V

    .line 5
    sget-object p0, Li9/c;->e:Li9/c;

    const-string p1, "104"

    invoke-virtual {p0, v3, p1}, Li9/c;->c(ILjava/lang/String;)V

    return-void

    .line 6
    :pswitch_1
    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    iget-object p0, p0, Ls9/i0;->i:Ls9/e;

    .line 8
    iget-object p0, p0, Ls9/e;->o:Lf9/k2;

    .line 9
    invoke-virtual {p0}, Lf9/k2;->c()V

    .line 10
    sget-object p0, Li9/c;->e:Li9/c;

    const-string p1, "515"

    invoke-virtual {p0, v4, p1}, Li9/c;->c(ILjava/lang/String;)V

    return-void

    .line 11
    :pswitch_2
    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    iget-object v1, p0, Ls9/i0;->i:Ls9/e;

    .line 13
    iget-object v1, v1, Ls9/e;->o:Lf9/k2;

    .line 14
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v5

    invoke-static {v5}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lf9/i2;

    invoke-direct {v9, v1, v0}, Lf9/i2;-><init>(Lf9/k2;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 16
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "it.context"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ls9/i0;->i:Ls9/e;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.honeyspace.search.ui.setting.SearchLocationSettingActivity"

    .line 18
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 19
    sget-object v1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v4

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v3

    :goto_1
    if-nez v1, :cond_2

    const/high16 v1, 0x10000000

    .line 20
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 21
    :cond_2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v5, "context.resources"

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ls9/e;->e(Landroid/content/res/Resources;)Landroid/app/ActivityOptions;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p0

    .line 22
    invoke-virtual {p1, v0, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const-string p0, "TODO: fail to startTargetSetting"

    .line 23
    invoke-static {p1, p0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 24
    :goto_2
    sget-object p0, Li9/c;->e:Li9/c;

    invoke-virtual {p0, v3, v2}, Li9/c;->c(ILjava/lang/String;)V

    return-void

    .line 25
    :pswitch_3
    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    iget-object p0, p0, Ls9/i0;->i:Ls9/e;

    .line 27
    iget-object p0, p0, Ls9/e;->o:Lf9/k2;

    .line 28
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lf9/i2;

    invoke-direct {v8, p0, v0}, Lf9/i2;-><init>(Lf9/k2;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 30
    sget-object p0, Li9/c;->e:Li9/c;

    invoke-virtual {p0, v4, v2}, Li9/c;->c(ILjava/lang/String;)V

    return-void

    .line 31
    :pswitch_4
    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    sget-object p1, Li9/c;->e:Li9/c;

    const-string v1, "203"

    invoke-virtual {p1, v1}, Li9/c;->d(Ljava/lang/String;)V

    .line 33
    iget-object p0, p0, Ls9/i0;->i:Ls9/e;

    .line 34
    iget-object p1, p0, Ls9/e;->e:Lo9/n;

    .line 35
    iget-object p1, p1, Lo9/n;->h:Lf9/y;

    .line 36
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 37
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lf9/w;

    invoke-direct {v5, p1, v0}, Lf9/w;-><init>(Lf9/y;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 38
    invoke-virtual {p0}, Ls9/e;->b()V

    return-void

    :goto_3
    const-string v0, "v"

    .line 39
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    iget-object v0, p0, Ls9/i0;->i:Ls9/e;

    .line 41
    invoke-virtual {v0}, Ls9/e;->d()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 42
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Ls9/i0;->e:Landroid/content/Context;

    const-class v1, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x14000000

    .line 43
    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 44
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v1

    .line 45
    iget-object p0, p0, Ls9/i0;->i:Ls9/e;

    .line 46
    invoke-virtual {p0, v0}, Ls9/e;->c(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_5

    const-string p0, "display"

    .line 47
    invoke-virtual {v0, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v2, "null cannot be cast to non-null type android.hardware.display.DisplayManager"

    invoke-static {p0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/hardware/display/DisplayManager;

    const-string v2, "com.samsung.android.hardware.display.category.DESKTOP"

    .line 48
    invoke-virtual {p0, v2}, Landroid/hardware/display/DisplayManager;->getDisplays(Ljava/lang/String;)[Landroid/view/Display;

    move-result-object p0

    const-string v2, "displays"

    .line 49
    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v2, p0

    if-nez v2, :cond_3

    move v2, v3

    goto :goto_4

    :cond_3
    move v2, v4

    :goto_4
    xor-int/2addr v2, v3

    if-eqz v2, :cond_4

    .line 50
    aget-object p0, p0, v4

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result v4

    .line 51
    :cond_4
    invoke-virtual {v1, v4}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    .line 52
    :cond_5
    invoke-virtual {v1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    goto :goto_5

    .line 53
    :cond_6
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "v.context"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ls9/y;

    const/4 v1, 0x5

    invoke-direct {v0, p0, v1}, Ls9/y;-><init>(Ls9/i0;I)V

    new-instance v1, Ls9/l;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Ls9/l;-><init>(Ls9/i0;I)V

    invoke-static {p1, v0, v1}, Lk9/c;->q(Landroid/content/Context;Lum/c;Lum/a;)Landroid/app/AlertDialog;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 54
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    .line 55
    :cond_7
    :goto_5
    sget-object p0, Li9/c;->e:Li9/c;

    const-string p1, "1004"

    const-string v0, "TNC_AGREE"

    invoke-virtual {p0, p1, v0}, Li9/c;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "105"

    .line 56
    invoke-virtual {p0, p1}, Li9/c;->d(Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
