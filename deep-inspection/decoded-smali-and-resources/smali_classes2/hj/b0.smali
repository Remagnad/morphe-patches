.class public final Lhj/b0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lhj/c0;

.field public final synthetic i:I

.field public final synthetic j:I


# direct methods
.method public constructor <init>(Lhj/c0;IILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhj/b0;->h:Lhj/c0;

    iput p2, p0, Lhj/b0;->i:I

    iput p3, p0, Lhj/b0;->j:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lhj/b0;

    iget v0, p0, Lhj/b0;->i:I

    iget v1, p0, Lhj/b0;->j:I

    iget-object p0, p0, Lhj/b0;->h:Lhj/c0;

    invoke-direct {p1, p0, v0, v1, p2}, Lhj/b0;-><init>(Lhj/c0;IILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhj/b0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhj/b0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhj/b0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lhj/b0;->e:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iput v3, v0, Lhj/b0;->e:I

    const-wide/16 v4, 0x190

    invoke-static {v4, v5, v0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    iget-object v1, v0, Lhj/b0;->h:Lhj/c0;

    iget-boolean v2, v1, Lhj/c0;->r:Z

    sget-object v4, Lmm/n;->a:Lmm/n;

    const/4 v5, 0x0

    iget-object v6, v1, Lhj/c0;->i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    iget v7, v0, Lhj/b0;->i:I

    if-nez v2, :cond_9

    iget v2, v1, Lhj/c0;->m:I

    const/4 v8, -0x1

    if-ne v2, v8, :cond_9

    invoke-virtual {v6}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->e()I

    move-result v0

    const/4 v2, 0x0

    const/16 v8, 0x16

    if-gt v8, v0, :cond_3

    move v0, v3

    goto :goto_1

    :cond_3
    move v0, v2

    :goto_1
    if-eqz v0, :cond_4

    const-string v0, "context"

    iget-object v1, v1, Lhj/c0;->e:Landroid/content/Context;

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/view/ContextThemeWrapper;

    const v5, 0x103012b

    invoke-direct {v0, v1, v5}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v2

    const v5, 0x7f13015a

    invoke-virtual {v1, v5, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-object v4

    :cond_4
    iget-object v0, v1, Lhj/c0;->x:Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v0, :cond_8

    iget-object v8, v1, Lhj/c0;->n:Lhj/t;

    if-eqz v8, :cond_8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "onAddItem : pos="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " item="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v8, v8, Lhj/t;->a:Lhj/z;

    invoke-static {v8, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v9, v8, Lhj/z;->t:Lhj/n0;

    iput-boolean v3, v9, Lhj/n0;->A:Z

    iget-object v3, v8, Lhj/z;->u:Lhj/m0;

    if-eqz v3, :cond_7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "addItem : pos="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v8, v3, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object v8, v8, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    const-string v9, "currentList"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v8

    invoke-virtual {v8, v7, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v10, v2, 0x1

    if-ltz v2, :cond_5

    check-cast v9, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v9, v2}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setPosition(I)V

    move v2, v10

    goto :goto_2

    :cond_5
    invoke-static {}, Luh/a;->k0()V

    throw v5

    :cond_6
    invoke-virtual {v3, v8}, Landroidx/recyclerview/widget/w0;->b(Ljava/util/List;)V

    goto :goto_3

    :cond_7
    const-string v0, "favoriteAdapter"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_8
    :goto_3
    iput v7, v1, Lhj/c0;->m:I

    iput v7, v1, Lhj/c0;->k:I

    goto :goto_4

    :cond_9
    iget-object v2, v1, Lhj/c0;->n:Lhj/t;

    if-eqz v2, :cond_a

    iget v0, v0, Lhj/b0;->j:I

    invoke-virtual {v2, v0, v7}, Lhj/t;->b(II)V

    :cond_a
    iput v7, v1, Lhj/c0;->k:I

    :goto_4
    iput-object v5, v1, Lhj/c0;->o:Lkotlinx/coroutines/Job;

    sget-object v8, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    iget-object v0, v6, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_c

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_b

    sget-boolean v0, Lki/c;->a:Z

    invoke-static {}, Lki/b;->a()Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "EG_201_S1"

    goto :goto_5

    :cond_b
    const-string v0, "EG_201"

    goto :goto_5

    :cond_c
    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_d

    sget-boolean v0, Lki/c;->a:Z

    invoke-static {}, Lki/b;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "EG_202_S1"

    goto :goto_5

    :cond_d
    const-string v0, "EG_202"

    :goto_5
    move-object v9, v0

    iget-object v0, v6, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_e

    const-string v0, "EG_2005"

    goto :goto_6

    :cond_e
    const-string v0, "EG_2073"

    :goto_6
    move-object v10, v0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x1c

    const/16 v16, 0x0

    invoke-static/range {v8 .. v16}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V

    return-object v4
.end method
