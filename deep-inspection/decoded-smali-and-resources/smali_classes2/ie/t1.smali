.class public final synthetic Lie/t1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;I)V
    .locals 0

    iput p2, p0, Lie/t1;->e:I

    iput-object p1, p0, Lie/t1;->h:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    iget p1, p0, Lie/t1;->e:I

    const/4 v0, 0x0

    iget-object p0, p0, Lie/t1;->h:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, p2}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->a(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;Landroid/view/MotionEvent;)V

    return v0

    :goto_0
    invoke-static {p0, p2}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->a(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;Landroid/view/MotionEvent;)V

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
