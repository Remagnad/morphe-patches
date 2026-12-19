.class public Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Lqe/l;


# static fields
.field public static final synthetic v:I


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

.field public i:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

.field public j:Ljava/util/List;

.field public k:Lcom/honeyspace/ui/common/util/SplitBounds;

.field public l:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

.field public m:Loe/c;

.field public n:Z

.field public o:F

.field public p:F

.field public q:F

.field public r:F

.field public final s:I

.field public t:F

.field public u:Lmm/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p1, "TaskView"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->e:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    const-string p2, "get(context)"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    mul-int/2addr p1, p2

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->s:I

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->t:F

    new-instance p1, Lmm/f;

    invoke-direct {p1, p2, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->u:Lmm/f;

    new-instance p1, Le2/a;

    const/16 p2, 0x16

    invoke-direct {p1, p2, p0}, Le2/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lie/s1;

    invoke-direct {p1, p0, v0}, Lie/s1;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    new-instance p1, Lie/t1;

    invoke-direct {p1, p0, v0}, Lie/t1;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public static a(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;Landroid/view/MotionEvent;)V
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->o:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->p:F

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->q:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->r:F

    return-void
.end method

.method public static c(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;ZZLjava/lang/Runnable;Landroid/animation/AnimatorSet;I)V
    .locals 18

    move-object/from16 v0, p0

    and-int/lit8 v1, p5, 0x1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move/from16 v1, p1

    :goto_0
    and-int/lit8 v3, p5, 0x2

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    move/from16 v3, p2

    :goto_1
    and-int/lit8 v5, p5, 0x4

    if-eqz v5, :cond_2

    const/4 v5, 0x0

    goto :goto_2

    :cond_2
    move-object/from16 v5, p3

    :goto_2
    and-int/lit8 v7, p5, 0x8

    if-eqz v7, :cond_3

    const/4 v7, 0x0

    goto :goto_3

    :cond_3
    move-object/from16 v7, p4

    :goto_3
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->l:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "launchTask : "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", vm: "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->l:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    if-nez v8, :cond_4

    goto/16 :goto_c

    :cond_4
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getRecentsView()Lie/f;

    move-result-object v8

    if-eqz v8, :cond_5

    invoke-virtual {v8}, Lie/f;->getEnteringAnimatorSet()Landroid/animation/AnimatorSet;

    move-result-object v8

    if-eqz v8, :cond_5

    invoke-virtual {v8}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v8

    if-ne v8, v2, :cond_5

    move v8, v2

    goto :goto_4

    :cond_5
    move v8, v4

    :goto_4
    if-eqz v8, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object v8

    invoke-static {v8}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object v8

    iget-boolean v9, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->n:Z

    invoke-static {v8, v9}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isRunningFreeForm(Ljava/util/List;Z)Z

    move-result v8

    if-eqz v8, :cond_6

    const-string v1, "launchTask freeForm animRunning return"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_c

    :cond_6
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTaskSceneView()Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSceneStateInfo()Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getShrinkCornerRadius()Lum/a;

    move-result-object v9

    invoke-interface {v9}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->floatValue()F

    move-result v9

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getLaunchSrcBounds()Ljava/util/List;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v10

    const-string v11, "<this>"

    invoke-static {v8, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v12, "splitBounds"

    invoke-static {v10, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v12

    const/4 v13, 0x3

    const/4 v14, 0x2

    if-ge v12, v13, :cond_7

    goto/16 :goto_5

    :cond_7
    invoke-virtual {v10}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v12

    const/16 v15, 0x18

    invoke-static {v12, v15}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v10

    if-eqz v10, :cond_8

    new-array v10, v13, [Landroid/graphics/RectF;

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/RectF;

    aput-object v12, v10, v4

    invoke-interface {v8, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/RectF;

    aput-object v12, v10, v2

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/RectF;

    aput-object v8, v10, v14

    invoke-static {v10}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    goto/16 :goto_5

    :cond_8
    new-array v10, v13, [Landroid/graphics/RectF;

    invoke-interface {v8, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/RectF;

    aput-object v12, v10, v4

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/RectF;

    aput-object v12, v10, v2

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/RectF;

    aput-object v8, v10, v14

    invoke-static {v10}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    goto/16 :goto_5

    :cond_9
    invoke-virtual {v10}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v12

    const/16 v15, 0x30

    invoke-static {v12, v15}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result v12

    if-eqz v12, :cond_a

    new-array v10, v13, [Landroid/graphics/RectF;

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/RectF;

    aput-object v12, v10, v4

    invoke-interface {v8, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/RectF;

    aput-object v12, v10, v2

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/RectF;

    aput-object v8, v10, v14

    invoke-static {v10}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    goto/16 :goto_5

    :cond_a
    invoke-virtual {v10}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v12

    const/16 v15, 0x60

    invoke-static {v12, v15}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result v12

    if-eqz v12, :cond_c

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v10

    if-eqz v10, :cond_b

    new-array v10, v13, [Landroid/graphics/RectF;

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/RectF;

    aput-object v12, v10, v4

    invoke-interface {v8, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/RectF;

    aput-object v12, v10, v2

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/RectF;

    aput-object v8, v10, v14

    invoke-static {v10}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    goto :goto_5

    :cond_b
    new-array v10, v13, [Landroid/graphics/RectF;

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/RectF;

    aput-object v12, v10, v4

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/RectF;

    aput-object v12, v10, v2

    invoke-interface {v8, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/RectF;

    aput-object v8, v10, v14

    invoke-static {v10}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    goto :goto_5

    :cond_c
    invoke-virtual {v10}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v10

    const/16 v12, 0x48

    invoke-static {v10, v12}, Lcom/honeyspace/ui/common/util/SplitBoundsKt;->hasPosition(II)Z

    move-result v10

    if-eqz v10, :cond_d

    new-array v10, v13, [Landroid/graphics/RectF;

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/RectF;

    aput-object v12, v10, v4

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/RectF;

    aput-object v12, v10, v2

    invoke-interface {v8, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/RectF;

    aput-object v8, v10, v14

    invoke-static {v10}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    goto :goto_5

    :cond_d
    invoke-static {v8}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v8

    :goto_5
    new-instance v10, Ljava/util/ArrayList;

    const/16 v12, 0xa

    invoke-static {v8, v12}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v10, v12}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_e

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/RectF;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTaskSceneView()Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    move-result-object v15

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v6

    const-string v13, "rootView"

    invoke-static {v6, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v12, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "targetView"

    invoke-static {v15, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v13, Lcom/honeyspace/ui/common/util/CoordinateSystem;->Companion:Lcom/honeyspace/ui/common/util/CoordinateSystem$Companion;

    const/4 v14, 0x4

    new-array v14, v14, [F

    iget v2, v12, Landroid/graphics/RectF;->left:F

    aput v2, v14, v4

    iget v2, v12, Landroid/graphics/RectF;->top:F

    const/16 v16, 0x1

    aput v2, v14, v16

    iget v2, v12, Landroid/graphics/RectF;->right:F

    const/16 v17, 0x2

    aput v2, v14, v17

    iget v2, v12, Landroid/graphics/RectF;->bottom:F

    const/4 v12, 0x3

    aput v2, v14, v12

    invoke-virtual {v13, v15, v14, v6}, Lcom/honeyspace/ui/common/util/CoordinateSystem$Companion;->getDescendantRectRelativeToSelf(Landroid/view/View;[FLandroid/view/View;)Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v13, v12

    move/from16 v14, v17

    const/4 v2, 0x1

    goto :goto_6

    :cond_e
    new-instance v2, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    invoke-direct {v2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;-><init>()V

    invoke-virtual {v2, v0}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setAnimate(Z)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->TASK_LAUNCH:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setTask(Ljava/util/List;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    invoke-virtual {v1, v9}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setCornerRadius(F)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getFullscreenProgressHandler()Lum/c;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setProgressCallback(Lum/c;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    invoke-virtual {v1, v10}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setThumbnailRect(Ljava/util/List;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setFreezeTaskList(Z)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    new-instance v2, Lie/u1;

    invoke-direct {v2, v0}, Lie/u1;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setEndCallBack(Lum/a;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTaskViewDelegate()Loe/c;

    move-result-object v2

    invoke-interface {v2}, Loe/c;->h()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTaskSceneView()Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRealSnapshot()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_10

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTaskSceneView()Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->isRealSnapshot()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_7

    :cond_f
    move v2, v4

    goto :goto_8

    :cond_10
    :goto_7
    const/4 v2, 0x1

    :goto_8
    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setIsRealSnapshot(Z)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    invoke-virtual {v1, v7}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setSideLaunchAnimator(Landroid/animation/Animator;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iget-boolean v3, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->n:Z

    invoke-static {v2, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isRunningFreeForm(Ljava/util/List;Z)Z

    move-result v2

    if-eqz v2, :cond_11

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setNeedContentsAnimation(Z)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    goto :goto_9

    :cond_11
    const/4 v2, 0x1

    :goto_9
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v2, :cond_12

    goto :goto_a

    :cond_12
    invoke-virtual {v1, v4}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setSplitPosition(I)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getSplitRatio()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setSplitRatio(F)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setCellPosition(I)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellRatio()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setCellRatio(F)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setStackedVertically(Z)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object v1

    :goto_a
    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->l:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    if-eqz v2, :cond_14

    if-eqz v5, :cond_13

    invoke-virtual {v2, v1, v5}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->d(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Ljava/lang/Runnable;)V

    sget-object v6, Lmm/n;->a:Lmm/n;

    goto :goto_b

    :cond_13
    const/4 v6, 0x0

    :goto_b
    if-nez v6, :cond_14

    new-instance v3, Landroidx/emoji2/text/l;

    const/4 v4, 0x5

    invoke-direct {v3, v1, v0, v4, v2}, Landroidx/emoji2/text/l;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v1, v3}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->d(Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Ljava/lang/Runnable;)V

    :cond_14
    :goto_c
    return-void
.end method

.method private final getFullscreenProgressHandler()Lum/c;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->l:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->o:Lcom/honeyspace/recents/OverviewEventHandler;

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->n:Lsf/b;

    invoke-virtual {v1, v2}, Lcom/honeyspace/recents/OverviewEventHandler;->updateFullscreenProgress(Lsf/c;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTaskViewDelegate()Loe/c;

    move-result-object v1

    invoke-interface {v1}, Loe/c;->h()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iget-boolean v2, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->n:Z

    invoke-static {v1, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isRunningFreeForm(Ljava/util/List;Z)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getRecentsView()Lie/f;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lie/f;->a(Landroid/view/View;)V

    :cond_0
    new-instance v0, Lie/f0;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Lie/f0;-><init>(ILjava/lang/Object;)V

    return-object v0

    :cond_1
    new-instance p0, Lie/f0;

    const/4 v1, 0x3

    invoke-direct {p0, v1, v0}, Lie/f0;-><init>(ILjava/lang/Object;)V

    return-object p0
.end method


# virtual methods
.method public final b(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;Loe/c;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;ZLjava/util/List;)V
    .locals 7

    const-string v0, "tasks"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "splitBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskViewDelegate"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskViewModel"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "isCoverLauncherTask"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bindTaskView, tasks = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", view: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setTasks(Ljava/util/List;)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setSplitBounds(Lcom/honeyspace/ui/common/util/SplitBounds;)V

    invoke-virtual {p0, p3}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setTaskViewDelegate(Loe/c;)V

    iput-object p4, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->l:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iput-boolean p5, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->n:Z

    new-instance p3, Lie/f0;

    const/4 v0, 0x1

    invoke-direct {p3, v0, p0}, Lie/f0;-><init>(ILjava/lang/Object;)V

    invoke-static {p4}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v2, p4, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->l:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lue/m1;

    const/4 v5, 0x0

    invoke-direct {v4, p1, p4, p3, v5}, Lue/m1;-><init>(Ljava/util/List;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lum/c;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTaskSceneView()Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    move-result-object p3

    invoke-virtual {p3, p1, p2, p5, p6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->bind(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;ZLjava/util/List;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object p0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v0, :cond_0

    const/4 v0, 0x2

    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setImportantForAccessibility(I)V

    return-void
.end method

.method public final d(Landroid/view/View;)Z
    .locals 11

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.ScrollListener"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lie/k0;

    check-cast p1, Lie/f;

    iget-boolean p1, p1, Lie/f;->n:Z

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getRecentsView()Lie/f;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p1, Lie/f;->l:Lqe/p;

    if-eqz p1, :cond_0

    iget p1, p1, Lqe/p;->r:I

    if-ne p1, v0, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    if-nez p1, :cond_1

    move p1, v2

    goto :goto_1

    :cond_1
    move p1, v1

    :goto_1
    if-eqz p1, :cond_2

    iget p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->o:F

    iget v3, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->q:F

    sub-float/2addr p1, v3

    iget v3, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->p:F

    iget v4, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->r:F

    sub-float/2addr v3, v4

    mul-float/2addr p1, p1

    mul-float/2addr v3, v3

    add-float/2addr v3, p1

    iget p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->s:I

    int-to-float p1, p1

    cmpg-float p1, v3, p1

    if-gtz p1, :cond_2

    move p1, v2

    goto :goto_2

    :cond_2
    move p1, v1

    :goto_2
    if-nez p1, :cond_3

    return v1

    :cond_3
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v2, :cond_4

    new-instance p1, Landroid/view/ContextThemeWrapper;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v2, 0x103012b

    invoke-direct {p1, v0, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f130078

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v1

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getRecentsView()Lie/f;

    move-result-object p1

    if-eqz p1, :cond_9

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/shared/recents/model/Task;

    const-string v5, "iconView"

    invoke-static {v3, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "task"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lie/f;->p:Lie/x0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Lie/w0;

    invoke-direct {v5, v1, p1}, Lie/w0;-><init>(ILcom/honeyspace/common/log/LogTag;)V

    iget-object v6, p1, Lie/x0;->e:Landroid/content/Context;

    invoke-static {v4, v6, v5}, Lge/b;->d(Lcom/android/systemui/shared/recents/model/Task;Landroid/content/Context;Lum/a;)Z

    move-result v5

    if-nez v5, :cond_5

    goto/16 :goto_6

    :cond_5
    iget-object v5, p1, Lie/x0;->h:Lie/v0;

    move-object v7, v5

    check-cast v7, Lie/f;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7}, Lie/f;->getRunningTaskId()I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_7

    invoke-virtual {v7}, Lie/f;->getRunningTaskView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object v8

    invoke-static {v8, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    invoke-virtual {v7}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object p0

    const-string v8, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskAdapter"

    invoke-static {p0, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lie/u0;

    iget-object p0, p0, Lie/u0;->o:Ljava/util/ArrayList;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lee/b;

    iget-object p0, p0, Lee/b;->a:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-le p0, v2, :cond_6

    move p0, v2

    goto :goto_3

    :cond_6
    move p0, v1

    :goto_3
    if-nez p0, :cond_7

    move p0, v2

    goto :goto_4

    :cond_7
    move p0, v1

    :goto_4
    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8}, Landroid/content/Intent;-><init>()V

    if-eqz p0, :cond_8

    sget-object v9, Lcom/android/systemui/shared/launcher/ClipDescriptionCompat;->EXTRA_DND_RECENT_TOP_TASK_ID:Ljava/lang/String;

    invoke-virtual {v7}, Lie/f;->getRunningTaskId()I

    move-result v7

    invoke-virtual {v8, v9, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_5

    :cond_8
    invoke-virtual {v4}, Lcom/android/systemui/shared/recents/model/Task;->getTopComponent()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v8, v7}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    :goto_5
    sget-object v7, Lcom/android/systemui/shared/launcher/ClipDescriptionCompat;->EXTRA_TASK_ID:Ljava/lang/String;

    iget-object v9, v4, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v9, v9, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual {v8, v7, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    sget-object v7, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    iget-object v9, v4, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v9, v9, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-virtual {v7, v9}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v7

    const-string v9, "android.intent.extra.USER"

    invoke-virtual {v8, v9, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    new-instance v7, Landroid/content/ClipDescription;

    iget-object v9, v4, Lcom/android/systemui/shared/recents/model/Task;->titleDescription:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/String;

    sget-object v10, Lcom/android/systemui/shared/launcher/ClipDescriptionCompat;->MIMETYPE_APPLICATION_TASK:Ljava/lang/String;

    aput-object v10, v2, v1

    invoke-direct {v7, v9, v2}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    new-instance v2, Landroid/content/ClipData;

    new-instance v9, Landroid/content/ClipData$Item;

    invoke-direct {v9, v8}, Landroid/content/ClipData$Item;-><init>(Landroid/content/Intent;)V

    invoke-direct {v2, v7, v9}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    new-instance v7, Lob/a;

    invoke-direct {v7, v3, v0}, Lob/a;-><init>(Landroid/view/View;I)V

    const/4 v0, 0x0

    const v8, 0x300300

    invoke-virtual {v3, v2, v7, v0, v8}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v5, p0}, Lie/v0;->c(Z)V

    iget-object v0, v4, Lcom/android/systemui/shared/recents/model/Task;->topActivity:Landroid/content/ComponentName;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "TaskView drag started : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", canLaunchRunningTask: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Ltf/d;

    invoke-direct {p0, v6}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p1, Ltf/a;

    invoke-direct {p1}, Ltf/a;-><init>()V

    const-string v0, "Long press and Make MW"

    iput-object v0, p1, Ltf/a;->a:Ljava/lang/String;

    invoke-static {p0, p1}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    :cond_9
    :goto_6
    return v1
.end method

.method public final getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->i:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "iconView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getLaunchScale()Lmm/f;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lmm/f;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->u:Lmm/f;

    return-object p0
.end method

.method public final getRecentsView()Lie/f;
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v0, p0, Lie/f;

    if-eqz v0, :cond_0

    check-cast p0, Lie/f;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getScrollScale()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->t:F

    return p0
.end method

.method public final getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->k:Lcom/honeyspace/ui/common/util/SplitBounds;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "splitBounds"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->e:Ljava/lang/String;

    return-object p0
.end method

.method public bridge synthetic getTaskSceneView()Landroid/view/View;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTaskSceneView()Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    move-result-object p0

    return-object p0
.end method

.method public getTaskSceneView()Lcom/honeyspace/ui/common/taskScene/TaskSceneView;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->h:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "taskSceneView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTaskViewDelegate()Loe/c;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->m:Loe/c;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "taskViewDelegate"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTasks()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/systemui/shared/recents/model/Task;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->j:Ljava/util/List;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "tasks"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->l:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    return-object p0
.end method

.method public final hasOverlappingRendering()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final onFinishInflate()V
    .locals 3

    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    const v0, 0x7f0a05da

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.task_scene)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setTaskSceneView(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V

    const v0, 0x7f0a028e

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(R.id.icon)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setIconView(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object v0

    new-instance v1, Lie/s1;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lie/s1;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object v0

    new-instance v1, Lie/t1;

    invoke-direct {v1, p0, v2}, Lie/t1;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v0, 0x7f0a01a6

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    return-void
.end method

.method public final onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    if-eqz p1, :cond_0

    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const v1, 0x7f130026

    invoke-virtual {p0, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_0
    return-void
.end method

.method public final performAccessibilityAction(ILandroid/os/Bundle;)Z
    .locals 2

    const v0, 0x7f130026

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getRecentsView()Lie/f;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object p2

    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/systemui/shared/recents/model/Task;

    iget-object p2, p2, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget p2, p2, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual {p1, p0, p2, v1}, Lie/f;->i(Landroid/view/View;IZ)V

    :cond_0
    return v1

    :cond_1
    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method public final setIconData(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    const-string v0, "icon"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getIconView()Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;->setIconData(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final setIconView(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->i:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    return-void
.end method

.method public final setLaunchScale(Lmm/f;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmm/f;",
            ")V"
        }
    .end annotation

    const-string v0, "value"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->u:Lmm/f;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getScrollScale()F

    move-result v0

    iget-object v1, p1, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    mul-float/2addr v1, v0

    invoke-virtual {p0, v1}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getScrollScale()F

    move-result v0

    iget-object p1, p1, Lmm/f;->h:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    mul-float/2addr p1, v0

    invoke-virtual {p0, p1}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTaskSceneView()Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setScrollScale(F)V
    .locals 1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->t:F

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->u:Lmm/f;

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    mul-float/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->u:Lmm/f;

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    mul-float/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method

.method public final setSizeLayoutParams(Landroid/graphics/RectF;)V
    .locals 2

    const-string v0, "taskViewSize"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    float-to-int p1, p1

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public final setSplitBounds(Lcom/honeyspace/ui/common/util/SplitBounds;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->k:Lcom/honeyspace/ui/common/util/SplitBounds;

    return-void
.end method

.method public setTaskSceneView(Lcom/honeyspace/ui/common/taskScene/TaskSceneView;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->h:Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    return-void
.end method

.method public final setTaskViewDelegate(Loe/c;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->m:Loe/c;

    return-void
.end method

.method public final setTasks(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/android/systemui/shared/recents/model/Task;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->j:Ljava/util/List;

    return-void
.end method

.method public final setViewModel(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->l:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "toHexString(System.identityHashCode(this))"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
