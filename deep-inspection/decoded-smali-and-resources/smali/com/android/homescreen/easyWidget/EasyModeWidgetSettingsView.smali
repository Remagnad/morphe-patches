.class public final Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# static fields
.field public static final synthetic p:I


# instance fields
.field public e:Lp4/m;

.field public h:I

.field public i:Landroid/widget/TextView;

.field public j:Landroid/widget/SeekBar;

.field public k:Landroid/widget/FrameLayout;

.field public l:Landroid/widget/Switch;

.field public m:Landroid/widget/LinearLayout;

.field public n:Landroid/widget/RadioGroup;

.field public o:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private final setTheme(Lp4/k;)V
    .locals 0

    iget p1, p1, Lp4/k;->a:I

    if-nez p1, :cond_0

    const p1, 0x7f0a041d

    goto :goto_0

    :cond_0
    const p1, 0x7f0a041c

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const-string p1, "findViewById(\n          \u2026k\n            }\n        )"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/RadioButton;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void
.end method

.method private final setTransparency(I)V
    .locals 2

    iget-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->j:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->i:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->a(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    const-string p0, "currentTransparencyTextView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    const-string p0, "seekBar"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public final a(I)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const v0, 0x7f1300cb

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    mul-int/lit8 p1, p1, 0x64

    div-int/lit16 p1, p1, 0xff

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "format(\n            cont\u2026MAX_TRANSPARENT\n        )"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final b(Z)V
    .locals 10

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "context"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v2, v2, 0x30

    const/16 v3, 0x20

    if-ne v2, v3, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :cond_2
    :goto_1
    iget-object v2, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->j:Landroid/widget/SeekBar;

    const/4 v3, 0x0

    const-string v4, "seekBar"

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/view/View;->isEnabled()Z

    move-result v2

    if-ne v2, v0, :cond_3

    goto :goto_2

    :cond_3
    iget-object v2, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->j:Landroid/widget/SeekBar;

    if-eqz v2, :cond_6

    invoke-virtual {v2, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object v2, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->i:Landroid/widget/TextView;

    if-eqz v2, :cond_5

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    const v2, 0x7f0a066e

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setEnabled(Z)V

    const v2, 0x7f0a041d

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setEnabled(Z)V

    const v2, 0x7f0a041c

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setEnabled(Z)V

    :goto_2
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lp4/e;

    invoke-direct {v7, p0, p1, v3}, Lp4/e;-><init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;ZLkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->d()V

    goto :goto_3

    :cond_4
    sget-object p1, Lp4/k;->c:Lp4/k;

    invoke-virtual {p0, p1, v1}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->e(Lp4/k;I)V

    :goto_3
    invoke-virtual {p0}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->c()V

    return-void

    :cond_5
    const-string p0, "currentTransparencyTextView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_6
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_7
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public final c()V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.sec.android.app.launcher"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.sec.android.app.launcher.ACTION_EASY_MODE_WIDGET_SETTINGS_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "appWidgetId"

    iget v2, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->h:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public final d()V
    .locals 6

    iget-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->o:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    const-string v1, "dataSource"

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getTheme()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    iget-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->o:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getTransparency()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iget-object v3, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->o:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    if-eqz v3, :cond_3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getTheme()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-nez v3, :cond_0

    sget-object v3, Lp4/k;->b:Lp4/k;

    goto :goto_0

    :cond_0
    sget-object v3, Lp4/k;->c:Lp4/k;

    :goto_0
    invoke-direct {p0, v3}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->setTheme(Lp4/k;)V

    invoke-direct {p0, v0}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->setTransparency(I)V

    iget-object v4, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->e:Lp4/m;

    if-eqz v4, :cond_2

    iget-object v5, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->o:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    if-eqz v5, :cond_1

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getWidgetType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {v4, v1}, Lp4/m;->c(I)V

    invoke-virtual {p0, v3, v0}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->e(Lp4/k;I)V

    return-void

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    const-string p0, "widgetPreview"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final e(Lp4/k;I)V
    .locals 10

    new-instance v2, Lkotlin/jvm/internal/z;

    invoke-direct {v2}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lp4/j;

    const/4 v5, 0x0

    move-object v0, v9

    move-object v1, p0

    move-object v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lp4/j;-><init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;Lkotlin/jvm/internal/z;Lp4/k;ILkotlin/coroutines/Continuation;)V

    const/4 p0, 0x3

    const/4 p1, 0x0

    move-object v3, v6

    move-object v4, v7

    move-object v5, v8

    move-object v6, v9

    move v7, p0

    move-object v8, p1

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onFinishInflate()V
    .locals 2

    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    const v0, 0x7f0a0670

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.widget_settings_seek_bar_text)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->i:Landroid/widget/TextView;

    const v0, 0x7f0a066f

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.widget_settings_seek_bar)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->j:Landroid/widget/SeekBar;

    const v0, 0x7f0a05b3

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.switch_go_dark)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->l:Landroid/widget/Switch;

    const v0, 0x7f0a02c5

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.layout_go_dark)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->m:Landroid/widget/LinearLayout;

    const v0, 0x7f0a041b

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.radioGroup)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/RadioGroup;

    iput-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->n:Landroid/widget/RadioGroup;

    return-void
.end method

.method public final setDataSource(Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;)V
    .locals 1

    const-string v0, "_dataSource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->o:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    return-void
.end method
