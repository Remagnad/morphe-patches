.class public final synthetic Lvb/g;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I


# direct methods
.method public constructor <init>(ILjava/lang/Object;)V
    .locals 13

    iput p1, p0, Lvb/g;->e:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v2, 0x1

    const-class v4, Lvb/h;

    const-string v5, "onOverlayMoveUpdated"

    const-string v6, "onOverlayMoveUpdated(I)V"

    move-object v1, p0

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v8, 0x1

    const-class v10, Lvb/h;

    const-string v11, "onOverlayStateChanged"

    const-string v12, "onOverlayStateChanged(I)V"

    move-object v7, p0

    move-object v9, p2

    invoke-direct/range {v7 .. v12}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 6

    iget v0, p0, Lvb/g;->e:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lvb/h;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onOverlayMoveUpdated : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lvb/h;->r:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    if-nez p1, :cond_1

    iget-object p0, p0, Lvb/h;->s:Lcom/honeyspace/ui/common/SPayHandler;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/SPayHandler;->updateSpayHandler()V

    goto :goto_0

    :cond_0
    const-string p0, "sPayHandler"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    return-void

    :goto_1
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lvb/h;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x2

    const/4 v2, 0x1

    if-eqz p1, :cond_5

    if-eq p1, v2, :cond_4

    if-eq p1, v0, :cond_3

    const/4 v3, 0x3

    if-eq p1, v3, :cond_2

    const-string v3, "INVALID"

    goto :goto_2

    :cond_2
    const-string v3, "SHOW"

    goto :goto_2

    :cond_3
    const-string v3, "MOVE_TO_HIDE"

    goto :goto_2

    :cond_4
    const-string v3, "MOVE_TO_SHOW"

    goto :goto_2

    :cond_5
    const-string v3, "HIDE"

    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onOverlayStateChanged["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v3, p0, Lvb/h;->l:I

    iput p1, p0, Lvb/h;->l:I

    const-string v4, "contentView"

    if-eqz p1, :cond_8

    if-eq p1, v2, :cond_6

    if-eq p1, v0, :cond_6

    goto :goto_3

    :cond_6
    if-eq v3, p1, :cond_a

    iget-object p1, p0, Lvb/h;->o:Landroid/view/View;

    if-eqz p1, :cond_7

    new-instance v0, Lvb/e;

    invoke-direct {v0, p0, v2}, Lvb/e;-><init>(Lvb/h;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_3

    :cond_7
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_8
    iget-object p1, p0, Lvb/h;->r:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    iget-object p1, p0, Lvb/h;->t:Lum/c;

    if-eqz p1, :cond_9

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {p1, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    iget-object p1, p0, Lvb/h;->o:Landroid/view/View;

    if-eqz p1, :cond_b

    new-instance v0, Lvb/e;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lvb/e;-><init>(Lvb/h;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_a
    :goto_3
    return-void

    :cond_b
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lvb/g;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lvb/g;->a(I)V

    return-object v0

    :goto_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lvb/g;->a(I)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
