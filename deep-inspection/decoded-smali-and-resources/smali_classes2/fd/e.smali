.class public final synthetic Lfd/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:I

.field public final synthetic i:Lcom/honeyspace/common/log/LogTag;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lfd/h;Landroid/appwidget/AppWidgetHostView;Lcd/e;ILandroid/graphics/PointF;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, Lfd/e;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfd/e;->i:Lcom/honeyspace/common/log/LogTag;

    iput-object p2, p0, Lfd/e;->j:Ljava/lang/Object;

    iput-object p3, p0, Lfd/e;->k:Ljava/lang/Object;

    iput p4, p0, Lfd/e;->h:I

    iput-object p5, p0, Lfd/e;->l:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lof/n2;Landroid/content/Context;ILandroid/graphics/Point;Llf/h0;)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, Lfd/e;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfd/e;->i:Lcom/honeyspace/common/log/LogTag;

    iput-object p2, p0, Lfd/e;->j:Ljava/lang/Object;

    iput p3, p0, Lfd/e;->h:I

    iput-object p4, p0, Lfd/e;->k:Ljava/lang/Object;

    iput-object p5, p0, Lfd/e;->l:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v5, p1

    iget v1, v0, Lfd/e;->e:I

    const-string v2, "it"

    iget-object v3, v0, Lfd/e;->l:Ljava/lang/Object;

    iget-object v4, v0, Lfd/e;->k:Ljava/lang/Object;

    iget-object v6, v0, Lfd/e;->j:Ljava/lang/Object;

    iget-object v7, v0, Lfd/e;->i:Lcom/honeyspace/common/log/LogTag;

    const/4 v8, 0x1

    packed-switch v1, :pswitch_data_0

    move v1, v8

    goto/16 :goto_1

    :pswitch_0
    check-cast v7, Lfd/h;

    check-cast v6, Landroid/appwidget/AppWidgetHostView;

    check-cast v4, Lcd/e;

    check-cast v3, Landroid/graphics/PointF;

    const-string v1, "this$0"

    invoke-static {v7, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$view"

    invoke-static {v6, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$child"

    invoke-static {v4, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$pointF"

    invoke-static {v3, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    iget-object v2, v7, Lfd/h;->l:Lcom/honeyspace/ui/common/util/VibratorUtil;

    const/4 v15, 0x0

    const/4 v9, 0x2

    invoke-static {v2, v5, v15, v9, v1}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback$default(Lcom/honeyspace/ui/common/util/VibratorUtil;Landroid/view/View;IILjava/lang/Object;)V

    iget-object v1, v7, Lfd/h;->q:Lfd/c;

    if-eqz v1, :cond_0

    iget-object v2, v7, Lfd/h;->k:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->q()F

    move-result v2

    check-cast v1, Lfd/y;

    const-string v5, "item"

    iget-object v11, v4, Lcd/e;->a:Lcd/f;

    invoke-static {v11, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Landroid/content/ClipData;

    const-string v5, ""

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v7

    new-instance v10, Landroid/content/ClipData$Item;

    invoke-direct {v10, v5}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;)V

    invoke-direct {v4, v5, v7, v10}, Landroid/content/ClipData;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;Landroid/content/ClipData$Item;)V

    new-array v5, v9, [I

    invoke-virtual {v6, v5}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v12, Landroid/graphics/Point;

    iget v7, v3, Landroid/graphics/PointF;->x:F

    aget v9, v5, v15

    int-to-float v9, v9

    sub-float/2addr v7, v9

    float-to-int v7, v7

    iget v3, v3, Landroid/graphics/PointF;->y:F

    aget v5, v5, v8

    int-to-float v5, v5

    sub-float/2addr v3, v5

    float-to-int v3, v3

    invoke-direct {v12, v7, v3}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lfd/x;

    invoke-direct {v3, v6, v12, v2}, Lfd/x;-><init>(Landroid/appwidget/AppWidgetHostView;Landroid/graphics/Point;F)V

    new-instance v2, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v5, Lcom/honeyspace/ui/common/drag/DragItem;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v7, 0x18

    const/16 v16, 0x0

    move-object v9, v5

    move-object v10, v6

    move v8, v15

    move v15, v7

    invoke-direct/range {v9 .. v16}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-static {v5}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    new-instance v7, Lcom/honeyspace/ui/common/drag/DragType;

    sget-object v10, Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;

    sget-object v11, Lcom/honeyspace/sdk/HoneyType;->STACKEDWIDGET:Lcom/honeyspace/sdk/HoneyType;

    const/4 v12, 0x0

    iget-object v9, v1, Lfd/y;->m:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    iget v13, v9, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    const/4 v14, 0x0

    const/16 v15, 0x14

    move-object v9, v7

    invoke-direct/range {v9 .. v16}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    new-instance v9, Lfd/v;

    invoke-direct {v9, v8, v1}, Lfd/v;-><init>(ILjava/lang/Object;)V

    new-instance v8, Lfd/w;

    invoke-direct {v8, v1}, Lfd/w;-><init>(Lfd/y;)V

    invoke-direct {v2, v5, v7, v9, v8}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)V

    const/16 v5, 0x300

    invoke-virtual {v6, v4, v3, v2, v5}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    const/4 v2, 0x4

    invoke-virtual {v6, v2}, Landroid/view/View;->setVisibility(I)V

    iget v0, v0, Lfd/e;->h:I

    iput v0, v1, Lfd/y;->x:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "startDrag at "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v8

    :goto_0
    return v1

    :goto_1
    check-cast v7, Lof/n2;

    check-cast v6, Landroid/content/Context;

    iget v8, v0, Lfd/e;->h:I

    check-cast v4, Landroid/graphics/Point;

    move-object v9, v3

    check-cast v9, Llf/h0;

    iget-object v0, v7, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v0

    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

    invoke-static {v0, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "skip long click widget in drag state"

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move v8, v1

    goto :goto_2

    :cond_1
    const-string v0, "context"

    invoke-static {v6, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, v7

    move-object v1, v6

    move v2, v8

    move-object v3, v4

    move-object v4, v9

    move-object/from16 v5, p1

    invoke-static/range {v0 .. v5}, Lof/n2;->a(Lof/n2;Landroid/content/Context;ILandroid/graphics/Point;Llf/h0;Landroid/view/View;)Z

    move-result v8

    :goto_2
    return v8

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
