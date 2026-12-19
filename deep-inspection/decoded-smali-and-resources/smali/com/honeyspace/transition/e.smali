.class public final synthetic Lcom/honeyspace/transition/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;I)V
    .locals 0

    iput p2, p0, Lcom/honeyspace/transition/e;->e:I

    iput-object p1, p0, Lcom/honeyspace/transition/e;->h:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lcom/honeyspace/transition/e;->e:I

    iget-object p0, p0, Lcom/honeyspace/transition/e;->h:Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->b(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void

    :pswitch_1
    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->g(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void

    :goto_0
    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->i(Lcom/honeyspace/transition/delegate/ShellAnimationDelegate;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
