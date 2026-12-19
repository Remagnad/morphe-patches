.class public final Ljf/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lmf/b;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final A:Lcom/honeyspace/ui/common/model/StkOperator;

.field public final B:Lcom/honeyspace/sdk/source/AppTimerDataSource;

.field public final C:Lcom/honeyspace/ui/common/InstallSessionHelper;

.field public final D:Lkotlinx/coroutines/CoroutineScope;

.field public final E:Ljava/lang/String;

.field public final F:Lkotlinx/coroutines/flow/Flow;

.field public final G:Z

.field public final H:Z

.field public I:Z

.field public J:Ljava/util/List;

.field public K:Ljava/util/List;

.field public L:I

.field public final e:Llf/a0;

.field public final h:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final i:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final j:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

.field public final k:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

.field public final l:Lcom/honeyspace/ui/common/model/AppItemCreator;

.field public final m:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final n:Landroid/content/Context;

.field public final o:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final p:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final q:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public final r:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

.field public final s:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

.field public final t:Lcom/honeyspace/sdk/database/DataSanitizer;

.field public final u:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public final v:Lcom/honeyspace/sdk/database/PostPositionDataSource;

.field public final w:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

.field public final x:Lcom/honeyspace/ui/common/model/HiddenEventOperator;

.field public final y:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final z:Lcom/honeyspace/ui/common/model/ChangeMessage;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/di/HoneySpaceInfo;Llf/a0;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lkotlinx/coroutines/CoroutineDispatcher;Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;Lcom/honeyspace/sdk/database/DataSanitizer;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/ui/common/model/HiddenEventOperator;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/ui/common/model/ChangeMessage;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lcom/honeyspace/ui/common/InstallSessionHelper;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 16
    .param p9    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            "Llf/a0;",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            "Lcom/honeyspace/ui/common/model/IconItemDataCreator;",
            "Lcom/honeyspace/sdk/source/HoneySpacePackageSource;",
            "Lcom/honeyspace/ui/common/model/AppItemCreator;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Landroid/content/Context;",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            "Lcom/honeyspace/sdk/source/PreferenceDataSource;",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            "Lcom/honeyspace/ui/common/model/ContainerDataRetriever;",
            "Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;",
            "Lcom/honeyspace/sdk/database/DataSanitizer;",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            "Lcom/honeyspace/sdk/database/PostPositionDataSource;",
            "Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;",
            "Lcom/honeyspace/ui/common/model/HiddenEventOperator<",
            "Llf/b0;",
            ">;",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            "Lcom/honeyspace/ui/common/model/ChangeMessage;",
            "Lcom/honeyspace/ui/common/model/StkOperator;",
            "Lcom/honeyspace/sdk/source/AppTimerDataSource;",
            "Lcom/honeyspace/ui/common/InstallSessionHelper;",
            "Lkotlinx/coroutines/CoroutineScope;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    move-object/from16 v10, p11

    move-object/from16 v11, p12

    move-object/from16 v12, p13

    move-object/from16 v13, p14

    move-object/from16 v14, p15

    move-object/from16 v15, p16

    move-object/from16 v0, p17

    const-string v0, "spaceInfo"

    move-object/from16 v15, p1

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "workProfileFolder"

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconItemDataCreator"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpacePackageSource"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appItemCreator"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainImmediateDispatcher"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shortcutDataSource"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "containerDataRetriever"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appWidgetHostHolder"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dataSanitizer"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    move-object/from16 v15, p16

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "postPositionDataSource"

    move-object/from16 v15, p17

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "postPositionOperator"

    move-object/from16 v15, p18

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hiddenEventOperator"

    move-object/from16 v15, p19

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    move-object/from16 v15, p20

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "changeMessage"

    move-object/from16 v15, p21

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stkOperator"

    move-object/from16 v15, p22

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appTimerDataSource"

    move-object/from16 v15, p23

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "installSessionHelper"

    move-object/from16 v15, p24

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    move-object/from16 v15, p25

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v0, p0

    move-object/from16 v15, p17

    iput-object v1, v0, Ljf/q;->e:Llf/a0;

    iput-object v2, v0, Ljf/q;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v3, v0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object v4, v0, Ljf/q;->j:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iput-object v5, v0, Ljf/q;->k:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    iput-object v6, v0, Ljf/q;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iput-object v7, v0, Ljf/q;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v8, v0, Ljf/q;->n:Landroid/content/Context;

    iput-object v9, v0, Ljf/q;->o:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v10, v0, Ljf/q;->p:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v11, v0, Ljf/q;->q:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object v12, v0, Ljf/q;->r:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    iput-object v13, v0, Ljf/q;->s:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    iput-object v14, v0, Ljf/q;->t:Lcom/honeyspace/sdk/database/DataSanitizer;

    move-object/from16 v1, p16

    iput-object v1, v0, Ljf/q;->u:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v15, v0, Ljf/q;->v:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    move-object/from16 v1, p18

    move-object/from16 v3, p19

    iput-object v1, v0, Ljf/q;->w:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    iput-object v3, v0, Ljf/q;->x:Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    move-object/from16 v1, p20

    move-object/from16 v3, p21

    iput-object v1, v0, Ljf/q;->y:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iput-object v3, v0, Ljf/q;->z:Lcom/honeyspace/ui/common/model/ChangeMessage;

    move-object/from16 v1, p22

    move-object/from16 v3, p23

    iput-object v1, v0, Ljf/q;->A:Lcom/honeyspace/ui/common/model/StkOperator;

    iput-object v3, v0, Ljf/q;->B:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    move-object/from16 v1, p24

    move-object/from16 v3, p25

    iput-object v1, v0, Ljf/q;->C:Lcom/honeyspace/ui/common/InstallSessionHelper;

    iput-object v3, v0, Ljf/q;->D:Lkotlinx/coroutines/CoroutineScope;

    const-string v1, "WorkspaceRepositoryImpl"

    iput-object v1, v0, Ljf/q;->E:Ljava/lang/String;

    invoke-interface/range {p3 .. p3}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PackageSource;->getPackageUpdateEvent()Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    iput-object v1, v0, Ljf/q;->F:Lkotlinx/coroutines/flow/Flow;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v1

    iput-boolean v1, v0, Ljf/q;->G:Z

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result v1

    iput-boolean v1, v0, Ljf/q;->H:Z

    sget-object v1, Lnm/o;->e:Lnm/o;

    iput-object v1, v0, Ljf/q;->J:Ljava/util/List;

    iput-object v1, v0, Ljf/q;->K:Ljava/util/List;

    const/4 v1, -0x1

    iput v1, v0, Ljf/q;->L:I

    return-void
.end method

.method public static final a(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 13

    invoke-virtual {p0, p1}, Ljf/q;->y(Lcom/honeyspace/sdk/database/entity/ItemData;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v0

    iget-object v1, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-nez v0, :cond_1

    new-instance v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-interface {v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewMultiDisplayPositionId()I

    move-result v3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0xf4

    const/4 v12, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v12}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->setMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_1
    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne p2, v0, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerId()I

    move-result p2

    const/4 v0, -0x1

    if-ne p2, v0, :cond_3

    invoke-virtual {p0}, Ljf/q;->l()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lnm/m;->I0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    :cond_2
    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerId(I)V

    invoke-interface {v1, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static final b(Ljf/q;Ljava/util/List;)Ljava/util/ArrayList;
    .locals 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-static {p0, p1, v1, v2}, Ljf/q;->m(Ljf/q;Ljava/util/List;ZI)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v1, v2, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    new-instance v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result p1

    invoke-direct {v2, v1, p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static final c(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;ZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p6

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, Ljf/f;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Ljf/f;

    iget v3, v2, Ljf/f;->n:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Ljf/f;->n:I

    goto :goto_0

    :cond_0
    new-instance v2, Ljf/f;

    invoke-direct {v2, v0, v1}, Ljf/f;-><init>(Ljf/q;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v13, v2

    iget-object v1, v13, Ljf/f;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    iget v3, v13, Ljf/f;->n:I

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    if-ne v3, v4, :cond_1

    iget-object v0, v13, Ljf/f;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v2, v13, Ljf/f;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v3, v13, Ljf/f;->i:Ljava/util/List;

    iget-object v4, v13, Ljf/f;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v5, v13, Ljf/f;->e:Ljf/q;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v17, v1

    move-object v1, v0

    move-object v0, v5

    move-object/from16 v5, v17

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, v0, Ljf/q;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    const-string v5, "workspace"

    iget-object v6, v0, Ljf/q;->J:Ljava/util/List;

    iget-object v7, v0, Ljf/q;->K:Ljava/util/List;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v14, 0xf0

    iput-object v0, v13, Ljf/f;->e:Ljf/q;

    move-object/from16 v15, p1

    iput-object v15, v13, Ljf/f;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v12, p2

    iput-object v12, v13, Ljf/f;->i:Ljava/util/List;

    move-object/from16 v3, p3

    iput-object v3, v13, Ljf/f;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object/from16 v15, p5

    iput-object v15, v13, Ljf/f;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput v4, v13, Ljf/f;->n:I

    const/16 v16, 0x0

    move-object/from16 v3, p1

    move-object v4, v1

    move/from16 v12, p4

    move-object/from16 v15, v16

    invoke-static/range {v3 .. v15}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toApp$default(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Lum/c;ZZZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v2, :cond_3

    goto :goto_3

    :cond_3
    move-object/from16 v4, p1

    move-object/from16 v3, p2

    move-object/from16 v2, p3

    move-object v5, v1

    move-object/from16 v1, p5

    :goto_1
    check-cast v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    sget-object v6, Lmm/n;->a:Lmm/n;

    if-nez v5, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v7

    sget-object v8, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v9

    invoke-virtual {v8, v9}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isPromisedState(I)Z

    move-result v8

    if-eqz v8, :cond_5

    iget-object v8, v0, Ljf/q;->J:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    sget-object v7, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v8

    invoke-virtual {v4, v8}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRestored(I)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    iget-object v7, v0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v7, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_5
    new-instance v7, Llf/b0;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v2

    invoke-virtual {v0, v4, v1}, Ljf/q;->A(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v8

    invoke-virtual {v0, v4, v1}, Ljf/q;->B(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v0

    invoke-direct {v7, v5, v2, v8, v0}, Llf/b0;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;III)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    move-object v2, v6

    :goto_3
    return-object v2
.end method

.method public static final d(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V
    .locals 11

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-nez v3, :cond_0

    const-string p0, "widget has no component"

    invoke-interface {v0, p1, p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Ljf/q;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v4

    iget-boolean p0, p0, Ljf/q;->H:Z

    invoke-interface {v1, v3, v4, p0}, Lcom/honeyspace/sdk/source/PackageSource;->isInvalidWidget(Ljava/lang/String;Landroid/os/UserHandle;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "widget provider info is not exist"

    invoke-interface {v0, p1, p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance p0, Llf/h0;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getAppWidgetId()I

    move-result v4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanX()I

    move-result v5

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanY()I

    move-result v6

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v7

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v8

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v9

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v10

    move-object v0, p0

    move v2, v4

    move v4, v5

    move v5, v6

    move v6, p3

    invoke-direct/range {v0 .. v10}, Llf/h0;-><init>(IILjava/lang/String;IIIIILandroid/os/UserHandle;I)V

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public static final e(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p5, Ljf/j;

    if-eqz v0, :cond_0

    move-object v0, p5

    check-cast v0, Ljf/j;

    iget v1, v0, Ljf/j;->n:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ljf/j;->n:I

    goto :goto_0

    :cond_0
    new-instance v0, Ljf/j;

    invoke-direct {v0, p0, p5}, Ljf/j;-><init>(Ljf/q;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v7, v0

    iget-object p5, v7, Ljf/j;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v7, Ljf/j;->n:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v2, :cond_1

    iget-object p4, v7, Ljf/j;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object p3, v7, Ljf/j;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object p2, v7, Ljf/j;->i:Ljava/util/List;

    iget-object p1, v7, Ljf/j;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object p0, v7, Ljf/j;->e:Ljf/q;

    invoke-static {p5}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p5}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p5, p0, Ljf/q;->n:Landroid/content/Context;

    iget-object v3, p0, Ljf/q;->q:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v4, p0, Ljf/q;->B:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v1, p0, Ljf/q;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v5

    new-instance v6, Ljf/k;

    const/4 v1, 0x0

    invoke-direct {v6, p0, p1, v1}, Ljf/k;-><init>(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    iput-object p0, v7, Ljf/j;->e:Ljf/q;

    iput-object p1, v7, Ljf/j;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object p2, v7, Ljf/j;->i:Ljava/util/List;

    iput-object p3, v7, Ljf/j;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object p4, v7, Ljf/j;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput v2, v7, Ljf/j;->n:I

    move-object v1, p1

    move-object v2, p5

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toDeepShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lcom/honeyspace/sdk/source/PackageSource;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p5

    if-ne p5, v0, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    check-cast p5, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    sget-object v0, Lmm/n;->a:Lmm/n;

    if-nez p5, :cond_4

    goto :goto_2

    :cond_4
    new-instance v1, Llf/c0;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p3

    invoke-virtual {p0, p1, p4}, Ljf/q;->A(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v2

    invoke-virtual {p0, p1, p4}, Ljf/q;->B(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result p0

    invoke-direct {v1, p5, p3, v2, p0}, Llf/c0;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;III)V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    return-object v0
.end method

.method public static final f(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;ZZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 43

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v7, v6, Ljf/l;

    if-eqz v7, :cond_0

    move-object v7, v6

    check-cast v7, Ljf/l;

    iget v8, v7, Ljf/l;->t:I

    const/high16 v9, -0x80000000

    and-int v10, v8, v9

    if-eqz v10, :cond_0

    sub-int/2addr v8, v9

    iput v8, v7, Ljf/l;->t:I

    goto :goto_0

    :cond_0
    new-instance v7, Ljf/l;

    invoke-direct {v7, v0, v6}, Ljf/l;-><init>(Ljf/q;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v6, v7, Ljf/l;->r:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    iget v8, v7, Ljf/l;->t:I

    sget-object v17, Lmm/n;->a:Lmm/n;

    const/4 v9, 0x4

    const/4 v10, 0x3

    const/4 v12, 0x2

    const/4 v13, 0x1

    const-string v14, "empty folder in workspace"

    move-object/from16 p7, v15

    const-string v15, "final item folder in workspace"

    if-eqz v8, :cond_5

    if-eq v8, v13, :cond_4

    if-eq v8, v12, :cond_3

    if-eq v8, v10, :cond_2

    if-ne v8, v9, :cond_1

    iget v0, v7, Ljf/l;->q:I

    iget-boolean v1, v7, Ljf/l;->p:Z

    iget-boolean v2, v7, Ljf/l;->o:Z

    iget-object v3, v7, Ljf/l;->n:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v4, v7, Ljf/l;->m:Ljava/util/Iterator;

    iget-object v5, v7, Ljf/l;->l:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    iget-object v8, v7, Ljf/l;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v15, v7, Ljf/l;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v11, v7, Ljf/l;->i:Ljava/util/List;

    iget-object v9, v7, Ljf/l;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v10, v7, Ljf/l;->e:Ljf/q;

    invoke-static {v6}, Luh/a;->l0(Ljava/lang/Object;)V

    move v13, v0

    move-object v0, v10

    move-object v10, v3

    move-object v3, v15

    move-object/from16 v15, p7

    move-object/from16 v41, v5

    move v5, v1

    move-object v1, v9

    move-object/from16 v9, v41

    move-object/from16 v42, v4

    move v4, v2

    move-object v2, v11

    move-object v11, v7

    move-object/from16 v7, v42

    goto/16 :goto_8

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v7, Ljf/l;->q:I

    iget-boolean v1, v7, Ljf/l;->p:Z

    iget-boolean v2, v7, Ljf/l;->o:Z

    iget-object v3, v7, Ljf/l;->n:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v4, v7, Ljf/l;->m:Ljava/util/Iterator;

    iget-object v5, v7, Ljf/l;->l:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    iget-object v8, v7, Ljf/l;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v9, v7, Ljf/l;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v10, v7, Ljf/l;->i:Ljava/util/List;

    iget-object v11, v7, Ljf/l;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v15, v7, Ljf/l;->e:Ljf/q;

    invoke-static {v6}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v13, p7

    goto/16 :goto_b

    :cond_3
    iget-object v0, v7, Ljf/l;->l:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v1, v7, Ljf/l;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v2, v7, Ljf/l;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v3, v7, Ljf/l;->i:Ljava/util/List;

    iget-object v4, v7, Ljf/l;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v5, v7, Ljf/l;->e:Ljf/q;

    invoke-static {v6}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v8, v6

    move-object v7, v15

    move-object v6, v0

    move-object v0, v5

    move-object v5, v1

    move-object v1, v4

    move-object/from16 v41, v3

    move-object v3, v2

    move-object/from16 v2, v41

    goto/16 :goto_f

    :cond_4
    iget-boolean v0, v7, Ljf/l;->o:Z

    iget-object v1, v7, Ljf/l;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v2, v7, Ljf/l;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v3, v7, Ljf/l;->i:Ljava/util/List;

    iget-object v4, v7, Ljf/l;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v5, v7, Ljf/l;->e:Ljf/q;

    invoke-static {v6}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v8, v6

    move-object v6, v15

    move-object/from16 v41, v4

    move v4, v0

    move-object v0, v5

    move-object v5, v1

    move-object/from16 v1, v41

    move-object/from16 v42, v3

    move-object v3, v2

    move-object/from16 v2, v42

    goto/16 :goto_11

    :cond_5
    invoke-static {v6}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v6, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v6}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iget-boolean v8, v0, Ljf/q;->I:Z

    if-eqz v8, :cond_6

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v0, Ljf/q;->z:Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-virtual {v9, v8}, Lcom/honeyspace/ui/common/model/ChangeMessage;->isGoogleFolder(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_6

    move v8, v13

    goto :goto_1

    :cond_6
    const/4 v8, 0x0

    :goto_1
    sget-object v9, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v10

    iget-object v11, v0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v11, v9, v10}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_e

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v12

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v13

    move-object/from16 v28, v9

    new-instance v9, Ljava/lang/StringBuilder;

    move-object/from16 v29, v14

    const-string v14, "invalid folder children, "

    invoke-direct {v9, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " / "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v12

    sget-object v13, Ljf/a;->a:[I

    invoke-virtual {v12}, Ljava/lang/Enum;->ordinal()I

    move-result v12

    aget v12, v13, v12

    const/4 v13, 0x1

    if-eq v12, v13, :cond_b

    const/4 v13, 0x2

    if-eq v12, v13, :cond_8

    const/4 v13, 0x3

    if-eq v12, v13, :cond_8

    const/4 v13, 0x4

    if-eq v12, v13, :cond_7

    invoke-interface {v11, v10, v9}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_7
    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_d

    invoke-interface {v11, v10, v9}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_5

    :cond_8
    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_a

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_9

    goto :goto_3

    :cond_9
    const/4 v12, 0x0

    goto :goto_4

    :cond_a
    :goto_3
    const/4 v12, 0x1

    :goto_4
    if-eqz v12, :cond_d

    invoke-interface {v11, v10, v9}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_5

    :cond_b
    if-eqz v8, :cond_c

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v9

    sget-object v12, Lcom/honeyspace/ui/common/model/ChangeMessage;->Companion:Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;

    invoke-virtual {v12}, Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;->getCOMPONENT_NAME_AM()Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    invoke-static {v9, v12, v13}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_c

    const-string v9, "changeMessage(), delete AM in Google Folder"

    invoke-interface {v11, v10, v9}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_5

    :cond_c
    iget-object v9, v0, Ljf/q;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " folder children"

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    iget-object v12, v0, Ljf/q;->J:Ljava/util/List;

    iget-object v13, v0, Ljf/q;->K:Ljava/util/List;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x30

    const/16 v27, 0x0

    move-object/from16 v19, v9

    move-object/from16 v20, v10

    move-object/from16 v22, v12

    move-object/from16 v23, v13

    invoke-static/range {v19 .. v27}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getValidComponentKey$default(Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v9

    if-nez v9, :cond_d

    goto :goto_5

    :cond_d
    invoke-virtual {v6, v10}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :goto_5
    move-object/from16 v9, v28

    move-object/from16 v14, v29

    const/4 v12, 0x2

    const/4 v13, 0x1

    goto/16 :goto_2

    :cond_e
    move-object/from16 v29, v14

    invoke-virtual {v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v8

    if-eqz v8, :cond_2b

    const/4 v9, 0x1

    if-eq v8, v9, :cond_1f

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "load folder data "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v9, Lhb/a0;

    const/16 v10, 0xf

    invoke-direct {v9, v10}, Lhb/a0;-><init>(I)V

    invoke-static {v6, v9}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object/from16 v15, p7

    move-object v9, v7

    move-object/from16 v14, v29

    const/4 v13, 0x0

    move-object v7, v6

    move-object v6, v5

    move v5, v4

    move/from16 v4, p4

    :cond_f
    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v11, v13, 0x1

    if-ltz v13, :cond_19

    check-cast v10, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v12

    if-eq v12, v13, :cond_10

    invoke-virtual {v10, v13}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object v12, v0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v12, v10}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_10
    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v12

    sget-object v13, Ljf/a;->a:[I

    invoke-virtual {v12}, Ljava/lang/Enum;->ordinal()I

    move-result v12

    aget v12, v13, v12

    const/4 v13, 0x1

    if-eq v12, v13, :cond_17

    const/4 v13, 0x2

    if-eq v12, v13, :cond_15

    const/4 v13, 0x3

    if-eq v12, v13, :cond_13

    const/4 v13, 0x4

    if-eq v12, v13, :cond_11

    iget-object v12, v0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string v13, "item is wrong type"

    invoke-interface {v12, v10, v13}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    move-object/from16 v19, v14

    move-object/from16 v20, v15

    goto :goto_7

    :cond_11
    iget-object v12, v0, Ljf/q;->n:Landroid/content/Context;

    iget-object v13, v0, Ljf/q;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v13}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v13

    move-object/from16 v19, v14

    iget-object v14, v0, Ljf/q;->B:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    move-object/from16 v20, v15

    iget-object v15, v0, Ljf/q;->u:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-interface {v15, v5}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v15

    const/16 v21, 0x0

    const/16 v22, 0x10

    const/16 v23, 0x0

    move-object/from16 p0, v10

    move-object/from16 p1, v12

    move-object/from16 p2, v13

    move-object/from16 p3, v14

    move/from16 p4, v15

    move-object/from16 p5, v21

    move/from16 p6, v22

    move-object/from16 p7, v23

    invoke-static/range {p0 .. p7}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toPairAppsShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/PackageSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;ZLum/c;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v12

    if-eqz v12, :cond_12

    move-object/from16 v14, v19

    move-object/from16 v15, v20

    goto/16 :goto_c

    :cond_12
    :goto_7
    move-object/from16 v13, v20

    goto/16 :goto_9

    :cond_13
    move-object/from16 v19, v14

    move-object/from16 v20, v15

    iget-object v12, v0, Ljf/q;->n:Landroid/content/Context;

    iget-object v13, v0, Ljf/q;->q:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v14, v0, Ljf/q;->B:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v15, v0, Ljf/q;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v15}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v15

    move-object/from16 p4, v15

    new-instance v15, Ljf/k;

    move-object/from16 v21, v14

    const/4 v14, 0x1

    invoke-direct {v15, v0, v10, v14}, Ljf/k;-><init>(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    iput-object v0, v9, Ljf/l;->e:Ljf/q;

    iput-object v1, v9, Ljf/l;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object v2, v9, Ljf/l;->i:Ljava/util/List;

    iput-object v3, v9, Ljf/l;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v6, v9, Ljf/l;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v8, v9, Ljf/l;->l:Ljava/lang/Object;

    iput-object v7, v9, Ljf/l;->m:Ljava/util/Iterator;

    iput-object v10, v9, Ljf/l;->n:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-boolean v4, v9, Ljf/l;->o:Z

    iput-boolean v5, v9, Ljf/l;->p:Z

    iput v11, v9, Ljf/l;->q:I

    const/4 v14, 0x4

    iput v14, v9, Ljf/l;->t:I

    move-object/from16 p0, v10

    move-object/from16 p1, v12

    move-object/from16 p2, v13

    move-object/from16 p3, v21

    move-object/from16 p5, v15

    move-object/from16 p6, v9

    invoke-static/range {p0 .. p6}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toDeepShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lcom/honeyspace/sdk/source/PackageSource;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v13, v20

    if-ne v12, v13, :cond_14

    goto/16 :goto_a

    :cond_14
    move-object v15, v13

    move-object/from16 v14, v19

    move v13, v11

    move-object v11, v9

    move-object v9, v8

    move-object v8, v6

    move-object v6, v12

    :goto_8
    move-object v12, v6

    check-cast v12, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-object v6, v8

    move-object v8, v9

    move-object v9, v11

    if-eqz v12, :cond_f

    move v11, v13

    goto/16 :goto_c

    :cond_15
    move-object/from16 v19, v14

    move-object v13, v15

    iget-object v12, v0, Ljf/q;->n:Landroid/content/Context;

    const/4 v14, 0x0

    const/4 v15, 0x2

    invoke-static {v10, v12, v14, v15, v14}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v12

    if-eqz v12, :cond_16

    move-object v15, v13

    move-object/from16 v14, v19

    goto/16 :goto_c

    :cond_16
    :goto_9
    move-object v15, v13

    move-object/from16 v14, v19

    goto/16 :goto_d

    :cond_17
    move-object/from16 v19, v14

    move-object v13, v15

    iget-object v12, v0, Ljf/q;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    const/4 v14, 0x0

    const/16 v20, 0x0

    iput-object v0, v9, Ljf/l;->e:Ljf/q;

    iput-object v1, v9, Ljf/l;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object v2, v9, Ljf/l;->i:Ljava/util/List;

    iput-object v3, v9, Ljf/l;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v6, v9, Ljf/l;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v8, v9, Ljf/l;->l:Ljava/lang/Object;

    iput-object v7, v9, Ljf/l;->m:Ljava/util/Iterator;

    iput-object v10, v9, Ljf/l;->n:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-boolean v4, v9, Ljf/l;->o:Z

    iput-boolean v5, v9, Ljf/l;->p:Z

    iput v11, v9, Ljf/l;->q:I

    const/4 v15, 0x3

    iput v15, v9, Ljf/l;->t:I

    const/4 v15, 0x1

    move-object/from16 p0, v10

    move-object/from16 p1, v12

    move-object/from16 p2, v14

    move/from16 p3, v15

    move/from16 p4, v4

    move-object/from16 p5, v9

    const/4 v12, 0x2

    move/from16 p6, v12

    move-object/from16 p7, v20

    invoke-static/range {p0 .. p7}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toApp$default(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Lum/c;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v13, :cond_18

    :goto_a
    move-object v15, v13

    goto/16 :goto_17

    :cond_18
    move-object v15, v0

    move v0, v11

    move-object/from16 v14, v19

    move-object v11, v1

    move v1, v5

    move-object v5, v8

    move-object v8, v6

    move-object v6, v12

    move-object/from16 v41, v10

    move-object v10, v2

    move v2, v4

    move-object v4, v7

    move-object v7, v9

    move-object v9, v3

    move-object/from16 v3, v41

    :goto_b
    move-object v12, v6

    check-cast v12, Lcom/honeyspace/sdk/source/entity/IconItem;

    move-object v6, v8

    move-object v8, v5

    move v5, v1

    move-object v1, v11

    move v11, v0

    move-object v0, v15

    move-object v15, v13

    move-object/from16 v41, v4

    move v4, v2

    move-object v2, v10

    move-object v10, v3

    move-object v3, v9

    move-object v9, v7

    move-object/from16 v7, v41

    :goto_c
    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v13

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v8, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v12

    new-instance v13, Ljava/lang/StringBuilder;

    move-object/from16 p0, v1

    const-string v1, "["

    invoke-direct {v13, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "] Folder Child : "

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object/from16 v1, p0

    :goto_d
    move v13, v11

    goto/16 :goto_6

    :cond_19
    invoke-static {}, Luh/a;->k0()V

    const/4 v0, 0x0

    throw v0

    :cond_1a
    move-object/from16 v19, v14

    invoke-interface {v8}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1b

    iget-object v0, v0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-object/from16 v14, v19

    invoke-interface {v0, v1, v14}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto/16 :goto_16

    :cond_1b
    iget-boolean v4, v0, Ljf/q;->G:Z

    if-eqz v4, :cond_1e

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getOptions()I

    move-result v4

    iget-object v7, v0, Ljf/q;->e:Llf/a0;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v9, 0x2

    and-int/2addr v4, v9

    if-eqz v4, :cond_1c

    const/4 v11, 0x1

    goto :goto_e

    :cond_1c
    const/4 v11, 0x0

    :goto_e
    if-eqz v11, :cond_1e

    sget-object v4, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v9

    invoke-virtual {v4, v9}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v4

    invoke-static {v4}, Llf/a0;->b(Landroid/os/UserHandle;)Z

    move-result v4

    if-eqz v4, :cond_1e

    iget-object v4, v7, Llf/a0;->i:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getWorkFolderName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1d

    invoke-virtual {v1, v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->setTitle(Ljava/lang/String;)V

    iget-object v4, v0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v4, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_1d
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v4

    iget-object v7, v7, Llf/a0;->k:Landroid/content/SharedPreferences;

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-string v9, "home_only_work_folder"

    invoke-interface {v7, v9, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1e
    new-instance v4, Llf/d0;

    iget-object v7, v0, Ljf/q;->j:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v29

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getColor()I

    move-result v30

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v32

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getOptions()I

    move-result v34

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v36

    const/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x314

    const/16 v40, 0x0

    move-object/from16 v28, v7

    move-object/from16 v35, v8

    invoke-static/range {v28 .. v40}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createFolderItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/IconStyle;ILjava/util/Map;ILum/c;Lum/e;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v7

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v3

    invoke-virtual {v0, v1, v6}, Ljf/q;->A(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v8

    invoke-virtual {v0, v1, v6}, Ljf/q;->B(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v6

    invoke-direct {v4, v7, v3, v8, v6}, Llf/d0;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;III)V

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-nez v5, :cond_2a

    iget-boolean v3, v0, Ljf/q;->G:Z

    if-nez v3, :cond_2a

    iget-boolean v3, v0, Ljf/q;->H:Z

    if-nez v3, :cond_2a

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v1

    iget-object v5, v0, Ljf/q;->u:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->getCurrentDisplay()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v5

    iget-object v0, v0, Ljf/q;->w:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    invoke-virtual {v0, v3, v1, v5}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->writePreloadedFolderIdToPreference(Ljava/lang/String;II)V

    goto/16 :goto_14

    :cond_1f
    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v8

    sget-object v9, Ljf/a;->a:[I

    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    aget v8, v9, v8

    const/4 v9, 0x1

    if-eq v8, v9, :cond_27

    const/4 v9, 0x2

    if-eq v8, v9, :cond_25

    iget-object v9, v0, Ljf/q;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    const/4 v10, 0x3

    if-eq v8, v10, :cond_22

    const/4 v10, 0x4

    if-eq v8, v10, :cond_20

    const-string v0, "final item is wrong type"

    invoke-interface {v11, v6, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    invoke-interface {v11, v1, v15}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto/16 :goto_16

    :cond_20
    iget-object v7, v0, Ljf/q;->n:Landroid/content/Context;

    invoke-interface {v9}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v21

    iget-object v8, v0, Ljf/q;->B:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v9, v0, Ljf/q;->u:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-interface {v9, v4}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v23

    const/16 v24, 0x0

    const/16 v25, 0x10

    const/16 v26, 0x0

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move-object/from16 v22, v8

    invoke-static/range {v19 .. v26}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toPairAppsShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/PackageSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;ZLum/c;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v4

    if-nez v4, :cond_21

    const-string v0, "invalid pair apps in folder"

    invoke-interface {v11, v6, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    invoke-interface {v11, v1, v15}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto/16 :goto_16

    :cond_21
    new-instance v6, Llf/e0;

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v3

    invoke-virtual {v0, v1, v5}, Ljf/q;->A(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v7

    invoke-virtual {v0, v1, v5}, Ljf/q;->B(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v5

    invoke-direct {v6, v4, v3, v7, v5}, Llf/e0;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;III)V

    move-object v4, v6

    move-object v6, v15

    goto/16 :goto_13

    :cond_22
    iget-object v4, v0, Ljf/q;->n:Landroid/content/Context;

    iget-object v10, v0, Ljf/q;->q:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v11, v0, Ljf/q;->B:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    invoke-interface {v9}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v12

    const/4 v13, 0x0

    const/16 v16, 0x10

    const/16 v18, 0x0

    iput-object v0, v7, Ljf/l;->e:Ljf/q;

    iput-object v1, v7, Ljf/l;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object v2, v7, Ljf/l;->i:Ljava/util/List;

    iput-object v3, v7, Ljf/l;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v5, v7, Ljf/l;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v6, v7, Ljf/l;->l:Ljava/lang/Object;

    const/4 v8, 0x2

    iput v8, v7, Ljf/l;->t:I

    move-object v8, v6

    move-object v9, v4

    move-object v14, v7

    move-object/from16 v4, p7

    move-object v7, v15

    move/from16 v15, v16

    move-object/from16 v16, v18

    invoke-static/range {v8 .. v16}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toDeepShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lcom/honeyspace/sdk/source/PackageSource;Lum/c;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v4, :cond_23

    move-object v7, v4

    goto/16 :goto_10

    :cond_23
    :goto_f
    check-cast v8, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-nez v8, :cond_24

    iget-object v2, v0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string v3, "child"

    invoke-static {v6, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "invalid shortcut in folder"

    invoke-interface {v2, v6, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    iget-object v0, v0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v1, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto/16 :goto_16

    :cond_24
    new-instance v4, Llf/c0;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v3

    invoke-virtual {v0, v1, v5}, Ljf/q;->A(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v6

    invoke-virtual {v0, v1, v5}, Ljf/q;->B(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v5

    invoke-direct {v4, v8, v3, v6, v5}, Llf/c0;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;III)V

    move-object v6, v7

    goto/16 :goto_13

    :cond_25
    move-object v7, v15

    new-instance v4, Lg1/l;

    const/4 v8, 0x7

    invoke-direct {v4, v0, v6, v8, v1}, Lg1/l;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v8, v0, Ljf/q;->n:Landroid/content/Context;

    invoke-static {v6, v8, v4}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v4

    if-nez v4, :cond_26

    goto/16 :goto_16

    :cond_26
    new-instance v6, Llf/f0;

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v3

    invoke-virtual {v0, v1, v5}, Ljf/q;->A(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v8

    invoke-virtual {v0, v1, v5}, Ljf/q;->B(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v5

    invoke-direct {v6, v4, v3, v8, v5}, Llf/f0;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;III)V

    move-object/from16 v41, v7

    move-object v7, v6

    move-object/from16 v6, v41

    goto :goto_12

    :cond_27
    move-object v14, v15

    move-object/from16 v15, p7

    iget-object v9, v0, Ljf/q;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v16, 0x6

    const/16 v18, 0x0

    iput-object v0, v7, Ljf/l;->e:Ljf/q;

    iput-object v1, v7, Ljf/l;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object v2, v7, Ljf/l;->i:Ljava/util/List;

    iput-object v3, v7, Ljf/l;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v5, v7, Ljf/l;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-boolean v4, v7, Ljf/l;->o:Z

    const/4 v8, 0x1

    iput v8, v7, Ljf/l;->t:I

    move-object v8, v6

    move/from16 v12, p4

    move-object v13, v7

    move-object v6, v14

    move/from16 v14, v16

    move-object v7, v15

    move-object/from16 v15, v18

    invoke-static/range {v8 .. v15}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toApp$default(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Lum/c;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v7, :cond_28

    :goto_10
    move-object v15, v7

    goto :goto_17

    :cond_28
    :goto_11
    check-cast v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    new-instance v7, Llf/b0;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v3

    invoke-virtual {v0, v1, v5}, Ljf/q;->A(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v9

    invoke-virtual {v0, v1, v5}, Ljf/q;->B(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v5

    invoke-direct {v7, v8, v3, v9, v5}, Llf/b0;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;III)V

    if-nez v4, :cond_29

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v4

    iget-object v5, v0, Ljf/q;->u:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->getCurrentDisplay()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v5

    iget-object v8, v0, Ljf/q;->w:Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    invoke-virtual {v8, v3, v4, v5}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;->writeFolderIdToPreference(Ljava/lang/String;II)V

    :cond_29
    :goto_12
    move-object v4, v7

    :goto_13
    invoke-virtual {v0, v4}, Ljf/q;->D(Llf/i0;)V

    iget-object v0, v0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v1, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    :cond_2a
    :goto_14
    move-object/from16 v15, v17

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :cond_2b
    sget-object v2, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v2

    iget-object v0, v0, Ljf/q;->e:Llf/a0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Llf/a0;->b(Landroid/os/UserHandle;)Z

    move-result v2

    if-eqz v2, :cond_2c

    iget-object v0, v0, Llf/a0;->k:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v14, "empty work folder in workspace"

    goto :goto_15

    :cond_2c
    move-object/from16 v14, v29

    :goto_15
    invoke-interface {v11, v1, v14}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    :goto_16
    move-object/from16 v15, v17

    :goto_17
    return-object v15
.end method

.method public static final g(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;ZLcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 6

    iget-object v1, p0, Ljf/q;->n:Landroid/content/Context;

    iget-object v0, p0, Ljf/q;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v2

    iget-object v3, p0, Ljf/q;->B:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v0, p0, Ljf/q;->u:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-interface {v0, p4}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v4

    new-instance v5, Ljf/k;

    const/4 p4, 0x2

    invoke-direct {v5, p0, p1, p4}, Ljf/k;-><init>(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toPairAppsShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/PackageSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;ZLum/c;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object p4

    if-nez p4, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Llf/e0;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p3

    invoke-virtual {p0, p1, p5}, Ljf/q;->A(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v1

    invoke-virtual {p0, p1, p5}, Ljf/q;->B(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result p0

    invoke-direct {v0, p4, p3, v1, p0}, Llf/e0;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;III)V

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public static final h(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lcom/honeyspace/sdk/HoneyState;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sget-object v4, Lcom/honeyspace/sdk/database/field/ContainerType;->STACK_WIDGET:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v5

    iget-object v6, v0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v6, v4, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_0

    const-string v7, "stacked widget child has no component"

    invoke-interface {v6, v5, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v8, v0, Ljf/q;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v8}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v8

    sget-object v9, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v10

    invoke-virtual {v9, v10}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v9

    iget-boolean v10, v0, Ljf/q;->H:Z

    invoke-interface {v8, v7, v9, v10}, Lcom/honeyspace/sdk/source/PackageSource;->isInvalidWidget(Ljava/lang/String;Landroid/os/UserHandle;Z)Z

    move-result v7

    if-eqz v7, :cond_1

    const-string v7, "stacked widget child is invalid"

    invoke-interface {v6, v5, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v3, v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v4

    if-nez v4, :cond_3

    const-string v0, "empty stacked widget in workspace"

    invoke-interface {v6, v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_3
    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_5

    sget-object v4, Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;

    move-object/from16 v5, p4

    invoke-static {v5, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_4

    new-instance v5, Llf/h0;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v8

    invoke-virtual {v3, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getAppWidgetId()I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanX()I

    move-result v11

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanY()I

    move-result v12

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v14

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v15

    sget-object v7, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v1

    invoke-virtual {v7, v1}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v16

    invoke-virtual {v3, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v17

    move-object v7, v5

    invoke-direct/range {v7 .. v17}, Llf/h0;-><init>(IILjava/lang/String;IIIIILandroid/os/UserHandle;I)V

    invoke-virtual {v0, v5}, Ljf/q;->D(Llf/i0;)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    const-string v0, "final stacked widget in workspace"

    move-object/from16 v1, p1

    invoke-interface {v6, v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    new-instance v0, Llf/g0;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanX()I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanY()I

    move-result v10

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v11

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v12

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v14

    const/16 v15, 0x1c0

    move-object v7, v0

    invoke-direct/range {v7 .. v15}, Llf/g0;-><init>(IIIIIIII)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    return-void
.end method

.method public static m(Ljf/q;Ljava/util/List;ZI)Ljava/util/ArrayList;
    .locals 7

    and-int/lit8 v0, p3, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move p2, v1

    :cond_0
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_1

    invoke-virtual {p0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p3

    goto :goto_0

    :cond_1
    const/4 p3, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ljf/q;->r:Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    invoke-virtual {v4, v3, p3}, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;->getAppItemDataList(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p3

    invoke-static {p3}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_2
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    if-eqz p2, :cond_3

    invoke-virtual {p0, v3, v2}, Ljf/q;->x(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/ArrayList;)Z

    move-result v4

    if-nez v4, :cond_2

    :cond_3
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    iget-object v3, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz p3, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    sget-object v4, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p3

    invoke-interface {v3, v4, p3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_6
    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemData;

    if-eqz p2, :cond_7

    invoke-virtual {p0, v4, v2}, Ljf/q;->x(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/ArrayList;)Z

    move-result v5

    if-eqz v5, :cond_7

    goto :goto_2

    :cond_7
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v5, v6, :cond_6

    sget-object v5, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v4

    invoke-interface {v3, v5, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    if-eqz p2, :cond_8

    invoke-virtual {p0, v5, v2}, Ljf/q;->x(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/ArrayList;)Z

    move-result v6

    if-eqz v6, :cond_8

    goto :goto_3

    :cond_8
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_9
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_a
    :goto_4
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v4, v5, :cond_b

    const/4 v4, 0x1

    goto :goto_5

    :cond_b
    move v4, v1

    :goto_5
    if-eqz v4, :cond_a

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_c
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_d
    :goto_6
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d

    new-instance v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v4

    invoke-direct {v2, v1, v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    iget-object v1, p0, Ljf/q;->K:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "Duplicated hidden item in workspace"

    invoke-interface {v3, p3, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_6

    :cond_e
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public static p(Llf/i0;)I
    .locals 1

    instance-of v0, p0, Llf/h0;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Llf/i0;->getId()I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p0

    :goto_0
    return p0
.end method


# virtual methods
.method public final A(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne p2, v0, :cond_0

    invoke-virtual {p0, p1}, Ljf/q;->y(Lcom/honeyspace/sdk/database/entity/ItemData;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getPositionX()I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result p0

    return p0
.end method

.method public final B(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne p2, v0, :cond_0

    invoke-virtual {p0, p1}, Ljf/q;->y(Lcom/honeyspace/sdk/database/entity/ItemData;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getPositionY()I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result p0

    return p0
.end method

.method public final C(IIILcom/honeyspace/sdk/database/field/ContainerType;)V
    .locals 8

    const-string v0, "containerType"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v7

    if-nez v7, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "skip update itemData is null - "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, v7

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-virtual/range {v1 .. v6}, Ljf/q;->F(Lcom/honeyspace/sdk/database/entity/ItemData;Llf/i0;IILcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-interface {v0, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    return-void
.end method

.method public final D(Llf/i0;)V
    .locals 8

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Ljf/q;->p(Llf/i0;)I

    move-result v0

    iget-object v1, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Ljf/q;->L:I

    invoke-virtual {p1}, Llf/i0;->c()I

    move-result v4

    invoke-virtual {p0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v5

    invoke-interface {v1, v2, v3, v4, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupDataById(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Ljf/q;->n()Landroid/util/SparseIntArray;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    const-string v3, "update item"

    invoke-virtual {p0, v2, v3}, Ljf/q;->w(ILjava/lang/String;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v2

    :cond_1
    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v5

    const/4 v6, -0x1

    sget-object v7, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    move-object v2, p0

    move-object v3, v0

    move-object v4, p1

    invoke-virtual/range {v2 .. v7}, Ljf/q;->F(Lcom/honeyspace/sdk/database/entity/ItemData;Llf/i0;IILcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    return-void
.end method

.method public final E(Llf/i0;IILcom/honeyspace/sdk/database/field/ContainerType;)V
    .locals 8

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "containerType"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Ljf/q;->p(Llf/i0;)I

    move-result v0

    iget-object v1, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "skip update itemData is null - "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    move-object v2, p0

    move-object v3, v0

    move-object v4, p1

    move v5, p2

    move v6, p3

    move-object v7, p4

    invoke-virtual/range {v2 .. v7}, Ljf/q;->F(Lcom/honeyspace/sdk/database/entity/ItemData;Llf/i0;IILcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    return-void
.end method

.method public final F(Lcom/honeyspace/sdk/database/entity/ItemData;Llf/i0;IILcom/honeyspace/sdk/database/field/ContainerType;)V
    .locals 5

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0, p1}, Ljf/q;->y(Lcom/honeyspace/sdk/database/entity/ItemData;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Ljf/q;->z(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v0, v1, :cond_7

    sget-object v0, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne p5, v0, :cond_7

    invoke-virtual {p0}, Ljf/q;->l()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    :goto_0
    move-object v0, v1

    goto :goto_1

    :cond_2
    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v2

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v4

    if-ge v2, v4, :cond_4

    move-object v1, v3

    move v2, v4

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    :goto_1
    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    const/4 v1, -0x1

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    goto :goto_2

    :cond_5
    move v0, v1

    :goto_2
    invoke-virtual {p0}, Ljf/q;->I()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    invoke-virtual {p1, v1, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPosition(II)V

    goto :goto_3

    :cond_6
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {v2, v0}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerId(I)V

    invoke-virtual {v2, v1, v1}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setPosition(II)V

    :cond_7
    :goto_3
    invoke-virtual {p0}, Ljf/q;->I()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p0, p1}, Ljf/q;->y(Lcom/honeyspace/sdk/database/entity/ItemData;)Z

    move-result p0

    if-eqz p0, :cond_9

    sget-object p0, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne p5, p0, :cond_9

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p0

    if-nez p0, :cond_8

    goto :goto_4

    :cond_8
    invoke-virtual {p0, p3}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerId(I)V

    :goto_4
    if-eqz p2, :cond_a

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p0

    if-eqz p0, :cond_a

    invoke-virtual {p2}, Llf/i0;->d()I

    move-result p3

    invoke-virtual {p2}, Llf/i0;->e()I

    move-result v0

    invoke-virtual {p0, p3, v0}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setPosition(II)V

    goto :goto_5

    :cond_9
    invoke-virtual {p1, p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    if-eqz p2, :cond_a

    invoke-virtual {p2}, Llf/i0;->d()I

    move-result p0

    invoke-virtual {p2}, Llf/i0;->e()I

    move-result p3

    invoke-virtual {p1, p0, p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPosition(II)V

    :cond_a
    :goto_5
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p0

    if-nez p0, :cond_b

    goto :goto_6

    :cond_b
    invoke-virtual {p0, p5}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    goto :goto_6

    :cond_c
    invoke-virtual {p1, p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    if-eqz p2, :cond_d

    invoke-virtual {p2}, Llf/i0;->d()I

    move-result p0

    invoke-virtual {p2}, Llf/i0;->e()I

    move-result p3

    invoke-virtual {p1, p0, p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPosition(II)V

    :cond_d
    :goto_6
    invoke-virtual {p1, p5}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    sget-object p0, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-eq p5, p0, :cond_e

    sget-object p0, Lcom/honeyspace/sdk/database/field/ContainerType;->STACK_WIDGET:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne p5, p0, :cond_f

    :cond_e
    invoke-virtual {p1, p4}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    :cond_f
    instance-of p0, p2, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz p0, :cond_10

    invoke-virtual {p2}, Llf/i0;->getSpanX()I

    move-result p0

    invoke-virtual {p2}, Llf/i0;->getSpanY()I

    move-result p3

    invoke-virtual {p1, p0, p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setSpan(II)V

    :cond_10
    instance-of p0, p2, Llf/b0;

    if-eqz p0, :cond_11

    check-cast p2, Llf/b0;

    iget-object p0, p2, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setTitle(Ljava/lang/String;)V

    iget-object p0, p2, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->toStringWithoutUserInfo()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setComponent(Ljava/lang/String;)V

    :cond_11
    return-void
.end method

.method public final G(I)V
    .locals 6

    iget-object v0, p0, Ljf/q;->D:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Ljf/o;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Ljf/o;-><init>(Ljf/q;ILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final H(IILjava/lang/String;)V
    .locals 8

    const-string v0, "reason"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v2, p0, Ljf/q;->n:Landroid/content/Context;

    iget-object v3, p0, Ljf/q;->D:Lkotlinx/coroutines/CoroutineScope;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v4

    const-string v5, "update workspace page data "

    const-string v6, " "

    invoke-static {v5, p3, v6, v1, v6}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->setRank(I)V

    invoke-interface {v0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItemGroup(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    :cond_0
    return-void
.end method

.method public final I()Z
    .locals 1

    invoke-virtual {p0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ljf/q;->E:Ljava/lang/String;

    return-object p0
.end method

.method public final i(Llf/i0;Ljava/lang/String;)V
    .locals 4

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Ljf/q;->p(Llf/i0;)I

    move-result v0

    iget-object v1, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v2, p0, Ljf/q;->G:Z

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {p1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Ljf/q;->A:Lcom/honeyspace/ui/common/model/StkOperator;

    invoke-virtual {v2, p1}, Lcom/honeyspace/ui/common/model/StkOperator;->isStk(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v3, p1, v0}, Lcom/honeyspace/ui/common/model/StkOperator;->backupStkPosition(Lcom/honeyspace/sdk/HoneyType;Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_1
    const-string p1, "(workspace) "

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object p1

    sget-object p2, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne p1, p2, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result p1

    invoke-virtual {p0, p1}, Ljf/q;->G(I)V

    :cond_2
    return-void
.end method

.method public final j(ILjava/lang/String;)V
    .locals 7

    const-string v0, "reason"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Ljf/q;->L:I

    invoke-virtual {p0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    iget-object v3, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3, v0, v1, p1, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v0

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    if-eqz v0, :cond_2

    sget-object v2, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    invoke-interface {v3, v2, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v5, v6, :cond_0

    sget-object v5, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v6

    invoke-interface {v3, v5, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-interface {v3, v6, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    invoke-static {v6, v1}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->getDeepShortcutProfileId(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/Set;)V

    goto :goto_1

    :cond_0
    invoke-interface {v3, v4, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    invoke-static {v4, v1}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->getDeepShortcutProfileId(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/Set;)V

    goto :goto_0

    :cond_1
    invoke-interface {v3, v0, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItemGroup(Lcom/honeyspace/sdk/database/entity/ItemGroupData;Ljava/lang/String;)V

    :cond_2
    const/4 v0, -0x1

    if-le p1, v0, :cond_4

    invoke-virtual {p0}, Ljf/q;->n()Landroid/util/SparseIntArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v2, :cond_4

    invoke-virtual {v0, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    invoke-virtual {v0, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    if-le v4, p1, :cond_3

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {p0, v5, v4, p2}, Ljf/q;->H(IILjava/lang/String;)V

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p2}, Ljf/q;->G(I)V

    goto :goto_3

    :cond_5
    return-void
.end method

.method public final k()I
    .locals 3

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-nez v0, :cond_0

    iget p0, p0, Ljf/q;->L:I

    return p0

    :cond_0
    invoke-virtual {p0}, Ljf/q;->I()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    :goto_0
    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v2, v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lnm/m;->I0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p0

    goto :goto_1

    :cond_2
    iget p0, p0, Ljf/q;->L:I

    :goto_1
    return p0
.end method

.method public final l()Ljava/util/List;
    .locals 3

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Ljf/q;->G:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ljf/q;->I()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    :goto_0
    sget-object v1, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_2

    invoke-static {v1}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    invoke-interface {p0, v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_1
    sget-object p0, Lnm/o;->e:Lnm/o;

    return-object p0
.end method

.method public final n()Landroid/util/SparseIntArray;
    .locals 4

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iget v1, p0, Ljf/q;->L:I

    invoke-virtual {p0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    iget-object p0, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, v1, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v2

    const/4 v3, -0x1

    if-le v2, v3, :cond_0

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public final o()Lcom/honeyspace/sdk/database/field/DisplayType;
    .locals 3

    iget-object v0, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget v1, p0, Ljf/q;->L:I

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object p0, p0, Ljf/q;->y:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public final q()I
    .locals 0

    iget-object p0, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result p0

    return p0
.end method

.method public final r(I)I
    .locals 4

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Ljf/q;->L:I

    invoke-virtual {p0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    iget-object v3, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3, v0, v1, p1, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupDataById(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Ljf/q;->n()Landroid/util/SparseIntArray;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result p1

    const-string v0, "getPageDataId"

    invoke-virtual {p0, p1, v0}, Ljf/q;->w(ILjava/lang/String;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object p1

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p0

    return p0
.end method

.method public final s(IZ)I
    .locals 7

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    iget-object v1, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    iget-object v2, p0, Ljf/q;->y:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v2, p2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay(Z)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    if-eq v0, v3, :cond_0

    iget v0, p0, Ljf/q;->L:I

    invoke-virtual {p0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    invoke-virtual {v2, p2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay(Z)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "getPageIdByRank for across container "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljf/q;->k()I

    move-result p0

    invoke-virtual {v2, p2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay(Z)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p2

    invoke-interface {v1, v0, p0, p1, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object p0

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object p2

    iget v0, p0, Ljf/q;->L:I

    invoke-virtual {p0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p0

    invoke-interface {v1, p2, v0, p1, p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p0

    goto :goto_1

    :cond_1
    const/4 p0, -0x1

    :goto_1
    return p0
.end method

.method public final t(IZ)I
    .locals 7

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    iget-object v1, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    iget-object v2, p0, Ljf/q;->y:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v2, p2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay(Z)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    if-eq v0, v3, :cond_0

    iget v0, p0, Ljf/q;->L:I

    invoke-virtual {p0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    invoke-virtual {v2, p2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay(Z)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "getPageRankById for across container "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljf/q;->k()I

    move-result p0

    invoke-virtual {v2, p2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay(Z)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p2

    invoke-interface {v1, v0, p0, p1, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupDataById(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object p0

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object p2

    iget v0, p0, Ljf/q;->L:I

    invoke-virtual {p0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p0

    invoke-interface {v1, p2, v0, p1, p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupDataById(Ljava/lang/String;IILcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result p0

    goto :goto_1

    :cond_1
    const/4 p0, -0x1

    :goto_1
    return p0
.end method

.method public final u(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p2, Ljf/e;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Ljf/e;

    iget v1, v0, Ljf/e;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ljf/e;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Ljf/e;

    invoke-direct {v0, p0, p2}, Ljf/e;-><init>(Ljf/q;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v7, v0

    iget-object p2, v7, Ljf/e;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v7, Ljf/e;->j:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v2, :cond_1

    iget-object p0, v7, Ljf/e;->e:Ljf/q;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, p0, Ljf/q;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iget-object p2, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result p2

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v8, 0x18

    const/4 v9, 0x0

    iput-object p0, v7, Ljf/e;->e:Ljf/q;

    iput v2, v7, Ljf/e;->j:I

    move v2, p2

    move-object v4, p1

    invoke-static/range {v1 .. v9}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    check-cast p2, Lcom/honeyspace/sdk/source/entity/AppItem;

    new-instance p1, Llf/b0;

    const/4 v0, -0x1

    invoke-direct {p1, p2, v0, v0, v0}, Llf/b0;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;III)V

    invoke-virtual {p0, p1}, Ljf/q;->v(Llf/i0;)V

    return-object p1
.end method

.method public final v(Llf/i0;)V
    .locals 36

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "item"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v2, v1, Llf/h0;

    iget-object v3, v0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz v2, :cond_0

    invoke-virtual/range {p1 .. p1}, Llf/i0;->getId()I

    move-result v5

    sget-object v6, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    move-object v2, v1

    check-cast v2, Llf/h0;

    invoke-virtual {v2}, Llf/h0;->getComponent()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2}, Llf/h0;->getAppWidgetId()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Llf/i0;->getSpanX()I

    move-result v19

    invoke-virtual/range {p1 .. p1}, Llf/i0;->getSpanY()I

    move-result v20

    invoke-virtual/range {p1 .. p1}, Llf/i0;->c()I

    move-result v4

    invoke-virtual {v0, v4}, Ljf/q;->r(I)I

    move-result v26

    invoke-virtual {v2}, Llf/h0;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v16

    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v4, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const v32, 0x7df37cc

    const/16 v33, 0x0

    invoke-direct/range {v4 .. v33}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    goto/16 :goto_1

    :cond_0
    instance-of v2, v1, Llf/b0;

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    move-object v2, v1

    check-cast v2, Llf/b0;

    invoke-virtual {v2}, Llf/b0;->j()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v7

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Llf/b0;->j()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2}, Llf/b0;->j()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->toStringWithoutUserInfo()Ljava/lang/String;

    move-result-object v11

    invoke-virtual/range {p1 .. p1}, Llf/i0;->c()I

    move-result v5

    invoke-virtual {v0, v5}, Ljf/q;->r(I)I

    move-result v28

    invoke-virtual {v2}, Llf/b0;->j()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v18

    invoke-virtual/range {p1 .. p1}, Llf/i0;->getId()I

    move-result v5

    invoke-interface {v3, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v4

    :cond_1
    move-object v13, v4

    invoke-virtual {v2}, Llf/b0;->j()Lcom/honeyspace/sdk/source/entity/AppItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/IconState;

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    :goto_0
    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v2

    move/from16 v19, v2

    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v6, v2

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const v34, 0x7dfe7a8

    const/16 v35, 0x0

    invoke-direct/range {v6 .. v35}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    goto/16 :goto_1

    :cond_3
    instance-of v2, v1, Llf/d0;

    if-eqz v2, :cond_5

    move-object v2, v1

    check-cast v2, Llf/d0;

    invoke-virtual {v2}, Llf/d0;->j()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v6

    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Llf/d0;->j()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual/range {p1 .. p1}, Llf/i0;->c()I

    move-result v4

    invoke-virtual {v0, v4}, Ljf/q;->r(I)I

    move-result v27

    invoke-virtual {v2}, Llf/d0;->j()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getColor()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-nez v4, :cond_4

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_4
    invoke-virtual {v2}, Llf/d0;->j()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getOptions()I

    move-result v15

    invoke-virtual {v2}, Llf/d0;->j()Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getProfileId()I

    move-result v17

    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v5, v2

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v16

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const v33, 0x7dff1f8

    const/16 v34, 0x0

    invoke-direct/range {v5 .. v34}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    goto/16 :goto_1

    :cond_5
    instance-of v2, v1, Llf/e0;

    if-eqz v2, :cond_6

    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v5, v2

    move-object v4, v1

    check-cast v4, Llf/e0;

    invoke-virtual {v4}, Llf/e0;->j()Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getId()I

    move-result v6

    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v4}, Llf/e0;->j()Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v8

    invoke-virtual {v8}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4}, Llf/e0;->j()Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-virtual/range {p1 .. p1}, Llf/i0;->c()I

    move-result v4

    invoke-virtual {v0, v4}, Ljf/q;->r(I)I

    move-result v27

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const v33, 0x7dffff0

    const/16 v34, 0x0

    invoke-direct/range {v5 .. v34}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    goto/16 :goto_1

    :cond_6
    instance-of v2, v1, Llf/f0;

    if-eqz v2, :cond_8

    move-object v2, v1

    check-cast v2, Llf/f0;

    invoke-virtual {v2}, Llf/f0;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getId()I

    move-result v7

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Llf/f0;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2}, Llf/f0;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/Drawable;

    if-eqz v5, :cond_7

    sget-object v4, Lcom/honeyspace/ui/common/util/BitmapUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/BitmapUtils;

    invoke-virtual {v4, v5}, Lcom/honeyspace/ui/common/util/BitmapUtils;->drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v4

    :cond_7
    move-object v13, v4

    invoke-virtual {v2}, Llf/f0;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {p1 .. p1}, Llf/i0;->c()I

    move-result v4

    invoke-virtual {v0, v4}, Ljf/q;->r(I)I

    move-result v28

    invoke-virtual {v2}, Llf/f0;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v18

    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v6, v2

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const v34, 0x7dff7b0

    const/16 v35, 0x0

    invoke-direct/range {v6 .. v35}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    goto/16 :goto_1

    :cond_8
    instance-of v2, v1, Llf/c0;

    if-eqz v2, :cond_a

    move-object v2, v1

    check-cast v2, Llf/c0;

    invoke-virtual {v2}, Llf/c0;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getId()I

    move-result v7

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Llf/c0;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2}, Llf/c0;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {p1 .. p1}, Llf/i0;->c()I

    move-result v5

    invoke-virtual {v0, v5}, Ljf/q;->r(I)I

    move-result v28

    invoke-virtual {v2}, Llf/c0;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getUser()Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v18

    invoke-virtual {v2}, Llf/c0;->j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_9

    sget-object v4, Lcom/honeyspace/ui/common/util/BitmapUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/BitmapUtils;

    invoke-virtual {v4, v2}, Lcom/honeyspace/ui/common/util/BitmapUtils;->drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v4

    :cond_9
    move-object v13, v4

    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v6, v2

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const v34, 0x7dff7b0

    const/16 v35, 0x0

    invoke-direct/range {v6 .. v35}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    goto :goto_1

    :cond_a
    instance-of v2, v1, Llf/g0;

    if-eqz v2, :cond_f

    invoke-virtual/range {p1 .. p1}, Llf/i0;->getId()I

    move-result v5

    sget-object v6, Lcom/honeyspace/sdk/database/field/ItemType;->STACKED_WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual/range {p1 .. p1}, Llf/i0;->getSpanX()I

    move-result v19

    invoke-virtual/range {p1 .. p1}, Llf/i0;->getSpanY()I

    move-result v20

    invoke-virtual/range {p1 .. p1}, Llf/i0;->c()I

    move-result v2

    invoke-virtual {v0, v2}, Ljf/q;->r(I)I

    move-result v26

    move-object v2, v1

    check-cast v2, Llf/g0;

    invoke-virtual {v2}, Llf/g0;->getCurrentPage()I

    move-result v21

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_STACKED_WIDGET_AUTO_ROTATION()Z

    move-result v14

    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v4, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const v32, 0x7de3dfc

    const/16 v33, 0x0

    invoke-direct/range {v4 .. v33}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    :goto_1
    invoke-virtual/range {p1 .. p1}, Llf/i0;->d()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionX(I)V

    invoke-virtual/range {p1 .. p1}, Llf/i0;->e()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionY(I)V

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v1

    sget-object v4, Lcom/honeyspace/sdk/database/field/ItemType;->STACKED_WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v1, v4, :cond_d

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v1

    sget-object v4, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v1, v4, :cond_d

    invoke-virtual {v0, v2}, Ljf/q;->z(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-interface {v3, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v1

    sget-object v4, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v1, v4, :cond_b

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljf/q;->G(I)V

    :cond_b
    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-interface {v3, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_c
    return-void

    :cond_d
    invoke-interface {v3, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v1, v3, :cond_e

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljf/q;->G(I)V

    :cond_e
    iget-object v1, v0, Ljf/q;->n:Landroid/content/Context;

    iget-object v3, v0, Ljf/q;->D:Lkotlinx/coroutines/CoroutineScope;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "insert workspace item "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v0, p0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move v5, v6

    move-object v6, v7

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    return-void

    :cond_f
    new-instance v0, Landroidx/fragment/app/y;

    invoke-direct {v0}, Landroidx/fragment/app/y;-><init>()V

    throw v0
.end method

.method public final w(ILjava/lang/String;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;
    .locals 26

    move-object/from16 v7, p0

    move/from16 v6, p1

    move-object/from16 v5, p2

    move/from16 v15, p1

    new-instance v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v8, v4

    iget-object v3, v7, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyGroupId()I

    move-result v9

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v10

    iget v11, v7, Ljf/q;->L:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-virtual/range {p0 .. p0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x7f38

    const/16 v25, 0x0

    invoke-direct/range {v8 .. v25}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v1, v7, Ljf/q;->n:Landroid/content/Context;

    iget-object v2, v7, Ljf/q;->D:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, "insert workspace page data "

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object/from16 v0, p0

    move-object v12, v3

    move-object v3, v8

    move-object v8, v4

    move-object v4, v9

    move-object v9, v5

    move v5, v10

    move v10, v6

    move-object v6, v11

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    const/4 v0, -0x1

    if-le v10, v0, :cond_1

    invoke-virtual/range {p0 .. p0}, Ljf/q;->n()Landroid/util/SparseIntArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    invoke-virtual {v0, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    invoke-virtual {v0, v2}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v4

    if-lt v3, v10, :cond_0

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v7, v4, v3, v9}, Ljf/q;->H(IILjava/lang/String;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-interface {v12, v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItemGroup(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    return-object v8
.end method

.method public final x(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/ArrayList;)Z
    .locals 12

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    :cond_0
    iget-object v3, p0, Ljf/q;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    const-string v5, "[workspace] duplication check, "

    iget-object v6, p0, Ljf/q;->J:Ljava/util/List;

    iget-object v7, p0, Ljf/q;->K:Ljava/util/List;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x30

    const/4 v11, 0x0

    move-object v4, p1

    invoke-static/range {v3 .. v11}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getValidComponentKey$default(Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    if-nez v0, :cond_1

    return v2

    :cond_1
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "duplicated item "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object p0, p0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_2
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return v2
.end method

.method public final y(Lcom/honeyspace/sdk/database/entity/ItemData;)Z
    .locals 2

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->STACKED_WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq p1, v0, :cond_0

    iget-boolean p0, p0, Ljf/q;->G:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final z(Lcom/honeyspace/sdk/database/entity/ItemData;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v2

    if-eqz v2, :cond_c

    iget-boolean v2, v0, Ljf/q;->G:Z

    if-nez v2, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual/range {p0 .. p0}, Ljf/q;->l()Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "makeNewMultiDisplayPosition : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Ljf/q;->I()Z

    move-result v3

    const/4 v4, 0x0

    iget-object v0, v0, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const/4 v5, -0x1

    if-eqz v3, :cond_6

    new-instance v3, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewMultiDisplayPositionId()I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v8

    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v10

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v11

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v12

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v13

    const/4 v14, 0x0

    const/16 v15, 0x80

    const/16 v16, 0x0

    move-object v6, v3

    invoke-direct/range {v6 .. v16}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    invoke-virtual {v1, v3}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->setMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    move-object v0, v4

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v0

    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v6

    if-ge v0, v6, :cond_4

    move-object v4, v2

    move v0, v6

    :cond_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3

    :goto_0
    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    goto :goto_1

    :cond_5
    move v0, v5

    :goto_1
    invoke-virtual {v1, v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    invoke-virtual {v1, v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionX(I)V

    invoke-virtual {v1, v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPositionY(I)V

    goto :goto_3

    :cond_6
    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewMultiDisplayPositionId()I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v8

    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v10

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_7

    goto :goto_2

    :cond_7
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_2

    :cond_8
    move-object v2, v4

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v2

    :cond_9
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v6

    if-ge v2, v6, :cond_a

    move-object v4, v3

    move v2, v6

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_9

    :goto_2
    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz v4, :cond_b

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v5

    :cond_b
    move v11, v5

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v14, 0x0

    const/16 v15, 0x80

    const/16 v16, 0x0

    new-instance v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-object v6, v0

    invoke-direct/range {v6 .. v16}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    invoke-virtual {v1, v0}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->setMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_c
    :goto_3
    return-void
.end method
