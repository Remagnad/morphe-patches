.class public final Lp4/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field public final synthetic a:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;


# direct methods
.method public constructor <init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;)V
    .locals 0

    iput-object p1, p0, Lp4/h;->a:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    const-string p3, "seekBar"

    invoke-static {p1, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lp4/h;->a:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    iget-object p1, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->i:Landroid/widget/TextView;

    const/4 p3, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p0, p2}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->a(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->o:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getTheme()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-nez p1, :cond_0

    sget-object p1, Lp4/k;->b:Lp4/k;

    goto :goto_0

    :cond_0
    sget-object p1, Lp4/k;->c:Lp4/k;

    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->e(Lp4/k;I)V

    return-void

    :cond_1
    const-string p0, "dataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p3

    :cond_2
    const-string p0, "currentTransparencyTextView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p3
.end method

.method public final onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    const-string p0, "seekBar"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 6

    const-string v0, "seekBar"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lp4/h;->a:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lp4/g;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lp4/g;-><init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;Landroid/widget/SeekBar;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->p:I

    invoke-virtual {p0}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->c()V

    return-void
.end method
