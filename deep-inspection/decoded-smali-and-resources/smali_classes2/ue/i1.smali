.class public final Lue/i1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(ILjava/util/ArrayList;)V
    .locals 0

    iput p1, p0, Lue/i1;->e:I

    iput-object p2, p0, Lue/i1;->h:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lmm/f;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    sget-object p2, Lmm/n;->a:Lmm/n;

    iget v0, p0, Lue/i1;->e:I

    iget-object p0, p0, Lue/i1;->h:Ljava/util/ArrayList;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p1, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/widget/WidgetData;

    iget-object p1, p1, Lmm/f;->h:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/widget/BaseData;->setSpan(Ljava/lang/CharSequence;)V

    return-object p2

    :pswitch_1
    iget-object v0, p1, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/widget/WidgetData;

    iget-object p1, p1, Lmm/f;->h:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/widget/BaseData;->setLabel(Ljava/lang/CharSequence;)V

    return-object p2

    :goto_0
    iget-object v0, p1, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/widget/WidgetData;

    iget-object p1, p1, Lmm/f;->h:Ljava/lang/Object;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/widget/BaseData;->setDescription(Ljava/lang/CharSequence;)V

    return-object p2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lue/i1;->e:I

    sget-object v1, Lmm/n;->a:Lmm/n;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Lmm/f;

    invoke-virtual {p0, p1, p2}, Lue/i1;->a(Lmm/f;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    return-object v1

    :pswitch_1
    check-cast p1, Lmm/f;

    invoke-virtual {p0, p1, p2}, Lue/i1;->a(Lmm/f;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    return-object v1

    :pswitch_2
    check-cast p1, Lee/a;

    iget-object p0, p0, Lue/i1;->h:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v1

    :goto_0
    check-cast p1, Lmm/f;

    invoke-virtual {p0, p1, p2}, Lue/i1;->a(Lmm/f;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
