.class public final synthetic Lcom/honeyspace/gesture/extradisplaygesture/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

.field public final synthetic i:Landroid/animation/ValueAnimator;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Landroid/animation/ValueAnimator;I)V
    .locals 0

    iput p3, p0, Lcom/honeyspace/gesture/extradisplaygesture/a;->e:I

    iput-object p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/a;->h:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    iput-object p2, p0, Lcom/honeyspace/gesture/extradisplaygesture/a;->i:Landroid/animation/ValueAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    iget v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/a;->e:I

    iget-object v1, p0, Lcom/honeyspace/gesture/extradisplaygesture/a;->i:Landroid/animation/ValueAnimator;

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/a;->h:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v1, p1}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->d(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Landroid/animation/ValueAnimator;Landroid/animation/ValueAnimator;)V

    return-void

    :goto_0
    invoke-static {p0, v1, p1}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->b(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Landroid/animation/ValueAnimator;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
