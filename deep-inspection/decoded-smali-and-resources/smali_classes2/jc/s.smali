.class public final Ljc/s;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/ArrayList;

.field public h:Ljava/util/List;

.field public i:Lkotlin/jvm/internal/x;

.field public j:Ljava/util/Iterator;

.field public k:Lcom/honeyspace/sdk/source/entity/BaseItem;

.field public l:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public m:Lkotlinx/coroutines/CoroutineScope;

.field public n:I

.field public o:Z

.field public p:I

.field public synthetic q:Ljava/lang/Object;

.field public final synthetic r:Ljava/util/ArrayList;

.field public final synthetic s:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public final synthetic t:Z

.field public final synthetic u:Lum/a;

.field public final synthetic v:I


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZLum/a;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljc/s;->r:Ljava/util/ArrayList;

    iput-object p2, p0, Ljc/s;->s:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-boolean p3, p0, Ljc/s;->t:Z

    iput-object p4, p0, Ljc/s;->u:Lum/a;

    iput p5, p0, Ljc/s;->v:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    new-instance v7, Ljc/s;

    iget-object v1, p0, Ljc/s;->r:Ljava/util/ArrayList;

    iget-object v2, p0, Ljc/s;->s:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-boolean v3, p0, Ljc/s;->t:Z

    iget-object v4, p0, Ljc/s;->u:Lum/a;

    iget v5, p0, Ljc/s;->v:I

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Ljc/s;-><init>(Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZLum/a;ILkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Ljc/s;->q:Ljava/lang/Object;

    return-object v7
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljc/s;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljc/s;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljc/s;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ljc/s;->p:I

    const/4 v3, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v1, v0, Ljc/s;->q:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v2, v0, Ljc/s;->k:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v7, v0, Ljc/s;->j:Ljava/util/Iterator;

    iget-object v8, v0, Ljc/s;->i:Lkotlin/jvm/internal/x;

    iget-object v9, v0, Ljc/s;->h:Ljava/util/List;

    iget-object v10, v0, Ljc/s;->e:Ljava/util/ArrayList;

    iget-object v11, v0, Ljc/s;->q:Ljava/lang/Object;

    check-cast v11, Lkotlinx/coroutines/CoroutineScope;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    :cond_2
    move-object v12, v9

    move-object v13, v10

    move-object v14, v11

    move-object v10, v7

    move-object v11, v8

    goto/16 :goto_4

    :cond_3
    iget-boolean v2, v0, Ljc/s;->o:Z

    iget v7, v0, Ljc/s;->n:I

    iget-object v8, v0, Ljc/s;->l:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v9, v0, Ljc/s;->k:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v10, v0, Ljc/s;->j:Ljava/util/Iterator;

    iget-object v11, v0, Ljc/s;->i:Lkotlin/jvm/internal/x;

    iget-object v12, v0, Ljc/s;->h:Ljava/util/List;

    iget-object v13, v0, Ljc/s;->e:Ljava/util/ArrayList;

    iget-object v14, v0, Ljc/s;->q:Ljava/lang/Object;

    check-cast v14, Lkotlinx/coroutines/CoroutineScope;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move v4, v2

    move-object/from16 v2, p1

    goto/16 :goto_2

    :cond_4
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Ljc/s;->q:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iget-object v9, v0, Ljc/s;->r:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-lez v10, :cond_d

    new-instance v10, Lkotlin/jvm/internal/x;

    invoke-direct {v10}, Lkotlin/jvm/internal/x;-><init>()V

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move-object v14, v2

    move-object v13, v7

    move-object v12, v8

    move-object v11, v10

    move-object v10, v9

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-interface {v9}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    iget-object v8, v0, Ljc/s;->s:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v8, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)Lfc/i;

    move-result-object v2

    if-eqz v2, :cond_6

    :cond_5
    :goto_1
    move-object v2, v9

    move-object v7, v10

    move-object v8, v11

    move-object v9, v12

    move-object v10, v13

    move-object v11, v14

    goto/16 :goto_3

    :cond_6
    invoke-static {v8}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)Lgc/a;

    move-result-object v2

    invoke-interface {v9}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    iput-object v14, v0, Ljc/s;->q:Ljava/lang/Object;

    iput-object v13, v0, Ljc/s;->e:Ljava/util/ArrayList;

    iput-object v12, v0, Ljc/s;->h:Ljava/util/List;

    iput-object v11, v0, Ljc/s;->i:Lkotlin/jvm/internal/x;

    iput-object v10, v0, Ljc/s;->j:Ljava/util/Iterator;

    iput-object v9, v0, Ljc/s;->k:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iput-object v8, v0, Ljc/s;->l:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v14, v0, Ljc/s;->m:Lkotlinx/coroutines/CoroutineScope;

    iget v15, v0, Ljc/s;->v:I

    iput v15, v0, Ljc/s;->n:I

    iget-boolean v4, v0, Ljc/s;->t:Z

    iput-boolean v4, v0, Ljc/s;->o:Z

    iput v6, v0, Ljc/s;->p:I

    check-cast v2, Ldc/m;

    invoke-virtual {v2, v7, v0}, Ldc/m;->d(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_7

    return-object v1

    :cond_7
    move v7, v15

    :goto_2
    check-cast v2, Lfc/i;

    if-eqz v2, :cond_9

    invoke-virtual {v8}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A()Z

    move-result v4

    if-eqz v4, :cond_8

    iget v4, v11, Lkotlin/jvm/internal/x;->e:I

    add-int/lit8 v15, v4, 0x1

    iput v15, v11, Lkotlin/jvm/internal/x;->e:I

    add-int/2addr v7, v4

    invoke-static {v7, v2, v8}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->a(ILfc/i;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)V

    goto :goto_1

    :cond_8
    invoke-virtual {v2}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_9
    if-eqz v4, :cond_5

    invoke-virtual {v8}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A()Z

    move-result v2

    if-eqz v2, :cond_5

    instance-of v2, v9, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v2, :cond_a

    new-instance v2, Lfc/h;

    move-object v4, v9

    check-cast v4, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-direct {v2, v4}, Lfc/h;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;)V

    iget v4, v11, Lkotlin/jvm/internal/x;->e:I

    add-int/lit8 v15, v4, 0x1

    iput v15, v11, Lkotlin/jvm/internal/x;->e:I

    add-int/2addr v7, v4

    invoke-static {v7, v2, v8}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->a(ILfc/i;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)V

    goto :goto_1

    :cond_a
    instance-of v2, v9, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v2, :cond_5

    move-object v2, v9

    check-cast v2, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v2, v7}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setCellX(I)V

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setCellY(I)V

    invoke-virtual {v8, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->f0(Lcom/honeyspace/sdk/source/entity/PendingItem;)V

    goto/16 :goto_1

    :goto_3
    instance-of v4, v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v4, :cond_2

    move-object v4, v2

    check-cast v4, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v12

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v4

    iget-object v13, v0, Ljc/s;->s:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v13}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object v13

    const-string v14, "AddToHotSeat"

    invoke-static {v13, v14}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v13

    if-eqz v13, :cond_2

    new-instance v14, Lmm/f;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v14, v12, v4}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v11, v0, Ljc/s;->q:Ljava/lang/Object;

    iput-object v10, v0, Ljc/s;->e:Ljava/util/ArrayList;

    iput-object v9, v0, Ljc/s;->h:Ljava/util/List;

    iput-object v8, v0, Ljc/s;->i:Lkotlin/jvm/internal/x;

    iput-object v7, v0, Ljc/s;->j:Ljava/util/Iterator;

    iput-object v2, v0, Ljc/s;->k:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iput-object v3, v0, Ljc/s;->l:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v3, v0, Ljc/s;->m:Lkotlinx/coroutines/CoroutineScope;

    iput v5, v0, Ljc/s;->p:I

    invoke-interface {v13, v14, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_2

    return-object v1

    :goto_4
    iget-boolean v4, v0, Ljc/s;->t:Z

    if-eqz v4, :cond_b

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v12, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b
    const/4 v4, 0x3

    goto/16 :goto_0

    :cond_c
    move-object v2, v1

    move-object v1, v12

    move-object v8, v13

    goto :goto_5

    :cond_d
    move-object v2, v1

    move-object v1, v8

    move-object v8, v7

    :goto_5
    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    xor-int/2addr v4, v6

    if-eqz v4, :cond_e

    iget-object v4, v0, Ljc/s;->s:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-static {v4}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object v4

    const-string v5, "AddToHome"

    invoke-static {v4, v5}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    if-eqz v4, :cond_e

    new-instance v5, Lcom/honeyspace/sdk/source/entity/AddToHomeSharedEventData;

    iget-boolean v7, v0, Ljc/s;->t:Z

    xor-int/lit8 v9, v7, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0xc

    const/4 v13, 0x0

    move-object v7, v5

    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/sdk/source/entity/AddToHomeSharedEventData;-><init>(Ljava/util/List;ZZLjava/lang/String;ILkotlin/jvm/internal/f;)V

    iput-object v1, v0, Ljc/s;->q:Ljava/lang/Object;

    iput-object v3, v0, Ljc/s;->e:Ljava/util/ArrayList;

    iput-object v3, v0, Ljc/s;->h:Ljava/util/List;

    iput-object v3, v0, Ljc/s;->i:Lkotlin/jvm/internal/x;

    iput-object v3, v0, Ljc/s;->j:Ljava/util/Iterator;

    iput-object v3, v0, Ljc/s;->k:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iput-object v3, v0, Ljc/s;->l:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v3, v0, Ljc/s;->m:Lkotlinx/coroutines/CoroutineScope;

    const/4 v6, 0x3

    iput v6, v0, Ljc/s;->p:I

    invoke-interface {v4, v5, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v2, :cond_e

    return-object v2

    :cond_e
    :goto_6
    move-object v7, v1

    iget-object v1, v0, Ljc/s;->s:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->C()Lcom/honeyspace/sdk/source/entity/PendingItem;

    move-result-object v2

    if-nez v2, :cond_11

    iget-object v4, v0, Ljc/s;->s:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v8, 0x0

    iget-object v9, v0, Ljc/s;->u:Lum/a;

    const/4 v10, 0x0

    const/16 v11, 0x28

    invoke-static/range {v4 .. v11}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    iget-object v0, v0, Ljc/s;->r:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/honeyspace/sdk/source/entity/BaseItem;

    instance-of v4, v4, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v4, :cond_f

    move-object v3, v2

    :cond_10
    check-cast v3, Lcom/honeyspace/sdk/source/entity/BaseItem;

    if-eqz v3, :cond_11

    invoke-static {v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->n(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)V

    :cond_11
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
