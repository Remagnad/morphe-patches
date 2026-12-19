.class public final synthetic Lcom/honeyspace/ui/common/widget/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/honeyspace/sdk/transition/WidgetInteraction;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/sdk/transition/WidgetInteraction;I)V
    .locals 0

    iput p2, p0, Lcom/honeyspace/ui/common/widget/b;->a:I

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/b;->b:Lcom/honeyspace/sdk/transition/WidgetInteraction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lcom/honeyspace/ui/common/widget/b;->a:I

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/b;->b:Lcom/honeyspace/sdk/transition/WidgetInteraction;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroid/view/View;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/transition/WidgetInteraction;->findHostViewAncestor(Landroid/view/View;)Landroid/appwidget/AppWidgetHostView;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p1, Landroid/appwidget/AppWidgetHostView;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/transition/WidgetInteraction;->getActivityLaunchOptions(Landroid/appwidget/AppWidgetHostView;)Landroid/app/ActivityOptions;

    move-result-object p0

    return-object p0

    :goto_0
    check-cast p1, Landroid/appwidget/AppWidgetHostView;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/transition/WidgetInteraction;->getLaunchCookie(Landroid/appwidget/AppWidgetHostView;)Landroid/os/IBinder;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
