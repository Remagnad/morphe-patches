.class public final synthetic Lvb/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lvb/h;


# direct methods
.method public synthetic constructor <init>(Lvb/h;I)V
    .locals 0

    iput p2, p0, Lvb/e;->e:I

    iput-object p1, p0, Lvb/e;->h:Lvb/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    const/4 v0, 0x0

    const-string v1, "contentView"

    iget v2, p0, Lvb/e;->e:I

    const/4 v3, 0x0

    iget-object p0, p0, Lvb/e;->h:Lvb/h;

    const-string v4, "this$0"

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iget-object p0, p0, Lvb/h;->v:Landroidx/dynamicanimation/animation/b;

    invoke-virtual {v0, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    return-void

    :pswitch_1
    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lvb/h;->o:Landroid/view/View;

    if-eqz p0, :cond_0

    int-to-float v0, v3

    invoke-virtual {p0, v0}, Landroid/view/View;->setX(F)V

    return-void

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :goto_0
    invoke-static {p0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lvb/h;->o:Landroid/view/View;

    if-eqz p0, :cond_1

    int-to-float v0, v3

    invoke-virtual {p0, v0}, Landroid/view/View;->setX(F)V

    return-void

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
