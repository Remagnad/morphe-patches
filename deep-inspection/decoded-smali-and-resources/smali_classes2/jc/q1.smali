.class public final Ljc/q1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Ljc/q1;->e:I

    iput-object p2, p0, Ljc/q1;->h:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/database/entity/ItemData;)Lcom/honeyspace/sdk/source/entity/ComponentKey;
    .locals 2

    iget v0, p0, Ljc/q1;->e:I

    const-string v1, "it"

    iget-object p0, p0, Ljc/q1;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lld/c;

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lld/f;->c(Lcom/honeyspace/sdk/database/entity/ItemData;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    return-object p0

    :goto_0
    check-cast p0, Lld/d;

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lld/f;->c(Lcom/honeyspace/sdk/database/entity/ItemData;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Landroidx/activity/result/a;)V
    .locals 7

    iget v0, p0, Ljc/q1;->e:I

    const-string v1, "query"

    const-string v2, ""

    const/4 v3, -0x1

    const-string v4, "resultCallback: code = "

    const/4 v5, 0x0

    iget-object p0, p0, Ljc/q1;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    check-cast p0, Loj/k;

    if-eqz p1, :cond_0

    iget v0, p1, Landroidx/activity/result/a;->e:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v5

    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    iget v0, p1, Landroidx/activity/result/a;->e:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    :cond_1
    if-nez v5, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v3, :cond_6

    iget-object p1, p1, Landroidx/activity/result/a;->h:Landroid/content/Intent;

    if-eqz p1, :cond_4

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    move-object v2, p1

    :cond_4
    :goto_1
    iget-object p1, p0, Loj/k;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

    iget-object p1, p1, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;->x:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Loj/k;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

    invoke-virtual {p1, v2}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;->i(Ljava/lang/String;)V

    iget-object p1, p0, Loj/k;->r:Landroid/widget/EditText;

    if-eqz p1, :cond_5

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    iget-object p0, p0, Loj/k;->r:Landroid/widget/EditText;

    if-eqz p0, :cond_8

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setSelection(I)V

    goto :goto_3

    :cond_6
    :goto_2
    if-nez v5, :cond_7

    goto :goto_3

    :cond_7
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    :cond_8
    :goto_3
    return-void

    :goto_4
    check-cast p0, Lqk/c;

    if-eqz p1, :cond_9

    iget v0, p1, Landroidx/activity/result/a;->e:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_5

    :cond_9
    move-object v0, v5

    :goto_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_a

    iget v0, p1, Landroidx/activity/result/a;->e:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    :cond_a
    if-nez v5, :cond_b

    goto :goto_7

    :cond_b
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v3, :cond_f

    iget-object p1, p1, Landroidx/activity/result/a;->h:Landroid/content/Intent;

    if-eqz p1, :cond_d

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_c

    goto :goto_6

    :cond_c
    move-object v2, p1

    :cond_d
    :goto_6
    iget-object p1, p0, Lqk/c;->h:Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

    iget-object p1, p1, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, Lqk/c;->h:Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

    invoke-virtual {p1, v2}, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->q(Ljava/lang/String;)V

    iget-object p1, p0, Lqk/c;->o:Landroid/widget/EditText;

    if-eqz p1, :cond_e

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_e
    iget-object p0, p0, Lqk/c;->o:Landroid/widget/EditText;

    if-eqz p0, :cond_f

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_f
    :goto_7
    return-void

    :pswitch_data_0
    .packed-switch 0xf
        :pswitch_0
    .end packed-switch
.end method

.method public final c(Lhn/a;)V
    .locals 2

    iget v0, p0, Ljc/q1;->e:I

    iget-object p0, p0, Ljc/q1;->h:Ljava/lang/Object;

    const-string v1, "$receiver"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "type"

    sget-object v1, Ljn/d1;->a:Ljn/v0;

    invoke-static {p1, v0, v1}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "kotlinx.serialization.Polymorphic<"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast p0, Lgn/e;

    iget-object p0, p0, Lgn/e;->b:Lbn/c;

    check-cast p0, Lkotlin/jvm/internal/e;

    invoke-virtual {p0}, Lkotlin/jvm/internal/e;->b()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x3e

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lhn/i;->a:Lhn/i;

    const/4 v1, 0x0

    new-array v1, v1, [Lhn/g;

    invoke-static {p0, v0, v1}, Lzn/a;->g(Ljava/lang/String;Lhn/k;[Lhn/g;)Lhn/h;

    move-result-object p0

    const-string v0, "value"

    invoke-static {p1, v0, p0}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    return-void

    :goto_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljn/e1;

    iget-object v0, p0, Ljn/e1;->b:Lgn/b;

    invoke-interface {v0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object v0

    const-string v1, "first"

    invoke-static {p1, v1, v0}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    iget-object v0, p0, Ljn/e1;->c:Lgn/b;

    invoke-interface {v0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object v0

    const-string v1, "second"

    invoke-static {p1, v1, v0}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    iget-object p0, p0, Ljn/e1;->d:Lgn/b;

    invoke-interface {p0}, Lgn/b;->getDescriptor()Lhn/g;

    move-result-object p0

    const-string v0, "third"

    invoke-static {p1, v0, p0}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x16
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ljc/q1;->e:I

    const-string v2, ": "

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-string v6, "it"

    iget-object v7, p0, Ljc/q1;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_4

    .line 7
    :pswitch_1
    check-cast p1, Ljava/util/Map$Entry;

    .line 8
    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    check-cast v7, Ljn/r0;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {v7, p1}, Ljn/r0;->h(I)Lhn/g;

    move-result-object p1

    invoke-interface {p1}, Lhn/g;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 10
    :pswitch_2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 11
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v7, Lhn/h;

    .line 12
    iget-object v0, v7, Lhn/h;->b:[Ljava/lang/String;

    .line 13
    aget-object v0, v0, p0

    .line 14
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    iget-object v0, v7, Lhn/h;->c:[Lhn/g;

    .line 16
    aget-object p0, v0, p0

    .line 17
    invoke-interface {p0}, Lhn/g;->a()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 18
    :pswitch_3
    check-cast p1, Lhn/a;

    invoke-virtual {p0, p1}, Ljc/q1;->c(Lhn/a;)V

    return-object v0

    .line 19
    :pswitch_4
    check-cast p1, Lan/c;

    .line 20
    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7, p1}, Ldn/n;->G0(Ljava/lang/CharSequence;Lan/c;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 22
    :pswitch_5
    check-cast p1, Lnm/r;

    .line 23
    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    check-cast v7, Lum/e;

    iget p0, p1, Lnm/r;->a:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iget-object p1, p1, Lnm/r;->b:Ljava/lang/Object;

    invoke-interface {v7, p0, p1}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    return-object p0

    .line 25
    :pswitch_6
    check-cast p1, Lbn/r;

    .line 26
    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    check-cast v7, Lkotlin/jvm/internal/c0;

    .line 28
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    iget p0, p1, Lbn/r;->a:I

    if-nez p0, :cond_0

    const-string p0, "*"

    goto :goto_2

    .line 30
    :cond_0
    iget-object p1, p1, Lbn/r;->b:Lbn/p;

    instance-of v0, p1, Lkotlin/jvm/internal/c0;

    if-eqz v0, :cond_1

    move-object v3, p1

    check-cast v3, Lkotlin/jvm/internal/c0;

    :cond_1
    if-eqz v3, :cond_3

    invoke-virtual {v3, v5}, Lkotlin/jvm/internal/c0;->a(Z)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    move-object p1, v0

    goto :goto_1

    :cond_3
    :goto_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 31
    :goto_1
    invoke-static {p0}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result p0

    if-eqz p0, :cond_6

    if-eq p0, v5, :cond_5

    const/4 v0, 0x2

    if-ne p0, v0, :cond_4

    const-string p0, "out "

    .line 32
    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_4
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_5
    const-string p0, "in "

    .line 33
    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_6
    move-object p0, p1

    :goto_2
    return-object p0

    .line 34
    :pswitch_7
    check-cast v7, Lnm/a;

    if-ne p1, v7, :cond_7

    const-string p0, "(this Collection)"

    goto :goto_3

    :cond_7
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_3
    return-object p0

    .line 35
    :pswitch_8
    check-cast p1, Landroidx/activity/result/a;

    invoke-virtual {p0, p1}, Ljc/q1;->b(Landroidx/activity/result/a;)V

    return-object v0

    .line 36
    :pswitch_9
    check-cast p1, Landroidx/activity/result/a;

    invoke-virtual {p0, p1}, Ljc/q1;->b(Landroidx/activity/result/a;)V

    return-object v0

    .line 37
    :pswitch_a
    check-cast p1, Landroid/view/View;

    .line 38
    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    check-cast v7, Loj/g;

    .line 40
    invoke-virtual {v7}, Loj/g;->a()Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

    move-result-object p0

    .line 41
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lpj/e;

    invoke-direct {v7, p1, p0, v3}, Lpj/e;-><init>(Landroid/view/View;Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 43
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 44
    :pswitch_b
    check-cast p1, Llf/i0;

    const-string p0, "item"

    .line 45
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    invoke-virtual {p1}, Llf/i0;->getId()I

    move-result p0

    check-cast v7, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p1

    if-ne p0, p1, :cond_8

    move v4, v5

    :cond_8
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 47
    :pswitch_c
    check-cast p1, Lcom/honeyspace/sdk/source/entity/IconStyle;

    const-string p0, "style"

    .line 48
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    check-cast v7, Lof/b5;

    .line 50
    iget-object p0, v7, Lof/b5;->o:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    .line 51
    invoke-virtual {p0, p1, v5}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;->changeWhiteBgTextColor(Lcom/honeyspace/sdk/source/entity/IconStyle;I)V

    return-object v0

    .line 52
    :pswitch_d
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ljc/q1;->invoke(Landroid/view/View;)V

    return-object v0

    .line 53
    :pswitch_e
    check-cast p1, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;

    .line 54
    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    check-cast v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;

    invoke-static {p1, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 56
    :pswitch_f
    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    const-string p0, "appItem"

    .line 57
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    check-cast v7, Ljf/q;

    .line 59
    iget-object v0, v7, Ljf/q;->n:Landroid/content/Context;

    .line 60
    invoke-virtual {p0, v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->updateSuspendState(Landroid/content/Context;)V

    .line 61
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    .line 62
    iget-object v0, v7, Ljf/q;->B:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    .line 63
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/AppTimerDataSource;->getIconState(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/sdk/source/entity/IconState;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    .line 64
    new-instance p0, Llf/b0;

    const/4 v0, -0x1

    invoke-direct {p0, p1, v0, v0, v0}, Llf/b0;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;III)V

    return-object p0

    .line 65
    :pswitch_10
    check-cast p1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    .line 66
    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result p0

    check-cast v7, Lkotlin/jvm/internal/x;

    iget p1, v7, Lkotlin/jvm/internal/x;->e:I

    if-eq p0, p1, :cond_9

    move v4, v5

    :cond_9
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 68
    :pswitch_11
    check-cast p1, Lye/a;

    .line 69
    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    check-cast v7, Lye/g;

    invoke-virtual {v7}, Lye/g;->a()Lye/a;

    move-result-object p0

    .line 71
    iget p0, p0, Lye/a;->a:I

    .line 72
    iget p1, p1, Lye/a;->a:I

    if-ne p1, p0, :cond_a

    move v4, v5

    :cond_a
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 73
    :pswitch_12
    check-cast p1, Ljava/lang/Boolean;

    .line 74
    check-cast v7, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    .line 75
    iget-object p0, v7, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->X:Landroidx/lifecycle/MediatorLiveData;

    .line 76
    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->e()Lue/c0;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-object v0

    .line 77
    :pswitch_13
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ljc/q1;->invoke(Landroid/view/View;)V

    return-object v0

    .line 78
    :pswitch_14
    check-cast p1, Lcom/honeyspace/ui/common/util/GroupTask;

    .line 79
    check-cast v7, Lld/j;

    sget-object p0, Lld/j;->s:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    .line 80
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_b

    .line 81
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTask1()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object p0

    iget-object p0, p0, Lcom/android/systemui/shared/recents/model/Task;->topActivity:Landroid/content/ComponentName;

    if-nez p0, :cond_c

    :cond_b
    move v4, v5

    .line 82
    :cond_c
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 83
    :pswitch_15
    check-cast p1, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {p0, p1}, Ljc/q1;->a(Lcom/honeyspace/sdk/database/entity/ItemData;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    return-object p0

    .line 84
    :pswitch_16
    check-cast p1, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {p0, p1}, Ljc/q1;->a(Lcom/honeyspace/sdk/database/entity/ItemData;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    return-object p0

    .line 85
    :pswitch_17
    check-cast p1, Lod/a;

    const-string p0, "added"

    .line 86
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    iget-object p0, p1, Lod/a;->a:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    check-cast v7, Lod/a;

    .line 88
    iget-object v0, v7, Lod/a;->a:Lcom/honeyspace/sdk/source/entity/AppItem;

    .line 89
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 90
    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    .line 91
    iget-object p1, v7, Lod/a;->a:Lcom/honeyspace/sdk/source/entity/AppItem;

    .line 92
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    move v4, v5

    :cond_d
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 93
    :pswitch_18
    check-cast p1, Lyc/g;

    .line 94
    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    check-cast v7, Lyc/g;

    invoke-static {p1, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 96
    :goto_4
    check-cast p1, Lhn/a;

    invoke-virtual {p0, p1}, Ljc/q1;->c(Lhn/a;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final invoke(Landroid/view/View;)V
    .locals 1

    iget v0, p0, Ljc/q1;->e:I

    iget-object p0, p0, Ljc/q1;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v0, "it"

    .line 1
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    check-cast p0, Lse/j;

    .line 3
    iput-object p1, p0, Lse/j;->C:Landroid/view/View;

    .line 4
    invoke-virtual {p0}, Lse/j;->I()V

    return-void

    :goto_0
    const-string v0, "view"

    .line 5
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-static {p1, p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->i(Landroid/view/View;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method
