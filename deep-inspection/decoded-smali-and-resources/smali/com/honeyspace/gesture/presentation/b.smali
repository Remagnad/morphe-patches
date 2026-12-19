.class public final synthetic Lcom/honeyspace/gesture/presentation/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

.field public final synthetic i:I


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;II)V
    .locals 0

    iput p3, p0, Lcom/honeyspace/gesture/presentation/b;->e:I

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/b;->h:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iput p2, p0, Lcom/honeyspace/gesture/presentation/b;->i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Lcom/honeyspace/gesture/presentation/b;->e:I

    iget v1, p0, Lcom/honeyspace/gesture/presentation/b;->i:I

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/b;->h:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->e(Lcom/honeyspace/gesture/presentation/GestureTaskListView;I)V

    return-void

    :goto_0
    invoke-static {p0, v1}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->i(Lcom/honeyspace/gesture/presentation/GestureTaskListView;I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
