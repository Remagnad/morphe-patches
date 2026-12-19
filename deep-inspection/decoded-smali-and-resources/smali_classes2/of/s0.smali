.class public final Lof/s0;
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

    iput-object p1, p0, Lof/s0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iput-object p2, p0, Lof/s0;->h:Lcom/honeyspace/ui/common/widget/SpannableView;

    iput-object p3, p0, Lof/s0;->i:Lof/g0;

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    move-object v0, p0

    move-object v1, p1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v3

    move-object/from16 v4, p2

    check-cast v4, Landroid/content/Context;

    move-object/from16 v1, p3

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    move-object/from16 v2, p4

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v11

    const-string v2, "context"

    invoke-static {v4, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, v0, Lof/s0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iget-object v2, v0, Lof/s0;->h:Lcom/honeyspace/ui/common/widget/SpannableView;

    const-string v6, "null cannot be cast to non-null type android.view.View"

    invoke-static {v2, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v12, v2

    check-cast v12, Landroid/view/View;

    iget-object v6, v0, Lof/s0;->i:Lof/g0;

    iget v7, v6, Lof/g0;->a:I

    iget v8, v6, Lof/g0;->b:I

    move-object v6, v12

    move v9, v1

    move v10, v11

    invoke-virtual/range {v5 .. v10}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->createLayoutParams(Landroid/view/View;IIII)Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    move-result-object v5

    invoke-interface {v2}, Lcom/honeyspace/ui/common/widget/SpannableView;->getView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    iget v6, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v7, v5, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    if-ne v6, v7, :cond_0

    invoke-interface {v2}, Lcom/honeyspace/ui/common/widget/SpannableView;->getView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    if-eq v2, v6, :cond_1

    :cond_0
    iget-object v0, v0, Lof/s0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {v0, v12, v5}, Landroid/view/ViewGroup;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->getWidgetSizeUtil()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    move-result-object v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v0, 0x0

    const/16 v12, 0x1f0

    const/4 v13, 0x0

    move v5, v1

    move v6, v11

    move-object v11, v0

    invoke-static/range {v2 .. v13}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->updateWidgetSizeRanges$default(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;ILandroid/content/Context;IILandroid/graphics/Point;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;Landroid/graphics/Point;ILjava/lang/Object;)V

    :cond_1
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
