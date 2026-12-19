.class public final Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Lef/i;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "ListExpandContainer"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->e:Ljava/lang/String;

    return-void
.end method

.method public static final a(Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;I)Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;
    .locals 4

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->h:Lef/i;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    iget-object p0, p0, Lef/i;->e:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCellContainer"

    if-eqz v1, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v1, 0x7f0d009b

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v0, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object p0, p1

    :goto_0
    return-object p0

    :cond_1
    const-string p0, "listExpandBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public static final synthetic b(Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;)I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->getRow()I

    move-result p0

    return p0
.end method

.method private final getRow()I
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->h:Lef/i;

    const/4 v1, 0x0

    const-string v2, "listExpandBinding"

    if-eqz v0, :cond_7

    iget-object v0, v0, Lef/i;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    const/4 v5, 0x0

    if-lez v3, :cond_0

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    check-cast v0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellContainer;->getRowCount()I

    move-result v0

    const/4 v6, 0x3

    if-ge v0, v6, :cond_5

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->h:Lef/i;

    if-eqz v0, :cond_4

    iget-object v0, v0, Lef/i;->i:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    if-eqz v0, :cond_3

    iget-boolean v6, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->p:Z

    if-eqz v6, :cond_2

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->F:Lff/d;

    if-eqz v6, :cond_1

    iget-boolean v6, v6, Lff/d;->h:Z

    if-nez v6, :cond_1

    move v6, v4

    goto :goto_1

    :cond_1
    move v6, v5

    :goto_1
    if-eqz v6, :cond_2

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->n:Lcom/honeyspace/sdk/HoneyState;

    instance-of v0, v0, Lcom/honeyspace/sdk/AddWidgetMode;

    if-nez v0, :cond_2

    move v0, v4

    goto :goto_2

    :cond_2
    move v0, v5

    :goto_2
    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    move v4, v5

    :goto_3
    if-eqz v4, :cond_5

    return v3

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->h:Lef/i;

    if-eqz p0, :cond_6

    iget-object p0, p0, Lef/i;->e:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    return p0

    :cond_6
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public final c(Ljava/util/ArrayList;Lef/i;Lgf/f;ILum/a;)V
    .locals 19

    move-object/from16 v0, p1

    move-object/from16 v8, p2

    move/from16 v9, p4

    const-string v1, "widgetListData"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "bindingPool"

    move-object/from16 v10, p3

    invoke-static {v10, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "addButtonSupplier"

    move-object/from16 v11, p5

    invoke-static {v11, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v8, Lef/i;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    move-object/from16 v12, p0

    iput-object v8, v12, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->h:Lef/i;

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getShortcutData()Ljava/util/ArrayList;

    move-result-object v3

    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v13

    const/4 v14, 0x0

    const/4 v15, 0x0

    new-instance v16, Lgf/m;

    const/4 v7, 0x0

    move-object/from16 v1, v16

    move-object/from16 v2, p2

    move-object/from16 v4, p0

    move-object/from16 v5, p3

    move-object/from16 v6, p5

    invoke-direct/range {v1 .. v7}, Lgf/m;-><init>(Lef/i;Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;Lgf/f;Lum/a;Lkotlin/coroutines/Continuation;)V

    const/16 v17, 0x3

    const/16 v18, 0x0

    invoke-static/range {v13 .. v18}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getWidgetData()Ljava/util/ArrayList;

    move-result-object v2

    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v9, 0x0

    const/4 v13, 0x0

    new-instance v14, Lgf/n;

    const/4 v6, 0x0

    move-object v0, v14

    move-object/from16 v1, p2

    move-object/from16 v3, p0

    move-object/from16 v4, p3

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v6}, Lgf/n;-><init>(Lef/i;Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;Lgf/f;Lum/a;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    const/4 v1, 0x0

    move-object/from16 p0, v7

    move-object/from16 p1, v9

    move-object/from16 p2, v13

    move-object/from16 p3, v14

    move/from16 p4, v0

    move-object/from16 p5, v1

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;->e:Ljava/lang/String;

    return-object p0
.end method
