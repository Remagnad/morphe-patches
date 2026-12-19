.class public final Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;
.super Landroid/appwidget/AppWidgetProvider;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider$a;
    }
.end annotation


# instance fields
.field public a:Landroid/content/Context;

.field public final b:Lmm/j;

.field public c:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

.field public d:Lp4/m;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    new-instance v0, Lcom/android/homescreen/easyWidget/a;

    invoke-direct {v0, p0}, Lcom/android/homescreen/easyWidget/a;-><init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;->b:Lmm/j;

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 11

    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetProvider;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    if-nez p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;->a:Landroid/content/Context;

    if-eqz p2, :cond_19

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    goto/16 :goto_b

    :cond_1
    const-string v0, "appWidgetId"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    iget-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;->b:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v0, p2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getEasyModeWidgetDataSource(I)Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    move-result-object v0

    iput-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;->c:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    const-string v0, "android.appwidget.action.APPWIDGET_DELETED"

    invoke-static {v0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lp4/a;

    invoke-direct {v6, p0, v2}, Lp4/a;-><init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_2
    iget-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;->a:Landroid/content/Context;

    const-string v3, "context"

    if-eqz v0, :cond_18

    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    const-string v4, "appWidgetManager"

    invoke-static {v0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;->a:Landroid/content/Context;

    if-eqz v4, :cond_17

    new-instance v5, Landroid/content/ComponentName;

    const-class v6, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;

    invoke-direct {v5, v4, v6}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :try_start_0
    invoke-virtual {v0, v5}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v4

    if-eqz v4, :cond_3

    array-length v4, v4
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "getAppWidgetIds IllegalStateException e : "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "EasyModeWidgetUtils"

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    move v4, v1

    :goto_0
    const/4 v5, 0x1

    if-lez v4, :cond_4

    move v4, v5

    goto :goto_1

    :cond_4
    move v4, v1

    :goto_1
    if-nez v4, :cond_5

    return-void

    :cond_5
    const-string v4, "android.appwidget.action.APPWIDGET_UPDATE"

    if-eq v4, p1, :cond_7

    const-string v4, "android.appwidget.action.APPWIDGET_UPDATE_OPTIONS"

    if-eq v4, p1, :cond_7

    const-string v4, "com.sec.android.app.launcher.ACTION_EASY_MODE_WIDGET_SETTINGS_CHANGED"

    if-ne v4, p1, :cond_6

    goto :goto_2

    :cond_6
    move p1, v1

    goto :goto_3

    :cond_7
    :goto_2
    move p1, v5

    :goto_3
    if-eqz p1, :cond_16

    iget-object p1, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;->a:Landroid/content/Context;

    if-eqz p1, :cond_15

    if-eqz p2, :cond_8

    move v4, v5

    goto :goto_4

    :cond_8
    move v4, v1

    :goto_4
    if-eqz v4, :cond_9

    new-array v0, v5, [I

    aput p2, v0, v1

    goto :goto_5

    :cond_9
    new-instance p2, Landroid/content/ComponentName;

    invoke-direct {p2, p1, v6}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p2}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v0

    :goto_5
    const-string p2, "if (isValidWidgetId(appW\u2026ntext))\n                }"

    invoke-static {v0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    array-length p2, v0

    move v4, v1

    :goto_6
    if-ge v4, p2, :cond_16

    aget v6, v0, v4

    new-instance v7, Lp4/m;

    invoke-direct {v7, p1, v1}, Lp4/m;-><init>(Landroid/content/Context;Z)V

    iput-object v7, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;->d:Lp4/m;

    iget-object v8, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;->c:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    const-string v9, "dataSource"

    if-eqz v8, :cond_14

    invoke-virtual {v7, v8, v6}, Lp4/m;->b(Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;I)V

    iget-object v6, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetProvider;->d:Lp4/m;

    if-eqz v6, :cond_13

    iget-object v7, v6, Lp4/m;->g:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    if-eqz v7, :cond_12

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getDarkModeMatch()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    iget-object v8, v6, Lp4/m;->a:Landroid/content/Context;

    if-eqz v7, :cond_c

    invoke-static {v8, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v7

    iget v7, v7, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v7, v7, 0x30

    const/16 v10, 0x20

    if-ne v7, v10, :cond_a

    move v7, v5

    goto :goto_7

    :cond_a
    move v7, v1

    :goto_7
    if-nez v7, :cond_b

    goto :goto_8

    :cond_b
    move v7, v1

    goto :goto_9

    :cond_c
    :goto_8
    move v7, v5

    :goto_9
    sget-object v10, Lp4/k;->c:Lp4/k;

    if-eqz v7, :cond_10

    iget-object v7, v6, Lp4/m;->g:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    if-eqz v7, :cond_f

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getTheme()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    if-nez v7, :cond_d

    sget-object v10, Lp4/k;->b:Lp4/k;

    :cond_d
    iget-object v7, v6, Lp4/m;->g:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    if-eqz v7, :cond_e

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getTransparency()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-virtual {v6, v10, v7}, Lp4/m;->a(Lp4/k;I)V

    goto :goto_a

    :cond_e
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_f
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_10
    const/16 v7, 0xff

    invoke-virtual {v6, v10, v7}, Lp4/m;->a(Lp4/k;I)V

    :goto_a
    iget-object v7, v6, Lp4/m;->g:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    if-eqz v7, :cond_11

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getWidgetType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-virtual {v6, v7}, Lp4/m;->c(I)V

    invoke-static {v8}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v7

    iget v8, v6, Lp4/m;->d:I

    iget-object v6, v6, Lp4/m;->e:Landroid/widget/RemoteViews;

    invoke-virtual {v7, v8, v6}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_6

    :cond_11
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_12
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_13
    const-string p0, "widgetView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_14
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_15
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_16
    return-void

    :cond_17
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_18
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_19
    :goto_b
    return-void
.end method
