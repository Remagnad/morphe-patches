.class public abstract Lic/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lic/a;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

.field public final i:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

.field public j:Z

.field public k:Z

.field public l:I

.field public m:I

.field public n:I

.field public o:Z

.field public p:Lkotlinx/coroutines/Job;

.field public q:Lkotlinx/coroutines/Job;

.field public r:Lcom/honeyspace/ui/common/drag/DragInfo;

.field public s:Lcom/honeyspace/ui/common/drag/DragInfo;

.field public t:Landroid/view/DragEvent;

.field public u:Z

.field public final v:Lcom/honeyspace/common/utils/AccessibilityUtils;

.field public w:Lic/d;

.field public final x:Lmm/j;

.field public final y:Lmm/j;

.field public final z:Lkotlinx/coroutines/Job;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lcom/honeyspace/ui/common/drag/ClipDataHelper;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lic/o;->e:Landroid/content/Context;

    iput-object p2, p0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    iput-object p3, p0, Lic/o;->i:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    const/4 p1, -0x1

    iput p1, p0, Lic/o;->l:I

    iput p1, p0, Lic/o;->m:I

    iput p1, p0, Lic/o;->n:I

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object p1

    iput-object p1, p0, Lic/o;->v:Lcom/honeyspace/common/utils/AccessibilityUtils;

    new-instance p1, Lic/l;

    const/4 p3, 0x1

    invoke-direct {p1, p0, p3}, Lic/l;-><init>(Lic/o;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lic/o;->x:Lmm/j;

    new-instance p1, Lic/l;

    const/4 p3, 0x0

    invoke-direct {p1, p0, p3}, Lic/l;-><init>(Lic/o;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lic/o;->y:Lmm/j;

    invoke-virtual {p2}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getDataUpdateEnd()Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object p1

    new-instance p3, Lic/c;

    const/4 v0, 0x0

    invoke-direct {p3, p0, v0}, Lic/c;-><init>(Lic/o;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lic/o;->z:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static i(Ljava/util/List;)Ljava/util/ArrayList;
    .locals 2

    const-string v0, "items"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static l(Landroid/view/View;Ljava/util/ArrayList;)Lic/i;
    .locals 1

    const-string v0, "view"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lic/i;

    invoke-direct {v0, p0, p1}, Lic/i;-><init>(Landroid/view/View;Ljava/util/ArrayList;)V

    return-object v0
.end method

.method public static p(Lcom/honeyspace/ui/common/drag/DragType;)Z
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/drag/OtherType;->QUICK_OPTION:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/ui/common/drag/OtherType;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/honeyspace/ui/common/drag/OtherType;->ADD_ITEM:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/ui/common/drag/OtherType;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->WIDGETLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->RUNNINGTASKS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyType;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method


# virtual methods
.method public final c(I)V
    .locals 7

    iget-boolean v0, p0, Lic/o;->j:Z

    iget-object v1, p0, Lic/o;->v:Lcom/honeyspace/common/utils/AccessibilityUtils;

    const/4 v2, 0x1

    iget-object v3, p0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    if-eqz v0, :cond_4

    sget p1, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->w:I

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hideCurrentOutline(Z)V

    iget-boolean p1, p0, Lic/o;->k:Z

    if-eqz p1, :cond_0

    iget p1, p0, Lic/o;->l:I

    iget v0, p0, Lic/o;->m:I

    if-eq p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lic/o;->r(I)V

    goto/16 :goto_0

    :cond_0
    iget p1, p0, Lic/o;->m:I

    invoke-virtual {v3, p1}, Lcom/honeyspace/ui/common/CellLayout;->getChildWithRank(I)Landroid/view/View;

    move-result-object p1

    iget v0, p0, Lic/o;->m:I

    iget-boolean v4, p0, Lic/o;->k:Z

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "showFolderRing position: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " isFolderRing: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v0, p0, Lic/o;->m:I

    if-ltz v0, :cond_7

    iget-boolean v0, p0, Lic/o;->k:Z

    if-nez v0, :cond_7

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getDragAnnouncer()Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Landroid/graphics/Point;

    iget v4, p0, Lic/o;->m:I

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v5

    rem-int/2addr v4, v5

    iget v5, p0, Lic/o;->m:I

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v6

    div-int/2addr v5, v6

    invoke-direct {v1, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->enterNewCell(Landroid/graphics/Point;)V

    :cond_1
    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getDragAnnouncer()Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0, v2, v2}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announce(IZ)V

    :cond_2
    instance-of v0, p1, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v0, :cond_3

    check-cast p1, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Lic/o;->n()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v0, v2}, Lcom/honeyspace/ui/common/iconview/FolderIconView;->setFolderBackground(Landroid/graphics/drawable/Drawable;Z)V

    iput-boolean v2, p0, Lic/o;->k:Z

    goto :goto_0

    :cond_3
    instance-of v0, p1, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_7

    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView;

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Lic/o;->n()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v0, v2}, Lcom/honeyspace/ui/common/iconview/IconView;->setFolderBackground(Landroid/graphics/drawable/Drawable;Z)V

    iput-boolean v2, p0, Lic/o;->k:Z

    goto :goto_0

    :cond_4
    iget-boolean v0, p0, Lic/o;->k:Z

    if-eqz v0, :cond_7

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v0

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hideCurrentOutline(Z)V

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, p1, v4}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v3, v0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->d(Landroid/graphics/Point;)V

    iget v0, p0, Lic/o;->m:I

    invoke-virtual {p0, v0}, Lic/o;->r(I)V

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getEmptyCellPosition()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->x:I

    if-ne v0, p1, :cond_5

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getDragAnnouncer()Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1, v4, v2}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announce(IZ)V

    :cond_5
    iget p1, p0, Lic/o;->m:I

    iget v0, p0, Lic/o;->l:I

    if-eq p1, v0, :cond_6

    invoke-virtual {p0, v0}, Lic/o;->r(I)V

    :cond_6
    const/4 p1, -0x1

    iput p1, p0, Lic/o;->m:I

    iput p1, p0, Lic/o;->l:I

    :cond_7
    :goto_0
    return-void
.end method

.method public final d(Landroid/view/DragEvent;)Z
    .locals 14

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lic/o;->i:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconItem;

    goto :goto_0

    :cond_1
    move-object v1, v3

    :goto_0
    if-eqz v1, :cond_0

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v2, :cond_0

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v2, p0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v2, :cond_6

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v1, v4, v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->isGameLauncherApp(Lcom/honeyspace/sdk/database/HoneyDataSource;Landroid/content/ComponentName;)Z

    move-result v3

    const/4 v12, 0x1

    xor-int/2addr v3, v12

    if-nez v3, :cond_5

    iget-object v13, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lfc/i;

    invoke-virtual {v7}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    instance-of v8, v7, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v8, :cond_3

    check-cast v7, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v7

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v8

    invoke-static {v7, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    goto :goto_2

    :cond_3
    move v7, v0

    :goto_2
    if-eqz v7, :cond_2

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lfc/i;

    invoke-virtual {v13, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x36

    move-object v4, v2

    invoke-static/range {v4 .. v11}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    goto :goto_3

    :cond_5
    if-nez v3, :cond_0

    return v12

    :cond_6
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_7
    return v0
.end method

.method public final e()V
    .locals 3

    iget-object v0, p0, Lic/o;->q:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v1, p0, Lic/o;->q:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public f()V
    .locals 0

    return-void
.end method

.method public final g(Lcom/honeyspace/ui/common/iconview/IconView;Ljava/util/ArrayList;Ljava/util/List;Z)V
    .locals 16

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v0, p2

    move-object/from16 v9, p3

    move/from16 v1, p4

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.domain.model.HotseatItem"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v10, v2

    check-cast v10, Lfc/i;

    const/4 v11, 0x0

    iput-boolean v11, v7, Lic/o;->k:Z

    iget-object v2, v7, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    iget-object v12, v7, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-virtual {v12, v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->h(Ljava/util/ArrayList;)V

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dropFolder : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v13, 0x0

    const-string v4, "There is no item to create folder."

    const-string v14, "viewModel"

    if-eqz v2, :cond_3

    invoke-static {v7, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean v3, v12, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->q:Z

    iget-object v0, v12, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X()V

    return-void

    :cond_2
    invoke-static {v14}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v13

    :cond_3
    instance-of v2, v8, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dropToExistFolder targetView="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconDropAnim(Ljava/util/List;)Landroid/animation/ValueAnimator;

    move-result-object v6

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v2

    invoke-virtual {v12, v2, v0, v11, v1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->c(ILjava/util/ArrayList;ZZ)V

    new-instance v10, Lic/h;

    const/4 v5, 0x0

    move-object v0, v10

    move-object/from16 v1, p0

    move-object/from16 v3, p3

    move-object/from16 v4, p1

    invoke-direct/range {v0 .. v5}, Lic/h;-><init>(Lcom/honeyspace/common/log/LogTag;ILjava/util/List;Lcom/honeyspace/ui/common/iconview/IconView;I)V

    invoke-virtual {v6, v10}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->start()V

    goto/16 :goto_6

    :cond_4
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v12, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v2, :cond_d

    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-static {v2, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_5
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    instance-of v5, v10, Lfc/f;

    if-eqz v5, :cond_6

    move-object v5, v10

    check-cast v5, Lfc/f;

    iget-object v5, v5, Lfc/f;->j:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v5

    invoke-virtual {v2, v5, v4, v11, v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->u(ILjava/util/List;ZZ)I

    move-result v2

    goto :goto_2

    :cond_6
    invoke-virtual {v10}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    invoke-virtual {v2, v5}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->G(I)Lfc/i;

    move-result-object v5

    if-eqz v5, :cond_7

    invoke-virtual {v5}, Lfc/i;->c()I

    move-result v5

    iget-object v6, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lfc/i;

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-virtual {v4, v11, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v4

    invoke-virtual {v2, v4, v5}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->N(II)Lfc/f;

    move-result-object v6

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v13, "addToCreatedFolder target: "

    invoke-direct {v15, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, "  folderId: "

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v2, v13}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v13, v6, Lfc/f;->j:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v13

    sget-object v15, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    check-cast v3, Ldc/m;

    invoke-virtual {v3, v10, v13, v11, v15}, Ldc/m;->p(Lfc/i;IILcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v2, v5, v6}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->t(ILfc/i;)V

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A0:Ljc/a;

    invoke-interface {v2, v6, v10}, Ljc/a;->b(Lfc/f;Lfc/i;)V

    move v6, v4

    goto :goto_3

    :cond_7
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to find "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    const/4 v2, -0x1

    :goto_2
    move v6, v2

    :goto_3
    invoke-virtual {v12, v6}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n(I)Lcom/honeyspace/ui/common/iconview/FolderIconView;

    move-result-object v2

    if-eqz v2, :cond_8

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v8, v9}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconDropAnim(Ljava/util/List;)Landroid/animation/ValueAnimator;

    move-result-object v13

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "dropToCreateFolder "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-virtual {v12, v6, v0, v3, v1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->c(ILjava/util/ArrayList;ZZ)V

    new-instance v15, Lic/g;

    move-object v0, v15

    move-object v1, v12

    move-object/from16 v3, p3

    move-object/from16 v4, p1

    move-object v5, v10

    move-object/from16 v7, p0

    invoke-direct/range {v0 .. v7}, Lic/g;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lcom/honeyspace/ui/common/iconview/FolderIconView;Ljava/util/List;Lcom/honeyspace/ui/common/iconview/IconView;Lfc/i;ILic/o;)V

    invoke-virtual {v13, v15}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v13}, Landroid/animation/ValueAnimator;->start()V

    sget-object v0, Lmm/n;->a:Lmm/n;

    goto :goto_4

    :cond_8
    const/4 v0, 0x0

    :goto_4
    if-nez v0, :cond_a

    invoke-interface/range {p3 .. p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_5

    :cond_9
    const/4 v1, 0x0

    invoke-virtual {v8, v11, v1}, Lcom/honeyspace/ui/common/iconview/IconView;->setFolderBackground(ZLum/a;)V

    invoke-virtual {v12, v1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->B(Lum/a;)V

    const-string v0, "dropToCreateFolder folder view is not existed"

    invoke-static {v12, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_a
    invoke-virtual {v10}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v0, :cond_c

    iget-boolean v0, v10, Lfc/i;->h:Z

    if-eqz v0, :cond_c

    invoke-virtual {v10}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    const-string v1, "item"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v12, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v1, :cond_b

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->c0(Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    goto :goto_6

    :cond_b
    invoke-static {v14}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_c
    :goto_6
    return-void

    :cond_d
    move-object v0, v13

    invoke-static {v14}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final h(Landroid/view/DragEvent;)I
    .locals 13

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lic/o;->j:Z

    iget v1, p0, Lic/o;->m:I

    iput v1, p0, Lic/o;->l:I

    iget-object v1, p0, Lic/o;->e:Landroid/content/Context;

    invoke-static {v1}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    iget-object v4, p0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getStart()I

    move-result v5

    sub-int/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v5

    div-int/2addr v3, v5

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getGetIconSize()I

    move-result v5

    if-eqz v1, :cond_1

    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v7

    sub-float/2addr v6, v7

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v7

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v6

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v6, v7

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v7

    :goto_1
    int-to-float v7, v7

    rem-float/2addr v6, v7

    float-to-int v6, v6

    iget-object v7, p0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    const/4 v8, 0x0

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v7

    if-eqz v7, :cond_4

    invoke-static {v0, v7}, Lnm/m;->J0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/ui/common/drag/DragItem;

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v7

    instance-of v9, v7, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v9, :cond_2

    check-cast v7, Lcom/honeyspace/sdk/source/entity/IconItem;

    goto :goto_2

    :cond_2
    move-object v7, v8

    :goto_2
    if-eqz v7, :cond_3

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/IconItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v7

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getOrientation()I

    move-result v7

    if-nez v7, :cond_3

    goto :goto_3

    :cond_3
    move v7, v0

    goto :goto_4

    :cond_4
    :goto_3
    move v7, v2

    :goto_4
    if-eqz v7, :cond_5

    new-instance v9, Landroid/graphics/Rect;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v10

    sub-int/2addr v10, v5

    div-int/lit8 v10, v10, 0x2

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v11

    sub-int/2addr v11, v5

    div-int/lit8 v11, v11, 0x2

    invoke-direct {v9, v10, v0, v11, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_7

    :cond_5
    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v9

    if-ne v9, v2, :cond_6

    new-instance v9, Landroid/graphics/Rect;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v10

    sub-int/2addr v10, v5

    div-int/lit8 v10, v10, 0x2

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v11

    sub-int/2addr v11, v5

    div-int/lit8 v11, v11, 0x2

    invoke-direct {v9, v10, v0, v11, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_7

    :cond_6
    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    if-eqz v9, :cond_7

    invoke-virtual {v9}, Landroid/view/View;->getPaddingLeft()I

    move-result v9

    goto :goto_5

    :cond_7
    move v9, v0

    :goto_5
    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    if-eqz v10, :cond_8

    invoke-virtual {v10}, Landroid/view/View;->getPaddingRight()I

    move-result v10

    goto :goto_6

    :cond_8
    move v10, v0

    :goto_6
    new-instance v11, Landroid/graphics/Rect;

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getGetIconPadding()Landroid/graphics/Point;

    move-result-object v12

    iget v12, v12, Landroid/graphics/Point;->x:I

    add-int/2addr v9, v12

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getGetIconPadding()Landroid/graphics/Point;

    move-result-object v12

    iget v12, v12, Landroid/graphics/Point;->x:I

    add-int/2addr v10, v12

    invoke-direct {v11, v9, v0, v10, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object v9, v11

    :goto_7
    if-nez v7, :cond_9

    if-eqz v1, :cond_9

    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v7

    iget v10, v9, Landroid/graphics/Rect;->right:I

    sub-int/2addr v7, v10

    sub-int/2addr v7, v5

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v5

    iget v9, v9, Landroid/graphics/Rect;->right:I

    sub-int/2addr v5, v9

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v9

    invoke-direct {v1, v7, v0, v5, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_8

    :cond_9
    new-instance v1, Landroid/graphics/Rect;

    iget v7, v9, Landroid/graphics/Rect;->left:I

    add-int/2addr v5, v7

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v9

    invoke-direct {v1, v7, v0, v5, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    :goto_8
    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->f()Z

    move-result v5

    const/4 v7, -0x1

    if-eqz v5, :cond_d

    iget v5, p0, Lic/o;->n:I

    if-eq v3, v5, :cond_10

    if-eq v5, v7, :cond_10

    iget v5, v1, Landroid/graphics/Rect;->left:I

    iget v9, v1, Landroid/graphics/Rect;->right:I

    if-gt v6, v9, :cond_a

    if-gt v5, v6, :cond_a

    move v5, v2

    goto :goto_9

    :cond_a
    move v5, v0

    :goto_9
    if-eqz v5, :cond_b

    invoke-virtual {p0, p1}, Lic/o;->j(Landroid/view/DragEvent;)Z

    move-result v5

    iput-boolean v5, p0, Lic/o;->j:Z

    iput v3, p0, Lic/o;->m:I

    :cond_b
    iget v5, p0, Lic/o;->n:I

    if-le v3, v5, :cond_c

    iget v9, v1, Landroid/graphics/Rect;->left:I

    if-ge v6, v9, :cond_c

    add-int/lit8 v3, v3, -0x1

    goto :goto_c

    :cond_c
    if-ge v3, v5, :cond_10

    iget v1, v1, Landroid/graphics/Rect;->right:I

    if-le v6, v1, :cond_10

    goto :goto_b

    :cond_d
    iget v5, v1, Landroid/graphics/Rect;->left:I

    iget v1, v1, Landroid/graphics/Rect;->right:I

    if-gt v6, v1, :cond_e

    if-gt v5, v6, :cond_e

    move v5, v2

    goto :goto_a

    :cond_e
    move v5, v0

    :goto_a
    if-eqz v5, :cond_f

    invoke-virtual {p0, p1}, Lic/o;->j(Landroid/view/DragEvent;)Z

    move-result v1

    iput-boolean v1, p0, Lic/o;->j:Z

    iput v3, p0, Lic/o;->m:I

    goto :goto_c

    :cond_f
    if-le v6, v1, :cond_10

    :goto_b
    add-int/lit8 v3, v3, 0x1

    :cond_10
    :goto_c
    invoke-virtual {p1}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object p1

    instance-of v1, p1, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v1, :cond_11

    move-object v8, p1

    check-cast v8, Lcom/honeyspace/ui/common/drag/DragInfo;

    :cond_11
    if-eqz v8, :cond_12

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    instance-of p1, p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p1, :cond_12

    iput-boolean v0, p0, Lic/o;->j:Z

    iput v7, p0, Lic/o;->m:I

    invoke-virtual {p0}, Lic/o;->e()V

    :cond_12
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-nez p1, :cond_13

    move p1, v2

    goto :goto_d

    :cond_13
    move p1, v0

    :goto_d
    if-eqz p1, :cond_14

    iput-boolean v0, p0, Lic/o;->j:Z

    iput v7, p0, Lic/o;->m:I

    invoke-virtual {p0}, Lic/o;->e()V

    :cond_14
    if-gez v3, :cond_15

    move v3, v0

    :cond_15
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-le v3, p1, :cond_16

    const-string p1, "position is larger than hotseat count"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    :cond_16
    invoke-virtual {p0}, Lic/o;->o()I

    move-result p1

    if-lt v3, p1, :cond_17

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "position is larger than hotseat max count: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lic/o;->o()I

    move-result p1

    add-int/lit8 v3, p1, -0x1

    :cond_17
    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->i()I

    move-result p1

    if-ltz p1, :cond_18

    if-gt p1, v3, :cond_18

    goto :goto_e

    :cond_18
    move v2, v0

    :goto_e
    if-eqz v2, :cond_19

    invoke-virtual {v4}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->f()Z

    move-result v1

    sub-int/2addr p1, v1

    iput-boolean v0, p0, Lic/o;->j:Z

    invoke-virtual {p0}, Lic/o;->e()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "position adjusted. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move v3, p1

    :cond_19
    return v3
.end method

.method public final j(Landroid/view/DragEvent;)Z
    .locals 3

    iget-object p0, p0, Lic/o;->i:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_3

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v2, :cond_1

    invoke-interface {p0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_3

    move p1, v0

    :cond_3
    return p1
.end method

.method public final k()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lic/o;->e:Landroid/content/Context;

    return-object p0
.end method

.method public final m(Ljava/util/List;Landroid/view/DragEvent;I)Ljava/util/ArrayList;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [I

    iget-object p0, p0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type android.view.View"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v2, 0x1

    if-ge p3, v2, :cond_0

    move p3, v2

    :cond_0
    invoke-static {p1, p3}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v2, :cond_2

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object p3

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {p3, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v2

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p0, p3, p2, v2, v1}, Lcom/honeyspace/ui/common/CellLayout;->createDropView(Landroid/graphics/drawable/Drawable;Landroid/view/DragEvent;I[I)Landroid/widget/ImageView;

    move-result-object p3

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v3

    const-string v4, "hotseatCellLayout.rootView"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-static {v3, p3, v4}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {p3}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Landroid/widget/ImageView;

    if-eqz v2, :cond_1

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object p3

    const-string v2, "null cannot be cast to non-null type android.widget.ImageView"

    invoke-static {p3, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Landroid/widget/ImageView;

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public final n()Landroid/graphics/Bitmap;
    .locals 12

    iget-object v0, p0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getFolderStyle()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    sget-object v3, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "hotseatCellLayout.context"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getGetIconSize()I

    move-result v5

    iget-object v0, p0, Lic/o;->e:Landroid/content/Context;

    const/4 v6, 0x0

    const/4 v7, 0x2

    invoke-static {v1, v0, v6, v7, v2}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColoredBg$default(Lcom/honeyspace/ui/common/model/FolderStyle;Landroid/content/Context;IILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object p0, p0, Lic/o;->x:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v7

    invoke-virtual {v1, v6}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColor(I)I

    move-result v8

    const/4 v9, 0x0

    const/16 v10, 0x20

    const/4 v11, 0x0

    move-object v6, v0

    invoke-static/range {v3 .. v11}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->createBackgroundBitmap$default(Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;Landroid/content/Context;ILandroid/graphics/Bitmap;ZIZILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v2

    :cond_0
    return-object v2
.end method

.method public final o()I
    .locals 0

    iget-object p0, p0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getHotseatMaxCount()I

    move-result p0

    return p0
.end method

.method public final q(Landroid/view/DragEvent;Z)Z
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "event"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p1}, Lic/o;->d(Landroid/view/DragEvent;)Z

    move-result v0

    iget-object v3, v1, Lic/o;->e:Landroid/content/Context;

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    iget v0, v1, Lic/o;->m:I

    invoke-virtual {v1, v0}, Lic/o;->r(I)V

    const v0, 0x7f1300c0

    invoke-static {v3, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const-string v0, "handleDrop drop not possible for game launcher apps"

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v4

    :cond_0
    iget-boolean v0, v1, Lic/o;->k:Z

    const/4 v8, 0x1

    iget-object v5, v1, Lic/o;->i:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    iget-object v6, v1, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    if-eqz v0, :cond_8

    const-string v0, "handleDrop requestDropFolder"

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v6}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-virtual/range {p0 .. p1}, Lic/o;->h(Landroid/view/DragEvent;)I

    move-result v0

    invoke-virtual {v6, v0}, Lcom/honeyspace/ui/common/CellLayout;->getChildWithRank(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "requestDropFolder return false position : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_2
    invoke-virtual {v6, v0}, Lcom/honeyspace/ui/common/CellLayout;->getChildWithRank(I)Landroid/view/View;

    move-result-object v0

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {v0, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v5, v2}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object v3

    const/4 v5, 0x0

    if-eqz v3, :cond_7

    sget-object v7, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier$Companion;->getMaxCountInPreview()I

    move-result v7

    instance-of v9, v0, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-eqz v9, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object v9

    const-string v10, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier"

    invoke-static {v9, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;->getDrawIconCount()I

    move-result v9

    sub-int/2addr v7, v9

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v9

    invoke-virtual {v1, v9, v2, v7}, Lic/o;->m(Ljava/util/List;Landroid/view/DragEvent;I)Ljava/util/ArrayList;

    move-result-object v7

    goto :goto_0

    :cond_3
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v9

    sub-int/2addr v7, v8

    invoke-virtual {v1, v9, v2, v7}, Lic/o;->m(Ljava/util/List;Landroid/view/DragEvent;I)Ljava/util/ArrayList;

    move-result-object v7

    :goto_0
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v10

    instance-of v10, v10, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v10, :cond_5

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v7

    const-string v9, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem"

    invoke-static {v7, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {v7, v0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->setFolderTargetView(Landroid/view/View;)V

    iput-object v2, v1, Lic/o;->t:Landroid/view/DragEvent;

    iput-object v3, v1, Lic/o;->s:Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v0, Lic/m;

    invoke-direct {v0, v4, v1}, Lic/m;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v6, v0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->setUpShortcutFolderDropRunnable(Lum/e;)V

    iget-object v0, v6, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_4

    invoke-virtual {v0, v7}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->f0(Lcom/honeyspace/sdk/source/entity/PendingItem;)V

    goto :goto_2

    :cond_4
    const-string v0, "viewModel"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_5
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v2

    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v2, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getFromType()Lcom/honeyspace/ui/common/drag/DragType;

    move-result-object v2

    invoke-static {v2}, Lic/o;->p(Lcom/honeyspace/ui/common/drag/DragType;)Z

    move-result v2

    invoke-virtual {v1, v0, v4, v7, v2}, Lic/o;->g(Lcom/honeyspace/ui/common/iconview/IconView;Ljava/util/ArrayList;Ljava/util/List;Z)V

    goto :goto_2

    :cond_7
    invoke-static {v6}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lic/n;

    invoke-direct {v12, v2, v1, v0, v5}, Lic/n;-><init>(Landroid/view/DragEvent;Lic/o;Lcom/honeyspace/ui/common/iconview/IconView;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_2
    move v4, v8

    :goto_3
    return v4

    :cond_8
    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->f()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v8

    goto :goto_4

    :cond_9
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    :goto_4
    invoke-virtual/range {p0 .. p0}, Lic/o;->o()I

    move-result v7

    if-ge v0, v7, :cond_a

    move v0, v8

    goto :goto_5

    :cond_a
    move v0, v4

    :goto_5
    if-eqz v0, :cond_e

    const-string v0, "handleDrop canAddMoreItem"

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p1}, Lic/o;->h(Landroid/view/DragEvent;)I

    move-result v7

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Lkotlin/jvm/internal/v;

    invoke-direct {v3}, Lkotlin/jvm/internal/v;-><init>()V

    invoke-virtual {v5, v2}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v11, v4

    :goto_6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual/range {p0 .. p0}, Lic/o;->o()I

    move-result v9

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v10

    sub-int/2addr v9, v10

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v10

    sub-int/2addr v9, v10

    if-lez v9, :cond_b

    add-int/lit8 v11, v11, 0x1

    :cond_b
    invoke-virtual {v4}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_c
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->getFromType()Lcom/honeyspace/ui/common/drag/DragType;

    move-result-object v0

    invoke-static {v0}, Lic/o;->p(Lcom/honeyspace/ui/common/drag/DragType;)Z

    move-result v0

    iput-boolean v0, v3, Lkotlin/jvm/internal/v;->e:Z

    new-instance v0, Lic/d;

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getX()F

    move-result v13

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getY()F

    move-result v14

    move-object v9, v0

    move-object v10, v15

    move v12, v7

    invoke-direct/range {v9 .. v14}, Lic/d;-><init>(Ljava/util/ArrayList;IIFF)V

    iput-object v0, v1, Lic/o;->w:Lic/d;

    invoke-virtual {v6, v8}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->setDropAnimationRunning(Z)V

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "drop position : "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v6}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lic/f;

    const/4 v13, 0x0

    move-object v0, v12

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v6, v3

    move/from16 v3, p2

    move-object v4, v15

    move v5, v7

    move-object v7, v13

    invoke-direct/range {v0 .. v7}, Lic/f;-><init>(Lic/o;Landroid/view/DragEvent;ZLjava/util/ArrayList;ILkotlin/jvm/internal/v;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return v8

    :cond_e
    const-string v0, "handleDrop show maxCount toast"

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const v0, 0x7f1300ea

    invoke-static {v3, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return v4
.end method

.method public final r(I)V
    .locals 4

    iget-boolean v0, p0, Lic/o;->k:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "hideFolderRing position: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " isFolderRing: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-ltz p1, :cond_2

    iget-boolean v0, p0, Lic/o;->k:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object p1

    instance-of v2, p1, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v2, :cond_0

    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lic/o;->n()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v2, v1}, Lcom/honeyspace/ui/common/iconview/IconView;->setFolderBackground(Landroid/graphics/drawable/Drawable;Z)V

    :cond_1
    iput-boolean v1, p0, Lic/o;->k:Z

    :cond_2
    return-void
.end method

.method public final s(Z)V
    .locals 10

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onCancel "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v0, p0, Lic/o;->m:I

    invoke-virtual {p0, v0}, Lic/o;->r(I)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_3

    iget-object p1, p0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz p1, :cond_3

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p1, v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v7, v4, 0x1

    if-ltz v4, :cond_2

    check-cast v6, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/drag/DragItem;->getPoint()Landroid/graphics/Point;

    move-result-object v8

    if-eqz v8, :cond_0

    iget v5, v8, Landroid/graphics/Point;->x:I

    :cond_0
    add-int/2addr v4, v5

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v6

    iget-object v8, p0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    iget-object v9, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v9, :cond_1

    invoke-virtual {v9, v4, v6, v0, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->h0(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lic/o;->i(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v8, v4, v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->t(Ljava/util/ArrayList;Z)V

    move v4, v7

    goto :goto_0

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {}, Luh/a;->k0()V

    throw v1

    :cond_3
    iput-boolean v0, p0, Lic/o;->u:Z

    iput-object v1, p0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    return-void
.end method

.method public final t(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V
    .locals 3

    const-string v0, "dropTarget"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dragInfo"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lic/o;->o:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDrop() dropTarget = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", dragInfo = "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", isEntered = "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    const/4 p2, 0x0

    const/4 v0, 0x3

    invoke-static {p1, p2, v0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->w(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lum/a;I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lic/o;->u:Z

    return-void
.end method

.method public final u()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lic/o;->k:Z

    return-void
.end method

.method public final v(I)V
    .locals 0

    iput p1, p0, Lic/o;->n:I

    return-void
.end method
