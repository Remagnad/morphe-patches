.class public final Lcom/honeyspace/core/repository/b1;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkotlinx/coroutines/channels/ProducerScope;

.field public final synthetic c:Lcom/honeyspace/common/log/LogTag;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/channels/ProducerScope;Lcom/honeyspace/core/repository/d1;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/honeyspace/core/repository/b1;->a:I

    .line 1
    iput-object p1, p0, Lcom/honeyspace/core/repository/b1;->b:Lkotlinx/coroutines/channels/ProducerScope;

    iput-object p2, p0, Lcom/honeyspace/core/repository/b1;->c:Lcom/honeyspace/common/log/LogTag;

    const/4 p1, 0x0

    .line 2
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method public constructor <init>(Lrc/h;Lkotlinx/coroutines/channels/ProducerScope;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcom/honeyspace/core/repository/b1;->a:I

    .line 3
    iput-object p1, p0, Lcom/honeyspace/core/repository/b1;->c:Lcom/honeyspace/common/log/LogTag;

    iput-object p2, p0, Lcom/honeyspace/core/repository/b1;->b:Lkotlinx/coroutines/channels/ProducerScope;

    const/4 p1, 0x0

    .line 4
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public final onChange(Z)V
    .locals 3

    iget v0, p0, Lcom/honeyspace/core/repository/b1;->a:I

    iget-object v1, p0, Lcom/honeyspace/core/repository/b1;->b:Lkotlinx/coroutines/channels/ProducerScope;

    iget-object v2, p0, Lcom/honeyspace/core/repository/b1;->c:Lcom/honeyspace/common/log/LogTag;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    new-instance p0, Lcom/honeyspace/core/repository/y0;

    check-cast v2, Lcom/honeyspace/core/repository/d1;

    const/4 p1, 0x1

    invoke-direct {p0, v2, p1}, Lcom/honeyspace/core/repository/y0;-><init>(Lcom/honeyspace/core/repository/d1;I)V

    invoke-interface {v1, p0}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :goto_0
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    check-cast v2, Lrc/h;

    iget-object p0, v2, Lrc/h;->e:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object p1, Lrc/h;->o:Landroid/net/Uri;

    const-string v0, "getVisualCueInfo"

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v0, v2, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    invoke-interface {v1, p0}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
