.class public final synthetic Lcom/honeyspace/transition/delegate/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

.field public final synthetic i:J

.field public final synthetic j:J


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;JJI)V
    .locals 0

    iput p6, p0, Lcom/honeyspace/transition/delegate/c;->e:I

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/c;->h:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    iput-wide p2, p0, Lcom/honeyspace/transition/delegate/c;->i:J

    iput-wide p4, p0, Lcom/honeyspace/transition/delegate/c;->j:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget v0, p0, Lcom/honeyspace/transition/delegate/c;->e:I

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/c;->h:Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;

    iget-wide v2, p0, Lcom/honeyspace/transition/delegate/c;->j:J

    iget-wide v4, p0, Lcom/honeyspace/transition/delegate/c;->i:J

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {v1, v4, v5, v2, v3}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->a(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;JJ)V

    return-void

    :goto_0
    invoke-static {v1, v4, v5, v2, v3}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->b(Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;JJ)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
