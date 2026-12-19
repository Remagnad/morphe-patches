.class public final synthetic Lcom/honeyspace/gesture/presentation/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;I)V
    .locals 0

    iput p2, p0, Lcom/honeyspace/gesture/presentation/c;->e:I

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/c;->h:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    iget v0, p0, Lcom/honeyspace/gesture/presentation/c;->e:I

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/c;->h:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->k(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/animation/ValueAnimator;)V

    return-void

    :goto_0
    invoke-static {p0, p1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->l(Lcom/honeyspace/gesture/presentation/GestureTaskListView;Landroid/animation/ValueAnimator;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
