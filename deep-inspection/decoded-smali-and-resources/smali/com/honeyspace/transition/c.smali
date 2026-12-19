.class public final synthetic Lcom/honeyspace/transition/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/c;->e:I

    iput-object p2, p0, Lcom/honeyspace/transition/c;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lcom/honeyspace/transition/c;->e:I

    iget-object p0, p0, Lcom/honeyspace/transition/c;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lum/a;

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->e(Lum/a;)V

    return-void

    :pswitch_1
    check-cast p0, Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->c(Lcom/honeyspace/transition/ShellTransitionManager;)V

    return-void

    :pswitch_2
    check-cast p0, Lcom/honeyspace/transition/utils/TaskRestartedDuringLaunchListener;

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->j(Lcom/honeyspace/transition/utils/TaskRestartedDuringLaunchListener;)V

    return-void

    :pswitch_3
    check-cast p0, Lcom/honeyspace/transition/utils/RunnableList;

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/RunnableList;->executeAllAndDestroy()V

    return-void

    :pswitch_4
    check-cast p0, Lcom/honeyspace/transition/ShellAnimationRunner;

    invoke-static {p0}, Lcom/honeyspace/transition/ShellAnimationRunner;->e(Lcom/honeyspace/transition/ShellAnimationRunner;)V

    return-void

    :goto_0
    check-cast p0, Ljava/lang/Runnable;

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager$startGestureTransition$runner$1;->b(Ljava/lang/Runnable;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
