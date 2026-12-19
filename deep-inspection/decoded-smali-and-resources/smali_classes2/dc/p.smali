.class public final Ldc/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/app/SemTaskChangeCallback;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkotlinx/coroutines/channels/ProducerScope;

.field public final synthetic c:Lcom/honeyspace/common/log/LogTag;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/common/log/LogTag;Lkotlinx/coroutines/channels/ProducerScope;I)V
    .locals 0

    iput p3, p0, Ldc/p;->a:I

    iput-object p1, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    iput-object p2, p0, Ldc/p;->b:Lkotlinx/coroutines/channels/ProducerScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onActivityRequestedOrientationChanged(II)V
    .locals 3

    iget v0, p0, Ldc/p;->a:I

    const-string v1, ", "

    const-string v2, "onActivityRequestedOrientationChanged - "

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast p0, Ldc/r;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :goto_0
    iget-object p0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast p0, Lwe/c;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onTaskCreated(ILandroid/content/ComponentName;)V
    .locals 6

    iget v0, p0, Ldc/p;->a:I

    const/4 v1, 0x0

    const-string v2, ")"

    const-string v3, ", "

    const-string v4, "RunningTask - Created("

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Ldc/r;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Ldc/r;

    invoke-virtual {v0, p1}, Ldc/r;->b(I)Lyc/g;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object v0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Ldc/r;

    iget-object p0, p0, Ldc/p;->b:Lkotlinx/coroutines/channels/ProducerScope;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    :cond_0
    sget-object p2, Ldc/r;->m:Ljava/util/Set;

    invoke-static {p2, v1}, Lnm/m;->D0(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    new-instance p2, Lyc/a;

    invoke-direct {p2, p1}, Lyc/a;-><init>(Lyc/g;)V

    invoke-interface {p0, p2}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void

    :goto_0
    iget-object v0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Lwe/c;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Lwe/c;

    invoke-static {v0, p1}, Lwe/c;->a(Lwe/c;I)Lye/a;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object v0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Lwe/c;

    iget-object p0, p0, Ldc/p;->b:Lkotlinx/coroutines/channels/ProducerScope;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    :cond_2
    sget-object p2, Lwe/c;->j:Ljava/util/Set;

    invoke-static {p2, v1}, Lnm/m;->D0(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    new-instance p2, Lye/b;

    invoke-direct {p2, p1}, Lye/b;-><init>(Lye/a;)V

    invoke-interface {p0, p2}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onTaskDisplayChanged(II)V
    .locals 0

    iget p2, p0, Ldc/p;->a:I

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p2, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast p2, Ldc/r;

    invoke-virtual {p2, p1}, Ldc/r;->b(I)Lyc/g;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Ldc/p;->b:Lkotlinx/coroutines/channels/ProducerScope;

    new-instance p2, Lyc/b;

    invoke-direct {p2, p1}, Lyc/b;-><init>(Lyc/g;)V

    invoke-interface {p0, p2}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/channels/ChannelResult;->box-impl(Ljava/lang/Object;)Lkotlinx/coroutines/channels/ChannelResult;

    :cond_0
    return-void

    :goto_0
    iget-object p2, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast p2, Lwe/c;

    invoke-static {p2, p1}, Lwe/c;->a(Lwe/c;I)Lye/a;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p0, p0, Ldc/p;->b:Lkotlinx/coroutines/channels/ProducerScope;

    new-instance p2, Lye/c;

    invoke-direct {p2, p1}, Lye/c;-><init>(Lye/a;)V

    invoke-interface {p0, p2}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/channels/ChannelResult;->box-impl(Ljava/lang/Object;)Lkotlinx/coroutines/channels/ChannelResult;

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onTaskMovedToBack(Landroid/app/ActivityManager$RunningTaskInfo;)V
    .locals 5

    iget v0, p0, Ldc/p;->a:I

    const-string v1, ")"

    const-string v2, "RunningTask - MovedToBack("

    const-string v3, "taskInfo"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Ldc/r;

    iget v3, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    invoke-virtual {v0, v3}, Ldc/r;->b(I)Lyc/g;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v3, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v3, Ldc/r;

    iget-object p0, p0, Ldc/p;->b:Lkotlinx/coroutines/channels/ProducerScope;

    iget p1, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p1, Lyc/c;

    invoke-direct {p1, v0}, Lyc/c;-><init>(Lyc/g;)V

    invoke-interface {p0, p1}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/channels/ChannelResult;->box-impl(Ljava/lang/Object;)Lkotlinx/coroutines/channels/ChannelResult;

    :cond_0
    return-void

    :goto_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Lwe/c;

    iget v3, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    invoke-static {v0, v3}, Lwe/c;->a(Lwe/c;I)Lye/a;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v3, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v3, Lwe/c;

    iget-object p0, p0, Ldc/p;->b:Lkotlinx/coroutines/channels/ProducerScope;

    iget p1, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p1, Lye/d;

    invoke-direct {p1, v0}, Lye/d;-><init>(Lye/a;)V

    invoke-interface {p0, p1}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/channels/ChannelResult;->box-impl(Ljava/lang/Object;)Lkotlinx/coroutines/channels/ChannelResult;

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onTaskMovedToFront(Landroid/app/ActivityManager$RunningTaskInfo;)V
    .locals 5

    iget v0, p0, Ldc/p;->a:I

    const-string v1, ")"

    const-string v2, "RunningTask - MovedToFront("

    const-string v3, "taskInfo"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Ldc/r;

    iget v3, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    invoke-virtual {v0, v3}, Ldc/r;->b(I)Lyc/g;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v3, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v3, Ldc/r;

    iget-object p0, p0, Ldc/p;->b:Lkotlinx/coroutines/channels/ProducerScope;

    iget p1, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p1, Lyc/d;

    invoke-direct {p1, v0}, Lyc/d;-><init>(Lyc/g;)V

    invoke-interface {p0, p1}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/channels/ChannelResult;->box-impl(Ljava/lang/Object;)Lkotlinx/coroutines/channels/ChannelResult;

    :cond_0
    return-void

    :goto_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Lwe/c;

    iget v3, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    invoke-static {v0, v3}, Lwe/c;->a(Lwe/c;I)Lye/a;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v3, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v3, Lwe/c;

    iget-object p0, p0, Ldc/p;->b:Lkotlinx/coroutines/channels/ProducerScope;

    iget p1, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p1, Lye/e;

    invoke-direct {p1, v0}, Lye/e;-><init>(Lye/a;)V

    invoke-interface {p0, p1}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/channels/ChannelResult;->box-impl(Ljava/lang/Object;)Lkotlinx/coroutines/channels/ChannelResult;

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onTaskRemoved(I)V
    .locals 14

    iget v0, p0, Ldc/p;->a:I

    const-string v1, ")"

    const-string v2, "RunningTask - Removed("

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Ldc/r;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Ldc/p;->b:Lkotlinx/coroutines/channels/ProducerScope;

    new-instance v1, Lyc/e;

    iget-object p0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast p0, Ldc/r;

    sget-object v2, Ldc/r;->m:Ljava/util/Set;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lyc/g;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x3fe

    move-object v3, p0

    move v4, p1

    invoke-direct/range {v3 .. v12}, Lyc/g;-><init>(IILandroid/content/ComponentName;Landroid/app/ActivityManager$TaskDescription;ZLandroid/graphics/drawable/Drawable;IZI)V

    invoke-direct {v1, p0}, Lyc/e;-><init>(Lyc/g;)V

    invoke-interface {v0, v1}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :goto_0
    iget-object v0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast v0, Lwe/c;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Ldc/p;->b:Lkotlinx/coroutines/channels/ProducerScope;

    new-instance v1, Lye/f;

    iget-object p0, p0, Ldc/p;->c:Lcom/honeyspace/common/log/LogTag;

    check-cast p0, Lwe/c;

    sget-object v2, Lwe/c;->j:Ljava/util/Set;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lye/a;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x3fe

    move-object v3, p0

    move v4, p1

    invoke-direct/range {v3 .. v13}, Lye/a;-><init>(IILandroid/content/ComponentName;Landroid/app/ActivityManager$TaskDescription;ZLandroid/graphics/drawable/Drawable;ILjava/lang/String;ZI)V

    invoke-direct {v1, p0}, Lye/f;-><init>(Lye/a;)V

    invoke-interface {v0, v1}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
