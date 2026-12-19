.class public Lcom/android/systemui/shared/launcher/QuickstepInteractionHandlerCompat;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/RemoteViews$InteractionHandler;


# static fields
.field private static final TAG:Ljava/lang/String; = "QuickstepInteractionHandler"


# instance fields
.field private final mFindHostViewAncestorFunc:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Landroid/view/View;",
            "Landroid/appwidget/AppWidgetHostView;",
            ">;"
        }
    .end annotation
.end field

.field private final mGetActivityLaunchOptionsFunc:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Landroid/appwidget/AppWidgetHostView;",
            "Landroid/app/ActivityOptions;",
            ">;"
        }
    .end annotation
.end field

.field private final mGetLaunchCookieFunc:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Landroid/appwidget/AppWidgetHostView;",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/function/Function;Ljava/util/function/Function;Ljava/util/function/Function;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/shared/launcher/QuickstepInteractionHandlerCompat;->mGetActivityLaunchOptionsFunc:Ljava/util/function/Function;

    iput-object p2, p0, Lcom/android/systemui/shared/launcher/QuickstepInteractionHandlerCompat;->mFindHostViewAncestorFunc:Ljava/util/function/Function;

    iput-object p3, p0, Lcom/android/systemui/shared/launcher/QuickstepInteractionHandlerCompat;->mGetLaunchCookieFunc:Ljava/util/function/Function;

    return-void
.end method

.method private findHostViewAncestor(Landroid/view/View;)Landroid/appwidget/AppWidgetHostView;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/launcher/QuickstepInteractionHandlerCompat;->mFindHostViewAncestorFunc:Ljava/util/function/Function;

    invoke-interface {p0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/appwidget/AppWidgetHostView;

    return-object p0
.end method

.method private getActivityLaunchOptions(Landroid/appwidget/AppWidgetHostView;)Landroid/app/ActivityOptions;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/launcher/QuickstepInteractionHandlerCompat;->mGetActivityLaunchOptionsFunc:Ljava/util/function/Function;

    invoke-interface {p0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityOptions;

    return-object p0
.end method

.method private getLaunchCookie(Landroid/appwidget/AppWidgetHostView;)Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/launcher/QuickstepInteractionHandlerCompat;->mGetLaunchCookieFunc:Ljava/util/function/Function;

    invoke-interface {p0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/IBinder;

    return-object p0
.end method


# virtual methods
.method public onInteraction(Landroid/view/View;Landroid/app/PendingIntent;Landroid/widget/RemoteViews$RemoteResponse;)Z
    .locals 5

    invoke-direct {p0, p1}, Lcom/android/systemui/shared/launcher/QuickstepInteractionHandlerCompat;->findHostViewAncestor(Landroid/view/View;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p0, "QuickstepInteractionHandler"

    const-string v1, "View did not have a LauncherAppWidgetHostView ancestor."

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p3, p1}, Landroid/widget/RemoteViews$RemoteResponse;->getLaunchOptions(Landroid/view/View;)Landroid/util/Pair;

    move-result-object p0

    invoke-static {v0, p2, p0}, Landroid/widget/RemoteViews;->startPendingIntent(Landroid/view/View;Landroid/app/PendingIntent;Landroid/util/Pair;)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p3, p1}, Landroid/widget/RemoteViews$RemoteResponse;->getLaunchOptions(Landroid/view/View;)Landroid/util/Pair;

    move-result-object p1

    invoke-direct {p0, v0}, Lcom/android/systemui/shared/launcher/QuickstepInteractionHandlerCompat;->getActivityLaunchOptions(Landroid/appwidget/AppWidgetHostView;)Landroid/app/ActivityOptions;

    move-result-object p3

    invoke-direct {p0, v0}, Lcom/android/systemui/shared/launcher/QuickstepInteractionHandlerCompat;->getLaunchCookie(Landroid/appwidget/AppWidgetHostView;)Landroid/os/IBinder;

    move-result-object p0

    invoke-virtual {p2}, Landroid/app/PendingIntent;->isActivity()Z

    move-result v1

    if-nez v1, :cond_1

    :try_start_0
    invoke-static {}, Landroid/app/ActivityTaskManager;->getService()Landroid/app/IActivityTaskManager;

    move-result-object v1

    invoke-virtual {p2}, Landroid/app/PendingIntent;->getCreatorPackage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Landroid/app/ActivityOptions;->getRemoteAnimationAdapter()Landroid/view/RemoteAnimationAdapter;

    move-result-object v3

    invoke-virtual {p3}, Landroid/app/ActivityOptions;->getRemoteTransition()Landroid/window/RemoteTransition;

    move-result-object v4

    invoke-interface {v1, v2, v3, p0, v4}, Landroid/app/IActivityTaskManager;->registerRemoteTransitionForNextActivityStart(Ljava/lang/String;Landroid/view/RemoteAnimationAdapter;Landroid/os/IBinder;Landroid/window/RemoteTransition;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    const/high16 p0, 0x10000000

    invoke-virtual {p3, p0}, Landroid/app/ActivityOptions;->setPendingIntentLaunchFlags(I)V

    iget-object p0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, Landroid/content/Intent;

    invoke-static {p0, p3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    invoke-static {v0, p2, p0}, Landroid/widget/RemoteViews;->startPendingIntent(Landroid/view/View;Landroid/app/PendingIntent;Landroid/util/Pair;)Z

    move-result p0

    return p0
.end method
