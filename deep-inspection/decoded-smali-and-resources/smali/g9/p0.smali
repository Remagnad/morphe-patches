.class public final Lg9/p0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lg9/c1;


# direct methods
.method public synthetic constructor <init>(Lg9/c1;I)V
    .locals 0

    iput p2, p0, Lg9/p0;->e:I

    iput-object p1, p0, Lg9/p0;->h:Lg9/c1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lg9/p0;->e:I

    iget-object p0, p0, Lg9/p0;->h:Lg9/c1;

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    iget-object p2, p0, Lg9/c1;->r:Ljava/lang/String;

    const-string v1, "workspaceCellX changed "

    invoke-static {v1, p1, p2}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object p0, p0, Lg9/c1;->q:Lf9/f;

    invoke-virtual {p0}, Lf9/f;->a()V

    return-object v0

    :pswitch_2
    iget-object p2, p0, Lg9/c1;->r:Ljava/lang/String;

    const-string v1, "applistCellXForCover changed "

    invoke-static {v1, p1, p2}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object p0, p0, Lg9/c1;->q:Lf9/f;

    invoke-virtual {p0}, Lf9/f;->a()V

    return-object v0

    :pswitch_3
    iget-object p2, p0, Lg9/c1;->r:Ljava/lang/String;

    const-string v1, "applistCellX changed "

    invoke-static {v1, p1, p2}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object p0, p0, Lg9/c1;->q:Lf9/f;

    invoke-virtual {p0}, Lf9/f;->a()V

    return-object v0

    :pswitch_4
    iget-object v1, p0, Lg9/c1;->r:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "gridXFlow changed "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget p1, p0, Lg9/c1;->s:I

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lg9/c1;->s:I

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    move-object v0, p0

    :cond_0
    return-object v0

    :goto_0
    iget-object p2, p0, Lg9/c1;->r:Ljava/lang/String;

    const-string v1, "workspaceCellXForCover changed "

    invoke-static {v1, p1, p2}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget-object p0, p0, Lg9/c1;->q:Lf9/f;

    invoke-virtual {p0}, Lf9/f;->a()V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lg9/p0;->e:I

    iget-object v2, p0, Lg9/p0;->h:Lg9/c1;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lg9/p0;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lg9/p0;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lg9/p0;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_3
    check-cast p1, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;

    iget-object p0, v2, Lg9/c1;->r:Ljava/lang/String;

    const-string p1, "hideApp changed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget p0, v2, Lg9/c1;->s:I

    add-int/lit8 p1, p0, 0x1

    iput p1, v2, Lg9/c1;->s:I

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p0

    iget-object p1, v2, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-interface {p1, p0, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    move-object v0, p0

    :cond_0
    return-object v0

    :pswitch_4
    check-cast p1, Ljava/util/List;

    iget-object p0, v2, Lg9/c1;->r:Ljava/lang/String;

    const-string p1, "launch history changed"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget p0, v2, Lg9/c1;->s:I

    add-int/lit8 p1, p0, 0x1

    iput p1, v2, Lg9/c1;->s:I

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p0

    iget-object p1, v2, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-interface {p1, p0, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1

    move-object v0, p0

    :cond_1
    return-object v0

    :pswitch_5
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    iget-object p1, v2, Lg9/c1;->r:Ljava/lang/String;

    const-string v1, "Pref changed: Apps "

    invoke-static {v1, p0, p1}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    iget p0, v2, Lg9/c1;->s:I

    add-int/lit8 p1, p0, 0x1

    iput p1, v2, Lg9/c1;->s:I

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p0

    iget-object p1, v2, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-interface {p1, p0, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_2

    move-object v0, p0

    :cond_2
    return-object v0

    :pswitch_6
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lg9/p0;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :goto_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lg9/p0;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
