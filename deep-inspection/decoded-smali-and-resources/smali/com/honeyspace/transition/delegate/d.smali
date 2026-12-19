.class public final synthetic Lcom/honeyspace/transition/delegate/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lum/a;


# direct methods
.method public synthetic constructor <init>(ILum/a;)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/delegate/d;->e:I

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/d;->h:Lum/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lcom/honeyspace/transition/delegate/d;->e:I

    iget-object p0, p0, Lcom/honeyspace/transition/delegate/d;->h:Lum/a;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Lcom/honeyspace/transition/delegate/TaskLaunchAnimationDelegate;->a(Lum/a;)V

    return-void

    :goto_0
    const-string v0, "$callback"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
