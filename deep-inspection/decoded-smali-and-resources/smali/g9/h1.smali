.class public final Lg9/h1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lg9/l1;


# direct methods
.method public synthetic constructor <init>(Lg9/l1;I)V
    .locals 0

    iput p2, p0, Lg9/h1;->e:I

    iput-object p1, p0, Lg9/h1;->h:Lg9/l1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lg9/h1;->e:I

    iget-object p0, p0, Lg9/h1;->h:Lg9/l1;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object v1, p0, Lg9/l1;->q:Ljava/lang/String;

    const-string v2, "hideApps: "

    invoke-static {v2, p1, v1}, Li4/e;->t(Ljava/lang/String;ZLjava/lang/String;)V

    iget p1, p0, Lg9/l1;->r:I

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lg9/l1;->r:I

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
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget-object v1, p0, Lg9/l1;->q:Ljava/lang/String;

    const-string v2, "gridXFlow: "

    invoke-static {v2, p1, v1}, Landroid/support/v4/media/e;->x(Ljava/lang/String;ILjava/lang/String;)V

    iget p1, p0, Lg9/l1;->r:I

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lg9/l1;->r:I

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1

    move-object v0, p0

    :cond_1
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
