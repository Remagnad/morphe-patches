.class public final Lcom/honeyspace/transition/ShellAnimationDelegateFactory;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/ShellAnimationDelegateFactory$WhenMappings;
    }
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

.field private final transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

.field private final widgetConfigInfoHolder:Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenMgr"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionParams"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "widgetConfigInfoHolder"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object p3, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    iput-object p4, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->widgetConfigInfoHolder:Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    return-void
.end method


# virtual methods
.method public final getDelegate(Lcom/honeyspace/sdk/transition/ShellTransition$Type;Ljava/util/Map;)Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/transition/ShellTransition$Type;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Lcom/honeyspace/transition/anim/BaseAppTransition;",
            ">;)",
            "Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;"
        }
    .end annotation

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitions"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    new-instance p1, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;Ljava/util/Map;)V

    goto :goto_0

    :pswitch_0
    new-instance p1, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->context:Landroid/content/Context;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/transition/delegate/HomePipAnimationDelegate;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Ljava/util/Map;)V

    goto :goto_0

    :pswitch_1
    new-instance p1, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;-><init>(Lcom/honeyspace/sdk/HoneyScreenManager;Ljava/util/Map;)V

    goto :goto_0

    :pswitch_2
    new-instance p1, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/transition/delegate/RecentsCloseAnimationDelegate;-><init>(Lcom/honeyspace/sdk/HoneyScreenManager;Ljava/util/Map;)V

    goto :goto_0

    :pswitch_3
    new-instance p1, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;

    iget-object v1, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    iget-object v3, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    iget-object v4, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->widgetConfigInfoHolder:Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;Ljava/util/Map;)V

    goto :goto_0

    :pswitch_4
    new-instance p1, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;-><init>(Lcom/honeyspace/sdk/HoneyScreenManager;Ljava/util/Map;)V

    goto :goto_0

    :pswitch_5
    new-instance p1, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;Ljava/util/Map;)V

    goto :goto_0

    :pswitch_6
    new-instance p1, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;

    iget-object v0, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->screenMgr:Lcom/honeyspace/sdk/HoneyScreenManager;

    iget-object p0, p0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;->transitionParams:Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;Ljava/util/Map;)V

    :goto_0
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
