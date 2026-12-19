.class public final synthetic Lcom/honeyspace/transition/delegate/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lbn/f;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/j;I)V
    .locals 0

    iput p2, p0, Lcom/honeyspace/transition/delegate/b;->e:I

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/b;->h:Lbn/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lcom/honeyspace/transition/delegate/b;->e:I

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/b;->h:Lbn/f;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Lcom/honeyspace/transition/delegate/AppLaunchAnimationDelegate;->c(Lbn/f;)V

    return-void

    :goto_0
    invoke-static {p0}, Lcom/honeyspace/transition/delegate/AppWidgetLaunchAnimationDelegate;->c(Lbn/f;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
