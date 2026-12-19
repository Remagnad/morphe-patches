.class public Lcom/android/systemui/shared/launcher/AppWidgetHostCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public setInteractionHandler(Landroid/appwidget/AppWidgetHost;Ljava/util/function/Function;Ljava/util/function/Function;Ljava/util/function/Function;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/appwidget/AppWidgetHost;",
            "Ljava/util/function/Function<",
            "Landroid/appwidget/AppWidgetHostView;",
            "Landroid/app/ActivityOptions;",
            ">;",
            "Ljava/util/function/Function<",
            "Landroid/view/View;",
            "Landroid/appwidget/AppWidgetHostView;",
            ">;",
            "Ljava/util/function/Function<",
            "Landroid/appwidget/AppWidgetHostView;",
            "Landroid/os/IBinder;",
            ">;)V"
        }
    .end annotation

    new-instance p0, Lcom/android/systemui/shared/launcher/QuickstepInteractionHandlerCompat;

    invoke-direct {p0, p2, p3, p4}, Lcom/android/systemui/shared/launcher/QuickstepInteractionHandlerCompat;-><init>(Ljava/util/function/Function;Ljava/util/function/Function;Ljava/util/function/Function;)V

    invoke-virtual {p1, p0}, Landroid/appwidget/AppWidgetHost;->setInteractionHandler(Landroid/widget/RemoteViews$InteractionHandler;)V

    return-void
.end method
