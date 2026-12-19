.class public final synthetic Lie/s1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;I)V
    .locals 0

    iput p2, p0, Lie/s1;->e:I

    iput-object p1, p0, Lie/s1;->h:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    iget v0, p0, Lie/s1;->e:I

    const/4 v1, 0x0

    iget-object p0, p0, Lie/s1;->h:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->d(Landroid/view/View;)Z

    return v1

    :goto_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->d(Landroid/view/View;)Z

    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
