.class public final Lof/u1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/common/CellLayout;

.field public final synthetic h:Landroid/appwidget/AppWidgetHostView;

.field public final synthetic i:Llf/h0;

.field public final synthetic j:Lof/n2;

.field public final synthetic k:Landroid/content/Context;

.field public final synthetic l:I

.field public final synthetic m:Landroid/graphics/Point;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/CellLayout;Landroid/appwidget/AppWidgetHostView;Llf/h0;Lof/n2;Landroid/content/Context;ILandroid/graphics/Point;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lof/u1;->e:Lcom/honeyspace/ui/common/CellLayout;

    iput-object p2, p0, Lof/u1;->h:Landroid/appwidget/AppWidgetHostView;

    iput-object p3, p0, Lof/u1;->i:Llf/h0;

    iput-object p4, p0, Lof/u1;->j:Lof/n2;

    iput-object p5, p0, Lof/u1;->k:Landroid/content/Context;

    iput p6, p0, Lof/u1;->l:I

    iput-object p7, p0, Lof/u1;->m:Landroid/graphics/Point;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9

    new-instance p1, Lof/u1;

    iget-object v1, p0, Lof/u1;->e:Lcom/honeyspace/ui/common/CellLayout;

    iget-object v2, p0, Lof/u1;->h:Landroid/appwidget/AppWidgetHostView;

    iget-object v3, p0, Lof/u1;->i:Llf/h0;

    iget-object v4, p0, Lof/u1;->j:Lof/n2;

    iget-object v5, p0, Lof/u1;->k:Landroid/content/Context;

    iget v6, p0, Lof/u1;->l:I

    iget-object v7, p0, Lof/u1;->m:Landroid/graphics/Point;

    move-object v0, p1

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lof/u1;-><init>(Lcom/honeyspace/ui/common/CellLayout;Landroid/appwidget/AppWidgetHostView;Llf/h0;Lof/n2;Landroid/content/Context;ILandroid/graphics/Point;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lof/u1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/u1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/u1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v0, p0, Lof/u1;->e:Lcom/honeyspace/ui/common/CellLayout;

    iget-object v1, p0, Lof/u1;->h:Landroid/appwidget/AppWidgetHostView;

    iget-object p1, p0, Lof/u1;->i:Llf/h0;

    iget v2, p1, Llf/h0;->s:I

    iget v3, p1, Llf/h0;->t:I

    iget v4, p1, Llf/h0;->p:I

    iget v5, p1, Llf/h0;->q:I

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;IIII)V

    iget-object v7, p0, Lof/u1;->j:Lof/n2;

    iget-object v8, p0, Lof/u1;->k:Landroid/content/Context;

    iget v9, p0, Lof/u1;->l:I

    iget-object v10, p0, Lof/u1;->m:Landroid/graphics/Point;

    iget-object v11, p0, Lof/u1;->i:Llf/h0;

    new-instance v0, Lfd/e;

    move-object v6, v0

    invoke-direct/range {v6 .. v11}, Lfd/e;-><init>(Lof/n2;Landroid/content/Context;ILandroid/graphics/Point;Llf/h0;)V

    iget-object v1, p0, Lof/u1;->h:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object v3, p0, Lof/u1;->j:Lof/n2;

    iget-object v4, p0, Lof/u1;->k:Landroid/content/Context;

    iget v5, p0, Lof/u1;->l:I

    iget-object v6, p0, Lof/u1;->m:Landroid/graphics/Point;

    iget-object v7, p0, Lof/u1;->i:Llf/h0;

    new-instance v0, Lof/t1;

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lof/t1;-><init>(Lof/n2;Landroid/content/Context;ILandroid/graphics/Point;Llf/h0;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v0, Laf/d;

    const/4 v2, 0x1

    iget-object p0, p0, Lof/u1;->j:Lof/n2;

    invoke-direct {v0, p0, p1, v2}, Laf/d;-><init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;I)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
