.class public final synthetic Lp4/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# instance fields
.field public final synthetic a:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;


# direct methods
.method public synthetic constructor <init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp4/c;->a:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 6

    sget p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->p:I

    const-string p1, "this$0"

    iget-object p0, p0, Lp4/c;->a:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const p1, 0x7f0a041c

    if-ne p2, p1, :cond_0

    sget-object p1, Lp4/k;->c:Lp4/k;

    goto :goto_0

    :cond_0
    sget-object p1, Lp4/k;->b:Lp4/k;

    :goto_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lp4/f;

    const/4 p2, 0x0

    invoke-direct {v3, p0, p1, p2}, Lp4/f;-><init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;Lp4/k;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v0, p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->o:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getTransparency()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->e(Lp4/k;I)V

    invoke-virtual {p0}, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->c()V

    return-void

    :cond_1
    const-string p0, "dataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p2
.end method
