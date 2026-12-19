.class public final Lof/r0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/g;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

.field public final synthetic h:Lcom/honeyspace/ui/common/widget/SpannableView;

.field public final synthetic i:Lof/g0;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/common/widget/SpannableView;Lof/g0;)V
    .locals 0

    iput-object p1, p0, Lof/r0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iput-object p2, p0, Lof/r0;->h:Lcom/honeyspace/ui/common/widget/SpannableView;

    iput-object p3, p0, Lof/r0;->i:Lof/g0;

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v2

    move-object v3, p2

    check-cast v3, Landroid/content/Context;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p2

    const-string p3, "context"

    invoke-static {v3, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "null cannot be cast to non-null type android.view.View"

    iget-object p4, p0, Lof/r0;->h:Lcom/honeyspace/ui/common/widget/SpannableView;

    invoke-static {p4, p3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p4, Landroid/view/View;

    iget-object v4, p0, Lof/r0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iget-object p3, p0, Lof/r0;->i:Lof/g0;

    iget v6, p3, Lof/g0;->a:I

    iget v7, p3, Lof/g0;->b:I

    move-object v5, p4

    move v8, p1

    move v9, p2

    invoke-virtual/range {v4 .. v9}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->createLayoutParams(Landroid/view/View;IIII)Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    move-result-object p3

    iget-object v0, p0, Lof/r0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {v0, p4, p3}, Landroid/view/ViewGroup;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p3

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p4

    const/4 v7, 0x0

    new-instance v8, Lof/q0;

    iget-object v1, p0, Lof/r0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    const/4 v6, 0x0

    move-object v0, v8

    move v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v6}, Lof/q0;-><init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;ILandroid/content/Context;IILkotlin/coroutines/Continuation;)V

    const/4 p0, 0x2

    const/4 v9, 0x0

    move-object v4, p3

    move-object v5, p4

    move-object v6, v7

    move-object v7, v8

    move v8, p0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
