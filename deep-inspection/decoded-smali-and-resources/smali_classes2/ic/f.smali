.class public final Lic/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lic/o;

.field public final synthetic i:Landroid/view/DragEvent;

.field public final synthetic j:Z

.field public final synthetic k:Ljava/util/ArrayList;

.field public final synthetic l:I

.field public final synthetic m:Lkotlin/jvm/internal/v;


# direct methods
.method public constructor <init>(Lic/o;Landroid/view/DragEvent;ZLjava/util/ArrayList;ILkotlin/jvm/internal/v;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lic/f;->h:Lic/o;

    iput-object p2, p0, Lic/f;->i:Landroid/view/DragEvent;

    iput-boolean p3, p0, Lic/f;->j:Z

    iput-object p4, p0, Lic/f;->k:Ljava/util/ArrayList;

    iput p5, p0, Lic/f;->l:I

    iput-object p6, p0, Lic/f;->m:Lkotlin/jvm/internal/v;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    new-instance p1, Lic/f;

    iget-object v1, p0, Lic/f;->h:Lic/o;

    iget-object v2, p0, Lic/f;->i:Landroid/view/DragEvent;

    iget-boolean v3, p0, Lic/f;->j:Z

    iget-object v4, p0, Lic/f;->k:Ljava/util/ArrayList;

    iget v5, p0, Lic/f;->l:I

    iget-object v6, p0, Lic/f;->m:Lkotlin/jvm/internal/v;

    move-object v0, p1

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lic/f;-><init>(Lic/o;Landroid/view/DragEvent;ZLjava/util/ArrayList;ILkotlin/jvm/internal/v;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lic/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lic/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lic/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lic/f;->e:I

    const/4 v3, 0x0

    iget-object v4, v0, Lic/f;->h:Lic/o;

    const/4 v5, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v5, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v4, Lic/o;->i:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    iget-object v6, v0, Lic/f;->i:Landroid/view/DragEvent;

    invoke-virtual {v2, v6}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object v2

    iget-boolean v6, v0, Lic/f;->j:Z

    if-eqz v6, :cond_3

    if-eqz v2, :cond_2

    sget-object v6, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v6}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v6

    if-ne v6, v5, :cond_2

    move v6, v5

    goto :goto_0

    :cond_2
    move v6, v3

    :goto_0
    if-eqz v6, :cond_3

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-le v6, v5, :cond_3

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-object v6, v4, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    add-int/2addr v6, v2

    invoke-virtual {v4}, Lic/o;->o()I

    move-result v2

    if-le v6, v2, :cond_3

    iput v5, v0, Lic/f;->e:I

    const-wide/16 v6, 0x32

    invoke-static {v6, v7, v0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    iget-object v1, v4, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    iget-object v7, v0, Lic/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v1, v7, v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->t(Ljava/util/ArrayList;Z)V

    iget v11, v0, Lic/f;->l:I

    iget-object v0, v0, Lic/f;->m:Lkotlin/jvm/internal/v;

    iget-boolean v9, v0, Lkotlin/jvm/internal/v;->e:Z

    iget-object v0, v4, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "dropItems"

    invoke-static {v7, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v8, :cond_4

    new-instance v10, Lhc/c;

    invoke-direct {v10, v5, v0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {v8}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v13, 0x0

    const/4 v14, 0x0

    new-instance v15, Ljc/s;

    const/4 v12, 0x0

    move-object v6, v15

    invoke-direct/range {v6 .. v12}, Ljc/s;-><init>(Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZLum/a;ILkotlin/coroutines/Continuation;)V

    const/16 v16, 0x3

    const/16 v17, 0x0

    move-object v12, v0

    invoke-static/range {v12 .. v17}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v4}, Lic/o;->f()V

    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0

    :cond_4
    const-string v0, "viewModel"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method
