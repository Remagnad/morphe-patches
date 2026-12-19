.class public final Lof/q0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

.field public final synthetic h:I

.field public final synthetic i:Landroid/content/Context;

.field public final synthetic j:I

.field public final synthetic k:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;ILandroid/content/Context;IILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lof/q0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iput p2, p0, Lof/q0;->h:I

    iput-object p3, p0, Lof/q0;->i:Landroid/content/Context;

    iput p4, p0, Lof/q0;->j:I

    iput p5, p0, Lof/q0;->k:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Lof/q0;

    iget-object v1, p0, Lof/q0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iget v2, p0, Lof/q0;->h:I

    iget-object v3, p0, Lof/q0;->i:Landroid/content/Context;

    iget v4, p0, Lof/q0;->j:I

    iget v5, p0, Lof/q0;->k:I

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lof/q0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;ILandroid/content/Context;IILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lof/q0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/q0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/q0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lof/q0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getWidgetSizeUtil()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    move-result-object v0

    iget v1, p0, Lof/q0;->h:I

    iget-object v2, p0, Lof/q0;->i:Landroid/content/Context;

    iget v3, p0, Lof/q0;->j:I

    iget v4, p0, Lof/q0;->k:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x1f0

    const/4 v11, 0x0

    invoke-static/range {v0 .. v11}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->updateWidgetSizeRanges$default(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;ILandroid/content/Context;IILandroid/graphics/Point;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;Landroid/graphics/Point;ILjava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
