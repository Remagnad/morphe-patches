.class public final Lp4/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lkotlin/jvm/internal/z;

.field public final synthetic h:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

.field public final synthetic i:Lp4/k;

.field public final synthetic j:I


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/z;Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;Lp4/k;I)V
    .locals 0

    iput-object p1, p0, Lp4/i;->e:Lkotlin/jvm/internal/z;

    iput-object p2, p0, Lp4/i;->h:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    iput-object p3, p0, Lp4/i;->i:Lp4/k;

    iput p4, p0, Lp4/i;->j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object p2, p0, Lp4/i;->e:Lkotlin/jvm/internal/z;

    iget-object v0, p2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object p2, p0, Lp4/i;->h:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    iget-object v0, p2, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->e:Lp4/m;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v2, "context"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v2, 0x20

    if-ne p1, v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    sget-object p1, Lp4/k;->c:Lp4/k;

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lp4/i;->i:Lp4/k;

    :goto_1
    const-string v2, "theme"

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p0, p0, Lp4/i;->j:I

    invoke-virtual {v0, p1, p0}, Lp4/m;->a(Lp4/k;I)V

    iget-object p0, v0, Lp4/m;->e:Landroid/widget/RemoteViews;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p2, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->k:Landroid/widget/FrameLayout;

    const-string v2, "previewContainer"

    if-eqz v0, :cond_4

    invoke-virtual {p0, p1, v0}, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    iget-object p1, p2, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->k:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    iget-object p1, p2, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->k:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_2

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_2

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    const-string p0, "widgetPreview"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
