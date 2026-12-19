.class public final Lp4/m;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Z

.field public final c:Lmm/j;

.field public d:I

.field public final e:Landroid/widget/RemoteViews;

.field public final f:Lkotlinx/coroutines/CoroutineScope;

.field public g:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp4/m;->a:Landroid/content/Context;

    iput-boolean p2, p0, Lp4/m;->b:Z

    new-instance p2, Lg1/y;

    const/16 v0, 0x8

    invoke-direct {p2, v0, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lp4/m;->c:Lmm/j;

    new-instance p2, Landroid/widget/RemoteViews;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f0d005f

    invoke-direct {p2, p1, v0}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    iput-object p2, p0, Lp4/m;->e:Landroid/widget/RemoteViews;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    iput-object p1, p0, Lp4/m;->f:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method


# virtual methods
.method public final a(Lp4/k;I)V
    .locals 6

    sget-object v0, Lp4/k;->c:Lp4/k;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f0600c3

    goto :goto_0

    :cond_0
    const v1, 0x7f0600c4

    :goto_0
    sget-object v2, Ln0/g;->a:Ljava/lang/Object;

    iget-object v2, p0, Lp4/m;->a:Landroid/content/Context;

    invoke-static {v2, v1}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result v1

    iget-object v3, p0, Lp4/m;->e:Landroid/widget/RemoteViews;

    const v4, 0x7f0a0660

    const-string v5, "setColorFilter"

    invoke-virtual {v3, v4, v5, v1}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const-string v1, "setImageAlpha"

    invoke-virtual {v3, v4, v1, p2}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    iget-object p0, p0, Lp4/m;->c:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    const-string v1, "whiteBgColorUpdater"

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;->getDarkFont()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    sget-object v1, Lp4/k;->b:Lp4/k;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/16 v4, 0x7f

    if-eqz v1, :cond_1

    if-nez p0, :cond_3

    if-le p2, v4, :cond_2

    goto :goto_1

    :cond_1
    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz p0, :cond_2

    if-ge p2, v4, :cond_2

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    const/4 p0, 0x1

    :goto_2
    if-eqz p0, :cond_4

    const p0, 0x7f0600d1

    goto :goto_3

    :cond_4
    const p0, 0x7f0600d0

    :goto_3
    invoke-static {v2, p0}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result p0

    const p1, 0x7f0a019c

    invoke-virtual {v3, p1, p0}, Landroid/widget/RemoteViews;->setTextColor(II)V

    return-void
.end method

.method public final b(Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;I)V
    .locals 8

    iput-object p1, p0, Lp4/m;->g:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    iput p2, p0, Lp4/m;->d:I

    iget-boolean p1, p0, Lp4/m;->b:Z

    if-nez p1, :cond_0

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string p2, "com.android.settings"

    const-string v0, "com.android.settings.Settings$EasyModeAppActivity"

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p2, p0, Lp4/m;->e:Landroid/widget/RemoteViews;

    const/high16 v0, 0x4000000

    iget-object v1, p0, Lp4/m;->a:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {v1, v2, p1, v0}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    const v0, 0x7f0a0663

    invoke-virtual {p2, v0, p1}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    :cond_0
    iget-object p1, p0, Lp4/m;->g:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    const/4 p2, 0x0

    const-string v0, "dataSource"

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getWidgetType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const/4 v1, -0x1

    if-ne p1, v1, :cond_2

    iget-object v2, p0, Lp4/m;->f:Lkotlinx/coroutines/CoroutineScope;

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lp4/l;

    invoke-direct {v5, p0, p2}, Lp4/l;-><init>(Lp4/m;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object p1, p0, Lp4/m;->g:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getWidgetType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lp4/m;->c(I)V

    goto :goto_0

    :cond_1
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p2

    :cond_2
    :goto_0
    return-void

    :cond_3
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p2
.end method

.method public final c(I)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lp4/m;->e:Landroid/widget/RemoteViews;

    iget-object p0, p0, Lp4/m;->a:Landroid/content/Context;

    const v0, 0x7f1300c4

    invoke-virtual {p0, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p0

    const v0, 0x7f0a019c

    invoke-virtual {p1, v0, p0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
