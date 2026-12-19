.class public final Lic/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lic/a;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

.field public final h:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

.field public final i:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

.field public final j:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

.field public final k:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lcom/honeyspace/ui/common/drag/ClipDataHelper;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;)V
    .locals 1

    const-string v0, "runningTaskViewModel"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commonSettingsDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpacePackageSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lic/x;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iput-object p2, p0, Lic/x;->h:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    iput-object p3, p0, Lic/x;->i:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object p4, p0, Lic/x;->j:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    const-string p1, "RunningDragOperator"

    iput-object p1, p0, Lic/x;->k:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/DragEvent;)Z
    .locals 0

    const-string p0, "event"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final b(Landroid/view/View;ILandroid/graphics/PointF;)Z
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object/from16 v1, p3

    const-string v2, "view"

    invoke-static {v9, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lic/x;->i:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const/4 v10, 0x0

    if-eqz v2, :cond_0

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f130110

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "view.context.resources.g\u2026_screen_layout_is_locked)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return v10

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lyc/g;

    iget-object v2, v2, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v2, :cond_1

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/IconItem;->copyDeep()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    move-object v4, v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lyc/g;

    if-eqz v4, :cond_7

    new-instance v3, Landroid/content/ClipDescription;

    const-string v5, "text/vnd.android.intent"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    const-string v6, "add_icon_from_task_bar"

    invoke-direct {v3, v6, v5}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    new-instance v5, Landroid/os/PersistableBundle;

    invoke-direct {v5}, Landroid/os/PersistableBundle;-><init>()V

    const/4 v11, 0x1

    iget-object v2, v2, Lyc/g;->i:Landroid/content/ComponentName;

    if-eqz v2, :cond_5

    new-instance v6, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v7

    const-string v8, "myUserHandle()"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v6, v2, v7}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    iget-object v2, v0, Lic/x;->j:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getActiveItems()Ljava/util/List;

    move-result-object v2

    instance-of v7, v2, Ljava/util/Collection;

    if-eqz v7, :cond_2

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {v7, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_2

    :cond_4
    :goto_1
    move v2, v10

    goto :goto_3

    :cond_5
    :goto_2
    move v2, v11

    :goto_3
    const-string v6, "check_main_activity"

    invoke-virtual {v5, v6, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {v3, v5}, Landroid/content/ClipDescription;->setExtras(Landroid/os/PersistableBundle;)V

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-string v5, "android.intent.extra.USER"

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    new-instance v12, Landroid/content/ClipData;

    new-instance v5, Landroid/content/ClipData$Item;

    invoke-direct {v5, v2}, Landroid/content/ClipData$Item;-><init>(Landroid/content/Intent;)V

    invoke-direct {v12, v3, v5}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    new-instance v13, Lla/k;

    const/4 v2, 0x2

    invoke-direct {v13, v9, v0, v2}, Lla/k;-><init>(Landroid/view/View;Ljava/lang/Object;I)V

    if-eqz v1, :cond_6

    iget v2, v1, Landroid/graphics/PointF;->x:F

    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v13, v2, v1}, Landroid/view/View$DragShadowBuilder;->semSetLastTouchPoint(FF)V

    :cond_6
    new-instance v15, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v14, Lcom/honeyspace/ui/common/drag/DragItem;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x1c

    const/16 v16, 0x0

    move-object v1, v14

    move-object/from16 v2, p1

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move v6, v7

    move v7, v8

    move-object/from16 v8, v16

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-static {v14}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/ui/common/drag/DragType;

    sget-object v17, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    sget-object v18, Lcom/honeyspace/sdk/HoneyType;->RUNNINGTASKS:Lcom/honeyspace/sdk/HoneyType;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x1c

    const/16 v23, 0x0

    move-object/from16 v16, v2

    invoke-direct/range {v16 .. v23}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0xc

    const/16 v20, 0x0

    move-object v14, v15

    move-object v3, v15

    move-object v15, v1

    invoke-direct/range {v14 .. v20}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;ILkotlin/jvm/internal/f;)V

    iget-object v0, v0, Lic/x;->h:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    invoke-virtual {v0, v9}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->setClipDataView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->setDragInfo(Lcom/honeyspace/ui/common/drag/DragInfo;)V

    const/16 v0, 0x300

    invoke-virtual {v9, v12, v13, v3, v0}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_7

    return v11

    :cond_7
    return v10
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lic/x;->k:Ljava/lang/String;

    return-object p0
.end method
