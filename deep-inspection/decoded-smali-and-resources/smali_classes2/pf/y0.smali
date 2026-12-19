.class public final Lpf/y0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/common/drag/DragInfo;

.field public final synthetic h:Lcom/honeyspace/ui/common/drag/DragItem;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public final synthetic j:I

.field public final synthetic k:Landroid/graphics/Point;

.field public final synthetic l:Landroid/graphics/Point;

.field public final synthetic m:Landroid/graphics/Point;

.field public final synthetic n:Lkotlin/jvm/internal/v;

.field public final synthetic o:I

.field public final synthetic p:Lkotlin/jvm/internal/v;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/drag/DragInfo;Lcom/honeyspace/ui/common/drag/DragItem;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;ILandroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;Lkotlin/jvm/internal/v;ILkotlin/jvm/internal/v;)V
    .locals 0

    iput-object p1, p0, Lpf/y0;->e:Lcom/honeyspace/ui/common/drag/DragInfo;

    iput-object p2, p0, Lpf/y0;->h:Lcom/honeyspace/ui/common/drag/DragItem;

    iput-object p3, p0, Lpf/y0;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput p4, p0, Lpf/y0;->j:I

    iput-object p5, p0, Lpf/y0;->k:Landroid/graphics/Point;

    iput-object p6, p0, Lpf/y0;->l:Landroid/graphics/Point;

    iput-object p7, p0, Lpf/y0;->m:Landroid/graphics/Point;

    iput-object p8, p0, Lpf/y0;->n:Lkotlin/jvm/internal/v;

    iput p9, p0, Lpf/y0;->o:I

    iput-object p10, p0, Lpf/y0;->p:Lkotlin/jvm/internal/v;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$OpenFolder;

    iget-object v2, v0, Lpf/y0;->e:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_1

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move v3, v4

    goto :goto_1

    :cond_1
    :goto_0
    move v3, v5

    :goto_1
    sget-object v6, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    iget-object v7, v0, Lpf/y0;->h:Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v7, v6}, Lcom/honeyspace/ui/common/drag/DragItem;->from(Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object v8

    if-eqz v8, :cond_2

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_2

    move v3, v5

    :cond_2
    const/4 v8, 0x2

    new-array v8, v8, [I

    iget-object v9, v0, Lpf/y0;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget v11, v0, Lpf/y0;->j:I

    iget-object v10, v0, Lpf/y0;->k:Landroid/graphics/Point;

    iget v12, v10, Landroid/graphics/Point;->x:I

    iget v13, v10, Landroid/graphics/Point;->y:I

    iget-object v10, v0, Lpf/y0;->l:Landroid/graphics/Point;

    iget v14, v10, Landroid/graphics/Point;->x:I

    iget v15, v10, Landroid/graphics/Point;->y:I

    iget-object v10, v0, Lpf/y0;->m:Landroid/graphics/Point;

    const/16 v17, 0x1

    move-object/from16 v16, v10

    move-object v10, v8

    invoke-virtual/range {v9 .. v17}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Q([IIIIIILandroid/graphics/Point;Z)Z

    move-result v9

    iget-object v10, v0, Lpf/y0;->n:Lkotlin/jvm/internal/v;

    iget-object v11, v0, Lpf/y0;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-eqz v9, :cond_7

    iput-boolean v5, v10, Lkotlin/jvm/internal/v;->e:Z

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    instance-of v1, v1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v1, :cond_6

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v12, v1

    check-cast v12, Lcom/honeyspace/sdk/source/entity/PendingItem;

    iget v13, v0, Lpf/y0;->j:I

    aget v14, v8, v4

    aget v15, v8, v5

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v11, v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->y(Landroid/content/ComponentName;Landroid/os/UserHandle;)I

    move-result v0

    invoke-virtual {v12, v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setWidgetId(I)V

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getWidgetFromAddItemActivity()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, v11, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->r1:Lum/e;

    if-eqz v1, :cond_3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v1, v0, v2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v12, v14}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setCellX(I)V

    invoke-virtual {v12, v15}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setCellY(I)V

    invoke-virtual {v12, v13}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setPageId(I)V

    iput-object v12, v11, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o1:Lcom/honeyspace/sdk/source/entity/PendingItem;

    goto/16 :goto_2

    :cond_3
    const-string v0, "widgetConfigurationRunnable"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_4
    const/16 v16, 0x0

    const/16 v17, 0x30

    invoke-static/range {v11 .. v17}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/source/entity/BaseItem;IIIZI)Llf/i0;

    goto/16 :goto_2

    :cond_5
    invoke-virtual {v12, v14}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setCellX(I)V

    invoke-virtual {v12, v15}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setCellY(I)V

    invoke-virtual {v12, v13}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setPageId(I)V

    invoke-virtual {v11, v12}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P0(Lcom/honeyspace/sdk/source/entity/PendingItem;)V

    goto/16 :goto_2

    :cond_6
    iget-object v9, v0, Lpf/y0;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v10

    iget v11, v0, Lpf/y0;->j:I

    aget v12, v8, v4

    aget v13, v8, v5

    const/16 v15, 0x20

    move v14, v3

    invoke-static/range {v9 .. v15}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/sdk/source/entity/BaseItem;IIIZI)Llf/i0;

    goto :goto_2

    :cond_7
    invoke-virtual {v7}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v8

    iget-boolean v9, v10, Lkotlin/jvm/internal/v;->e:Z

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v8, v8, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-nez v8, :cond_8

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {v2, v6}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    sget-object v1, Lcom/honeyspace/ui/common/drag/OtherType;->QUICK_OPTION:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    :cond_8
    if-nez v9, :cond_9

    move v4, v5

    :cond_9
    if-eqz v4, :cond_a

    invoke-static {v11}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    goto :goto_2

    :cond_a
    iget-boolean v1, v10, Lkotlin/jvm/internal/v;->e:Z

    if-eqz v1, :cond_b

    iget-object v9, v0, Lpf/y0;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    invoke-static {v1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    iget v11, v0, Lpf/y0;->o:I

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x78

    move v12, v3

    invoke-static/range {v9 .. v16}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->w(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Ljava/util/List;IZZLum/f;Ljava/lang/String;I)Llf/i0;

    iget-object v0, v0, Lpf/y0;->p:Lkotlin/jvm/internal/v;

    iput-boolean v5, v0, Lkotlin/jvm/internal/v;->e:Z

    goto :goto_2

    :cond_b
    invoke-static {v11}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->l(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    :goto_2
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
