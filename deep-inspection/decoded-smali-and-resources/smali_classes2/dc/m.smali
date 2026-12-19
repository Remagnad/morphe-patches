.class public final Ldc/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgc/a;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public A:I

.field public B:Ljava/util/List;

.field public C:Ljava/util/List;

.field public D:Z

.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final i:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final j:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

.field public final k:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

.field public final l:Lcom/honeyspace/ui/common/model/AppItemCreator;

.field public final m:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public final n:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public final o:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final p:Lcom/honeyspace/ui/common/model/HiddenEventOperator;

.field public final q:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final r:Lcom/honeyspace/ui/common/model/ChangeMessage;

.field public final s:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public final t:Lcom/honeyspace/ui/common/model/StkOperator;

.field public final u:Lcom/honeyspace/sdk/database/DataSanitizer;

.field public final v:Lcom/honeyspace/sdk/source/AppTimerDataSource;

.field public final w:Lkotlinx/coroutines/CoroutineScope;

.field public final x:Lcom/honeyspace/sdk/HoneySharedData;

.field public final y:Ljava/lang/String;

.field public final z:Lkotlinx/coroutines/flow/Flow;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/ui/common/model/HiddenEventOperator;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/ui/common/model/ChangeMessage;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/sdk/database/DataSanitizer;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 16
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/sdk/HoneySystemSource;",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            "Lcom/honeyspace/ui/common/model/IconItemDataCreator;",
            "Lcom/honeyspace/sdk/source/HoneySpacePackageSource;",
            "Lcom/honeyspace/ui/common/model/AppItemCreator;",
            "Lcom/honeyspace/sdk/source/ShortcutDataSource;",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            "Lcom/honeyspace/sdk/source/PreferenceDataSource;",
            "Lcom/honeyspace/ui/common/model/HiddenEventOperator<",
            "Lfc/c;",
            ">;",
            "Lcom/honeyspace/common/utils/CoverSyncHelper;",
            "Lcom/honeyspace/ui/common/model/ChangeMessage;",
            "Lcom/honeyspace/sdk/source/DeviceStatusSource;",
            "Lcom/honeyspace/ui/common/model/StkOperator;",
            "Lcom/honeyspace/sdk/database/DataSanitizer;",
            "Lcom/honeyspace/sdk/source/AppTimerDataSource;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    move-object/from16 v15, p15

    move-object/from16 v0, p16

    const-string v0, "context"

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

    const-string v0, "shortcutDataSource"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceInfo"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hiddenEventOperator"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "changeMessage"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stkOperator"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dataSanitizer"

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appTimerDataSource"

    move-object/from16 v15, p16

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    move-object/from16 v15, p17

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    move-object/from16 v15, p18

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v0, p0

    move-object/from16 v15, p16

    iput-object v1, v0, Ldc/m;->e:Landroid/content/Context;

    iput-object v2, v0, Ldc/m;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v3, v0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object v4, v0, Ldc/m;->j:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iput-object v5, v0, Ldc/m;->k:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    iput-object v6, v0, Ldc/m;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iput-object v7, v0, Ldc/m;->m:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object v8, v0, Ldc/m;->n:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object v9, v0, Ldc/m;->o:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v10, v0, Ldc/m;->p:Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    iput-object v11, v0, Ldc/m;->q:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iput-object v12, v0, Ldc/m;->r:Lcom/honeyspace/ui/common/model/ChangeMessage;

    iput-object v13, v0, Ldc/m;->s:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v14, v0, Ldc/m;->t:Lcom/honeyspace/ui/common/model/StkOperator;

    move-object/from16 v1, p15

    iput-object v1, v0, Ldc/m;->u:Lcom/honeyspace/sdk/database/DataSanitizer;

    iput-object v15, v0, Ldc/m;->v:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    move-object/from16 v1, p17

    move-object/from16 v3, p18

    iput-object v1, v0, Ldc/m;->w:Lkotlinx/coroutines/CoroutineScope;

    iput-object v3, v0, Ldc/m;->x:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "HotseatRepositoryImpl"

    iput-object v1, v0, Ldc/m;->y:Ljava/lang/String;

    invoke-interface/range {p2 .. p2}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PackageSource;->getPackageUpdateEvent()Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    iput-object v1, v0, Ldc/m;->z:Lkotlinx/coroutines/flow/Flow;

    const/4 v1, -0x1

    iput v1, v0, Ldc/m;->A:I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Ldc/m;->B:Ljava/util/List;

    sget-object v1, Lnm/o;->e:Lnm/o;

    iput-object v1, v0, Ldc/m;->C:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a(Lfc/i;Ljava/lang/String;)V
    .locals 6

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    iget-object v1, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v2, p0, Ldc/m;->n:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {p1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Ldc/m;->t:Lcom/honeyspace/ui/common/model/StkOperator;

    invoke-virtual {v2, p1}, Lcom/honeyspace/ui/common/model/StkOperator;->isStk(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v3, p1, v0}, Lcom/honeyspace/ui/common/model/StkOperator;->backupStkPosition(Lcom/honeyspace/sdk/HoneyType;Ljava/lang/String;Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_1
    const-string p1, "(Hotseat) "

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object p1

    sget-object p2, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne p1, p2, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result p1

    iget-object v0, p0, Ldc/m;->w:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Ldc/l;

    const/4 p2, 0x0

    invoke-direct {v3, p0, p1, p2}, Ldc/l;-><init>(Ldc/m;ILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2
    return-void
.end method

.method public final b()Ljava/util/List;
    .locals 4

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Ldc/m;->n:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ldc/m;->c()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    :cond_2
    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0, v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    xor-int/2addr v2, v3

    if-eqz v2, :cond_3

    invoke-static {v0}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v0

    invoke-interface {p0, v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_1
    sget-object p0, Lnm/o;->e:Lnm/o;

    return-object p0
.end method

.method public final c()Lcom/honeyspace/sdk/database/field/DisplayType;
    .locals 3

    iget-object v0, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget v1, p0, Ldc/m;->A:I

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object p0, p0, Ldc/m;->q:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public final d(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    instance-of v0, p2, Ldc/d;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Ldc/d;

    iget v1, v0, Ldc/d;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldc/d;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldc/d;

    invoke-direct {v0, p0, p2}, Ldc/d;-><init>(Ldc/m;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Ldc/d;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v9

    iget v1, v0, Ldc/d;->j:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_2

    if-ne v1, v2, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_1
    iget-object p0, v0, Ldc/d;->e:Ljava/util/ArrayList;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p2, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p1

    if-eqz p1, :cond_b

    iget-object v1, p0, Ldc/m;->k:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getActiveItems()Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v5

    iput-object v5, p0, Ldc/m;->B:Ljava/util/List;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Ldc/m;->C:Ljava/util/List;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v1

    sget-object v5, Ldc/a;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v5, v1

    if-eq v1, v4, :cond_9

    if-eq v1, v3, :cond_8

    const/4 v3, 0x4

    if-eq v1, v2, :cond_6

    if-eq v1, v3, :cond_5

    const/4 v0, 0x5

    if-eq v1, v0, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result p0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invalid hotseat item, id : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " / type : "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p1, p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-object v10

    :cond_4
    invoke-virtual {p0}, Ldc/m;->c()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p2

    invoke-virtual {p0, p1, v12, v11, p2}, Ldc/m;->m(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ZLcom/honeyspace/sdk/database/field/DisplayType;)V

    goto/16 :goto_3

    :cond_5
    iput-object v12, v0, Ldc/d;->e:Ljava/util/ArrayList;

    iput v2, v0, Ldc/d;->j:I

    const/4 v4, 0x0

    invoke-virtual {p0}, Ldc/m;->c()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v5

    move-object v1, p0

    move-object v2, p1

    move-object v3, v12

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Ldc/m;->k(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v9, :cond_a

    return-object v9

    :cond_6
    invoke-virtual {p0}, Ldc/m;->c()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p2

    new-instance v0, Ldc/j;

    invoke-direct {v0, p0, p1, v3}, Ldc/j;-><init>(Ldc/m;Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    iget-object v1, p0, Ldc/m;->e:Landroid/content/Context;

    invoke-static {p1, v1, v0}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_3

    :cond_7
    new-instance v1, Lfc/h;

    invoke-virtual {p0, p1, v11, p2}, Ldc/m;->f(Lcom/honeyspace/sdk/database/entity/ItemData;ZLcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result p0

    invoke-direct {v1, v0, p0}, Lfc/h;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;I)V

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    iget v4, p0, Ldc/m;->A:I

    iput-object v12, v0, Ldc/d;->e:Ljava/util/ArrayList;

    iput v3, v0, Ldc/d;->j:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {p0}, Ldc/m;->c()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, v12

    move-object v8, v0

    invoke-virtual/range {v1 .. v8}, Ldc/m;->l(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;IZZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v9, :cond_a

    return-object v9

    :cond_9
    iput-object v12, v0, Ldc/d;->e:Ljava/util/ArrayList;

    iput v4, v0, Ldc/d;->j:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {p0}, Ldc/m;->c()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, v12

    move-object v7, v0

    invoke-virtual/range {v1 .. v7}, Ldc/m;->j(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ZZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v9, :cond_a

    return-object v9

    :cond_a
    move-object p0, v12

    :goto_2
    move-object v12, p0

    :goto_3
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result p0

    if-eqz p0, :cond_b

    invoke-interface {v12, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_b
    return-object v10
.end method

.method public final e(Landroid/content/ComponentName;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p3, Ldc/e;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Ldc/e;

    iget v1, v0, Ldc/e;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldc/e;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldc/e;

    invoke-direct {v0, p0, p3}, Ldc/e;-><init>(Ldc/m;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    iget-object p3, v6, Ldc/e;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v6, Ldc/e;->k:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v2, :cond_1

    iget-object p2, v6, Ldc/e;->h:Landroid/os/UserHandle;

    iget-object p1, v6, Ldc/e;->e:Landroid/content/ComponentName;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object p3, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget v1, p0, Ldc/m;->A:I

    iget-object v3, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3, p3, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object p3

    iget v5, p0, Ldc/m;->A:I

    iput-object p1, v6, Ldc/e;->e:Landroid/content/ComponentName;

    iput-object p2, v6, Ldc/e;->h:Landroid/os/UserHandle;

    iput v2, v6, Ldc/e;->k:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p3

    invoke-virtual/range {v1 .. v6}, Ldc/m;->i(Ljava/util/List;ZZILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    check-cast p3, Ljava/util/List;

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_4
    :goto_2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfc/i;

    instance-of v1, v0, Lfc/c;

    if-eqz v1, :cond_4

    move-object v1, v0

    check-cast v1, Lfc/c;

    iget-object v2, v1, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_5
    const/4 v3, 0x0

    :goto_3
    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v1, v1, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_6
    return-object p0
.end method

.method public final f(Lcom/honeyspace/sdk/database/entity/ItemData;ZLcom/honeyspace/sdk/database/field/DisplayType;)I
    .locals 1

    if-nez p2, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne p3, v0, :cond_0

    iget-object p3, p0, Ldc/m;->n:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {p3}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result p3

    if-nez p3, :cond_1

    :cond_0
    sget-object p3, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p3}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result p3

    if-eqz p3, :cond_2

    if-eqz p2, :cond_2

    iget-object p0, p0, Ldc/m;->q:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object p0

    sget-object p2, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-eq p0, p2, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getRank()I

    move-result p0

    return p0

    :cond_3
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result p0

    return p0
.end method

.method public final g(Landroid/content/ComponentName;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p3, Ldc/f;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Ldc/f;

    iget v1, v0, Ldc/f;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldc/f;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldc/f;

    invoke-direct {v0, p0, p3}, Ldc/f;-><init>(Ldc/m;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    iget-object p3, v6, Ldc/f;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v6, Ldc/f;->k:I

    const/4 v7, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v7, :cond_1

    iget-object p2, v6, Ldc/f;->h:Landroid/os/UserHandle;

    iget-object p1, v6, Ldc/f;->e:Landroid/content/ComponentName;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object p3, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget v1, p0, Ldc/m;->A:I

    iget-object v2, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v2, p3, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v2

    iget v5, p0, Ldc/m;->A:I

    iput-object p1, v6, Ldc/f;->e:Landroid/content/ComponentName;

    iput-object p2, v6, Ldc/f;->h:Landroid/os/UserHandle;

    iput v7, v6, Ldc/f;->k:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Ldc/m;->i(Ljava/util/List;ZZILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    check-cast p3, Ljava/util/List;

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    const/4 v0, 0x0

    if-eqz p3, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    move-object v1, p3

    check-cast v1, Lfc/i;

    instance-of v2, v1, Lfc/c;

    if-eqz v2, :cond_6

    check-cast v1, Lfc/c;

    iget-object v2, v1, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    :cond_5
    invoke-static {v2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, v1, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    move v0, v7

    goto :goto_2

    :cond_6
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_4

    move-object v0, p3

    :cond_7
    check-cast v0, Lfc/i;

    return-object v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ldc/m;->y:Ljava/lang/String;

    return-object p0
.end method

.method public final h(ILfc/i;)I
    .locals 6

    const-string v0, "item"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    invoke-static {p2, v0, p1}, Lhi/a;->k1(Lfc/i;II)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object v0, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldc/m;->n:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, p1}, Ldc/m;->n(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_0
    instance-of v0, p2, Lfc/e;

    if-eqz v0, :cond_1

    check-cast p2, Lfc/e;

    invoke-virtual {p2}, Lfc/e;->e()Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getUser()Landroid/os/UserHandle;

    move-result-object p2

    invoke-virtual {p2}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result p2

    iget-object v0, p0, Ldc/m;->w:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Ldc/l;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p2, v4}, Ldc/l;-><init>(Ldc/m;ILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result p0

    return p0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public final i(Ljava/util/List;ZZILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 37

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    instance-of v2, v1, Ldc/g;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Ldc/g;

    iget v3, v2, Ldc/g;->q:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Ldc/g;->q:I

    goto :goto_0

    :cond_0
    new-instance v2, Ldc/g;

    invoke-direct {v2, v0, v1}, Ldc/g;-><init>(Ldc/m;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Ldc/g;->o:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Ldc/g;->q:I

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x3

    const/4 v8, 0x1

    if-eqz v4, :cond_3

    if-eq v4, v8, :cond_2

    if-eq v4, v6, :cond_2

    if-ne v4, v7, :cond_1

    iget v0, v2, Ldc/g;->n:I

    iget v4, v2, Ldc/g;->m:I

    iget-boolean v9, v2, Ldc/g;->l:Z

    iget-boolean v10, v2, Ldc/g;->k:Z

    iget-object v11, v2, Ldc/g;->j:Ljava/util/Iterator;

    iget-object v12, v2, Ldc/g;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v13, v2, Ldc/g;->h:Ljava/util/List;

    iget-object v14, v2, Ldc/g;->e:Ldc/m;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move v5, v7

    goto/16 :goto_4

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v2, Ldc/g;->n:I

    iget v4, v2, Ldc/g;->m:I

    iget-boolean v9, v2, Ldc/g;->l:Z

    iget-boolean v10, v2, Ldc/g;->k:Z

    iget-object v11, v2, Ldc/g;->j:Ljava/util/Iterator;

    iget-object v12, v2, Ldc/g;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v13, v2, Ldc/g;->h:Ljava/util/List;

    iget-object v14, v2, Ldc/g;->e:Ldc/m;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move v5, v7

    goto/16 :goto_6

    :cond_3
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v0, Ldc/m;->o:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHotseatCount()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    iget-object v9, v0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    move/from16 v10, p4

    invoke-interface {v9, v10}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v9

    if-eqz v9, :cond_4

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v9

    if-nez v9, :cond_5

    :cond_4
    const/4 v9, 0x0

    iget-object v11, v0, Ldc/m;->q:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v11, v5, v8, v9}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v9

    :cond_5
    new-instance v11, Lhb/a0;

    const/4 v12, 0x6

    invoke-direct {v11, v12}, Lhb/a0;-><init>(I)V

    move-object/from16 v12, p1

    invoke-static {v12, v11}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move-object v14, v1

    move-object v15, v9

    move/from16 v1, p2

    move-object v9, v3

    move-object v3, v2

    move/from16 v2, p3

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_11

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v5

    sget-object v13, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-eq v5, v13, :cond_6

    iget-object v5, v0, Ldc/m;->p:Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    iget-object v13, v0, Ldc/m;->n:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v13}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v13

    invoke-virtual {v5, v12, v13}, Lcom/honeyspace/ui/common/model/HiddenEventOperator;->updateHiddenItemContainer(Lcom/honeyspace/sdk/database/entity/ItemData;Z)V

    goto/16 :goto_3

    :cond_6
    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v5

    if-lt v5, v4, :cond_7

    iget-object v5, v0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v7, "exceed max count ( "

    invoke-direct {v13, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " )"

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v12, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v5

    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v5, v7, :cond_9

    sget-object v5, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v7

    iget-object v12, v0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v12, v5, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemData;

    const-string v13, "exceed max count - folder child"

    invoke-interface {v12, v7, v13}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v5

    sget-object v7, Ldc/a;->a:[I

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aget v5, v7, v5

    if-eq v5, v8, :cond_f

    if-eq v5, v6, :cond_e

    const/4 v7, 0x4

    const/4 v13, 0x3

    if-eq v5, v13, :cond_c

    if-eq v5, v7, :cond_a

    const/4 v7, 0x5

    if-eq v5, v7, :cond_8

    iget-object v5, v0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v7

    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v13

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v6, "invalid hotseat item, id : "

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " / type : "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v12, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    invoke-virtual {v0, v12, v14, v2, v15}, Ldc/m;->m(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ZLcom/honeyspace/sdk/database/field/DisplayType;)V

    :cond_9
    :goto_3
    const/4 v5, 0x3

    goto :goto_5

    :cond_a
    iput-object v0, v3, Ldc/g;->e:Ldc/m;

    iput-object v14, v3, Ldc/g;->h:Ljava/util/List;

    iput-object v15, v3, Ldc/g;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v11, v3, Ldc/g;->j:Ljava/util/Iterator;

    iput-boolean v1, v3, Ldc/g;->k:Z

    iput-boolean v2, v3, Ldc/g;->l:Z

    iput v10, v3, Ldc/g;->m:I

    iput v4, v3, Ldc/g;->n:I

    const/4 v5, 0x3

    iput v5, v3, Ldc/g;->q:I

    move-object/from16 p0, v0

    move-object/from16 p1, v12

    move-object/from16 p2, v14

    move/from16 p3, v2

    move-object/from16 p4, v15

    move-object/from16 p5, v3

    invoke-virtual/range {p0 .. p5}, Ldc/m;->k(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v9, :cond_b

    return-object v9

    :cond_b
    move-object v13, v14

    move-object v12, v15

    move-object v14, v0

    move v0, v4

    move v4, v10

    move v10, v1

    move-object/from16 v36, v9

    move v9, v2

    move-object v2, v3

    move-object/from16 v3, v36

    :goto_4
    move-object v15, v12

    const/4 v6, 0x2

    goto/16 :goto_7

    :cond_c
    move v5, v13

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Ldc/j;

    invoke-direct {v6, v0, v12, v7}, Ldc/j;-><init>(Ldc/m;Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    iget-object v7, v0, Ldc/m;->e:Landroid/content/Context;

    invoke-static {v12, v7, v6}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v6

    if-nez v6, :cond_d

    goto :goto_5

    :cond_d
    new-instance v7, Lfc/h;

    invoke-virtual {v0, v12, v2, v15}, Ldc/m;->f(Lcom/honeyspace/sdk/database/entity/ItemData;ZLcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v8

    invoke-direct {v7, v6, v8}, Lfc/h;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;I)V

    invoke-interface {v14, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5
    const/4 v6, 0x2

    goto/16 :goto_8

    :cond_e
    const/4 v5, 0x3

    iput-object v0, v3, Ldc/g;->e:Ldc/m;

    iput-object v14, v3, Ldc/g;->h:Ljava/util/List;

    iput-object v15, v3, Ldc/g;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v11, v3, Ldc/g;->j:Ljava/util/Iterator;

    iput-boolean v1, v3, Ldc/g;->k:Z

    iput-boolean v2, v3, Ldc/g;->l:Z

    iput v10, v3, Ldc/g;->m:I

    iput v4, v3, Ldc/g;->n:I

    const/4 v6, 0x2

    iput v6, v3, Ldc/g;->q:I

    move-object v7, v12

    move-object v12, v0

    move-object v13, v7

    move-object v8, v14

    move-object v7, v15

    move v15, v10

    move/from16 v16, v1

    move/from16 v17, v2

    move-object/from16 v18, v7

    move-object/from16 v19, v3

    invoke-virtual/range {v12 .. v19}, Ldc/m;->l(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;IZZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v9, :cond_10

    return-object v9

    :cond_f
    move-object v7, v12

    move-object v8, v14

    const/4 v5, 0x3

    iput-object v0, v3, Ldc/g;->e:Ldc/m;

    iput-object v8, v3, Ldc/g;->h:Ljava/util/List;

    iput-object v15, v3, Ldc/g;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v11, v3, Ldc/g;->j:Ljava/util/Iterator;

    iput-boolean v1, v3, Ldc/g;->k:Z

    iput-boolean v2, v3, Ldc/g;->l:Z

    iput v10, v3, Ldc/g;->m:I

    iput v4, v3, Ldc/g;->n:I

    const/4 v12, 0x1

    iput v12, v3, Ldc/g;->q:I

    move-object v12, v0

    move-object v13, v7

    move-object v7, v15

    move v15, v1

    move/from16 v16, v2

    move-object/from16 v17, v7

    move-object/from16 v18, v3

    invoke-virtual/range {v12 .. v18}, Ldc/m;->j(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ZZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v9, :cond_10

    return-object v9

    :cond_10
    move-object v14, v0

    move v0, v4

    move-object v12, v7

    move-object v13, v8

    move v4, v10

    move v10, v1

    move-object/from16 v36, v9

    move v9, v2

    move-object v2, v3

    move-object/from16 v3, v36

    :goto_6
    move-object v15, v12

    :goto_7
    move v1, v10

    move v10, v4

    move v4, v0

    move-object v0, v14

    move-object v14, v13

    move-object/from16 v36, v3

    move-object v3, v2

    move v2, v9

    move-object/from16 v9, v36

    :goto_8
    move v7, v5

    const/4 v5, 0x0

    const/4 v8, 0x1

    goto/16 :goto_1

    :cond_11
    move-object v8, v14

    iget-object v1, v0, Ldc/m;->n:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v1

    if-nez v1, :cond_12

    iget-object v1, v0, Ldc/m;->o:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getAppsButton()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_12

    new-instance v1, Lfc/d;

    new-instance v2, Lcom/honeyspace/sdk/source/entity/AppsButtonItem;

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x1fff

    const/16 v35, 0x0

    move-object/from16 v20, v2

    invoke-direct/range {v20 .. v35}, Lcom/honeyspace/sdk/source/entity/AppsButtonItem;-><init>(ILandroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroidx/lifecycle/MutableLiveData;Landroid/graphics/Bitmap;ILkotlin/jvm/internal/f;)V

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    invoke-direct {v1, v2, v3}, Lfc/d;-><init>(Lcom/honeyspace/sdk/source/entity/AppsButtonItem;I)V

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_12
    iget-boolean v1, v0, Ldc/m;->D:Z

    if-eqz v1, :cond_13

    iget-object v1, v0, Ldc/m;->r:Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-virtual {v0}, Ldc/m;->c()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/model/ChangeMessage;->setHotseatCompleted(Lcom/honeyspace/sdk/database/field/DisplayType;)V

    const/4 v1, 0x0

    iput-boolean v1, v0, Ldc/m;->D:Z

    :cond_13
    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_14

    new-instance v0, Lhb/a0;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lhb/a0;-><init>(I)V

    invoke-static {v8, v0}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_14
    return-object v8
.end method

.method public final j(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ZZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v14, p1

    move-object/from16 v1, p6

    instance-of v2, v1, Ldc/h;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Ldc/h;

    iget v3, v2, Ldc/h;->n:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Ldc/h;->n:I

    goto :goto_0

    :cond_0
    new-instance v2, Ldc/h;

    invoke-direct {v2, v0, v1}, Ldc/h;-><init>(Ldc/m;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v11, v2

    iget-object v1, v11, Ldc/h;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    iget v2, v11, Ldc/h;->n:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-boolean v0, v11, Ldc/h;->k:Z

    iget-object v2, v11, Ldc/h;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v3, v11, Ldc/h;->i:Ljava/util/List;

    iget-object v4, v11, Ldc/h;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v5, v11, Ldc/h;->e:Ldc/m;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v14, v4

    move-object v4, v1

    move v1, v0

    move-object v0, v5

    goto/16 :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean v1, v0, Ldc/m;->D:Z

    if-eqz v1, :cond_3

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/ui/common/model/ChangeMessage;->Companion:Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;->getCOMPONENT_NAME_SM()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v1, v4, v5}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "changeMessage(), component change from SM to AM"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;->getCOMPONENT_NAME_AM()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setComponent(Ljava/lang/String;)V

    iget-object v1, v0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1, v14}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_3
    iget-object v2, v0, Ldc/m;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    const-string v4, "hotseat"

    iget-object v5, v0, Ldc/m;->B:Ljava/util/List;

    iget-object v6, v0, Ldc/m;->C:Ljava/util/List;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v12, 0xf0

    iput-object v0, v11, Ldc/h;->e:Ldc/m;

    iput-object v14, v11, Ldc/h;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v13, p2

    iput-object v13, v11, Ldc/h;->i:Ljava/util/List;

    move-object/from16 v1, p5

    iput-object v1, v11, Ldc/h;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    move/from16 v13, p4

    iput-boolean v13, v11, Ldc/h;->k:Z

    iput v3, v11, Ldc/h;->n:I

    const/16 v16, 0x0

    move-object/from16 v1, p1

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move v7, v8

    move v8, v9

    move v9, v10

    move/from16 v10, p3

    move-object/from16 v13, v16

    invoke-static/range {v1 .. v13}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toApp$default(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Lum/c;ZZZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v15, :cond_4

    return-object v15

    :cond_4
    move-object/from16 v3, p2

    move-object/from16 v2, p5

    move-object v4, v1

    move/from16 v1, p4

    :goto_1
    check-cast v4, Lcom/honeyspace/sdk/source/entity/AppItem;

    sget-object v5, Lmm/n;->a:Lmm/n;

    if-nez v4, :cond_5

    return-object v5

    :cond_5
    sget-object v6, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {v14}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRestored()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isPromisedState(I)Z

    move-result v6

    if-eqz v6, :cond_6

    iget-object v6, v0, Ldc/m;->B:Ljava/util/List;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    sget-object v6, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v7

    invoke-virtual {v14, v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRestored(I)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    iget-object v6, v0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v6, v14}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_6
    new-instance v6, Lfc/c;

    invoke-virtual {v0, v14, v1, v2}, Ldc/m;->f(Lcom/honeyspace/sdk/database/entity/ItemData;ZLcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v0

    invoke-direct {v6, v4, v0}, Lfc/c;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;I)V

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v5
.end method

.method public final k(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p5, Ldc/i;

    if-eqz v0, :cond_0

    move-object v0, p5

    check-cast v0, Ldc/i;

    iget v1, v0, Ldc/i;->n:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldc/i;->n:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldc/i;

    invoke-direct {v0, p0, p5}, Ldc/i;-><init>(Ldc/m;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v7, v0

    iget-object p5, v7, Ldc/i;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v7, Ldc/i;->n:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v2, :cond_1

    iget-boolean p3, v7, Ldc/i;->k:Z

    iget-object p4, v7, Ldc/i;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object p2, v7, Ldc/i;->i:Ljava/util/List;

    iget-object p1, v7, Ldc/i;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object p0, v7, Ldc/i;->e:Ldc/m;

    invoke-static {p5}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p5}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p5, p0, Ldc/m;->e:Landroid/content/Context;

    iget-object v3, p0, Ldc/m;->m:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v4, p0, Ldc/m;->v:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v1, p0, Ldc/m;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v5

    new-instance v6, Ldc/j;

    const/4 v1, 0x0

    invoke-direct {v6, p0, p1, v1}, Ldc/j;-><init>(Ldc/m;Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    iput-object p0, v7, Ldc/i;->e:Ldc/m;

    iput-object p1, v7, Ldc/i;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object p2, v7, Ldc/i;->i:Ljava/util/List;

    iput-object p4, v7, Ldc/i;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-boolean p3, v7, Ldc/i;->k:Z

    iput v2, v7, Ldc/i;->n:I

    move-object v1, p1

    move-object v2, p5

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toDeepShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lcom/honeyspace/sdk/source/PackageSource;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p5

    if-ne p5, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    check-cast p5, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    sget-object v0, Lmm/n;->a:Lmm/n;

    if-nez p5, :cond_4

    return-object v0

    :cond_4
    new-instance v1, Lfc/e;

    invoke-virtual {p0, p1, p3, p4}, Ldc/m;->f(Lcom/honeyspace/sdk/database/entity/ItemData;ZLcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result p0

    invoke-direct {v1, p5, p0}, Lfc/e;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;I)V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public final l(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;IZZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 44

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    instance-of v7, v6, Ldc/k;

    if-eqz v7, :cond_0

    move-object v7, v6

    check-cast v7, Ldc/k;

    iget v8, v7, Ldc/k;->s:I

    const/high16 v9, -0x80000000

    and-int v10, v8, v9

    if-eqz v10, :cond_0

    sub-int/2addr v8, v9

    iput v8, v7, Ldc/k;->s:I

    goto :goto_0

    :cond_0
    new-instance v7, Ldc/k;

    invoke-direct {v7, v0, v6}, Ldc/k;-><init>(Ldc/m;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v6, v7, Ldc/k;->q:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    iget v8, v7, Ldc/k;->s:I

    sget-object v16, Lmm/n;->a:Lmm/n;

    const/4 v11, 0x2

    const/4 v12, 0x3

    const/4 v13, 0x4

    const/4 v14, 0x1

    const-string v9, "final item folder in hotseat"

    const-string v10, "empty folder in hotseat"

    if-eqz v8, :cond_5

    if-eq v8, v14, :cond_4

    if-eq v8, v11, :cond_3

    if-eq v8, v12, :cond_2

    if-ne v8, v13, :cond_1

    iget v0, v7, Ldc/k;->n:I

    iget-boolean v1, v7, Ldc/k;->p:Z

    iget-boolean v2, v7, Ldc/k;->o:Z

    iget-object v3, v7, Ldc/k;->m:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v4, v7, Ldc/k;->l:Ljava/util/Iterator;

    iget-object v5, v7, Ldc/k;->k:Ljava/util/Map;

    iget-object v8, v7, Ldc/k;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v9, v7, Ldc/k;->i:Ljava/util/List;

    iget-object v11, v7, Ldc/k;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v13, v7, Ldc/k;->e:Ldc/m;

    invoke-static {v6}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v7, Ldc/k;->n:I

    iget-boolean v1, v7, Ldc/k;->p:Z

    iget-boolean v2, v7, Ldc/k;->o:Z

    iget-object v3, v7, Ldc/k;->m:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v4, v7, Ldc/k;->l:Ljava/util/Iterator;

    iget-object v5, v7, Ldc/k;->k:Ljava/util/Map;

    iget-object v8, v7, Ldc/k;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v9, v7, Ldc/k;->i:Ljava/util/List;

    iget-object v11, v7, Ldc/k;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v13, v7, Ldc/k;->e:Ldc/m;

    invoke-static {v6}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_9

    :cond_3
    iget-boolean v0, v7, Ldc/k;->o:Z

    iget v1, v7, Ldc/k;->n:I

    iget-object v2, v7, Ldc/k;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v3, v7, Ldc/k;->i:Ljava/util/List;

    iget-object v4, v7, Ldc/k;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v5, v7, Ldc/k;->e:Ldc/m;

    invoke-static {v6}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v7, v6

    move-object v6, v9

    move-object/from16 v43, v4

    move v4, v0

    move-object v0, v5

    move-object v5, v2

    move-object v2, v3

    move v3, v1

    move-object/from16 v1, v43

    goto/16 :goto_d

    :cond_4
    iget-boolean v0, v7, Ldc/k;->o:Z

    iget v1, v7, Ldc/k;->n:I

    iget-object v2, v7, Ldc/k;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v3, v7, Ldc/k;->i:Ljava/util/List;

    iget-object v4, v7, Ldc/k;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v5, v7, Ldc/k;->e:Ldc/m;

    invoke-static {v6}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v8, v6

    move-object v6, v9

    move-object/from16 v43, v4

    move v4, v0

    move-object v0, v5

    move-object v5, v2

    move-object v2, v3

    move v3, v1

    move-object/from16 v1, v43

    goto/16 :goto_f

    :cond_5
    invoke-static {v6}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v6, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v6}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sget-object v8, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v11

    iget-object v13, v0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v13, v8, v11}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v12

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v14

    move-object/from16 v28, v8

    new-instance v8, Ljava/lang/StringBuilder;

    move-object/from16 v29, v10

    const-string v10, "invalid folder children, id : "

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " / type : "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v10

    sget-object v12, Ldc/a;->a:[I

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    aget v10, v12, v10

    const/4 v12, 0x1

    if-eq v10, v12, :cond_a

    const/4 v12, 0x3

    if-eq v10, v12, :cond_7

    const/4 v12, 0x4

    if-eq v10, v12, :cond_7

    const/4 v12, 0x5

    if-eq v10, v12, :cond_6

    invoke-interface {v13, v11, v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_4

    :cond_6
    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_b

    invoke-interface {v13, v11, v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_4

    :cond_7
    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_9

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_8

    goto :goto_2

    :cond_8
    const/4 v10, 0x0

    goto :goto_3

    :cond_9
    :goto_2
    const/4 v10, 0x1

    :goto_3
    if-eqz v10, :cond_b

    invoke-interface {v13, v11, v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_4

    :cond_a
    iget-object v8, v0, Ldc/m;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " folder children"

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    iget-object v10, v0, Ldc/m;->B:Ljava/util/List;

    iget-object v12, v0, Ldc/m;->C:Ljava/util/List;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x30

    const/16 v27, 0x0

    move-object/from16 v19, v8

    move-object/from16 v20, v11

    move-object/from16 v22, v10

    move-object/from16 v23, v12

    invoke-static/range {v19 .. v27}, Lcom/honeyspace/ui/common/model/AppItemCreator;->getValidComponentKey$default(Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v8

    if-nez v8, :cond_b

    goto :goto_4

    :cond_b
    invoke-virtual {v6, v11}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :goto_4
    move-object/from16 v8, v28

    move-object/from16 v10, v29

    const/4 v12, 0x3

    const/4 v14, 0x1

    goto/16 :goto_1

    :cond_c
    move-object/from16 v29, v10

    invoke-virtual {v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v8

    if-eqz v8, :cond_26

    const/4 v10, 0x1

    if-eq v8, v10, :cond_1a

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v3

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "load folder data "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v8, Lhb/a0;

    const/4 v9, 0x7

    invoke-direct {v8, v9}, Lhb/a0;-><init>(I)V

    invoke-static {v6, v8}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move/from16 v11, p4

    move v12, v4

    move-object v13, v5

    move-object v14, v6

    move-object v10, v7

    move-object v8, v15

    move-object/from16 v9, v29

    move-object v15, v3

    const/4 v3, 0x0

    :goto_5
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_18

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v7, v3, 0x1

    if-ltz v3, :cond_17

    move-object v6, v4

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v4

    if-eq v4, v3, :cond_d

    invoke-virtual {v6, v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object v3, v0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    :cond_d
    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v3

    sget-object v4, Ldc/a;->a:[I

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    aget v3, v4, v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_14

    const/4 v4, 0x3

    if-eq v3, v4, :cond_12

    const/4 v4, 0x4

    if-eq v3, v4, :cond_10

    const/4 v4, 0x5

    if-eq v3, v4, :cond_e

    iget-object v3, v0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    const-string v4, "item is wrong type"

    invoke-interface {v3, v6, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    move-object/from16 v27, v9

    goto/16 :goto_8

    :cond_e
    iget-object v3, v0, Ldc/m;->e:Landroid/content/Context;

    iget-object v4, v0, Ldc/m;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v21

    iget-object v4, v0, Ldc/m;->v:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v5, v0, Ldc/m;->s:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-object/from16 v27, v9

    const/4 v9, 0x1

    invoke-interface {v5, v9}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v5

    if-eqz v5, :cond_f

    if-nez v12, :cond_f

    const/16 v23, 0x1

    goto :goto_6

    :cond_f
    const/16 v23, 0x0

    :goto_6
    const/16 v24, 0x0

    const/16 v25, 0x10

    const/16 v26, 0x0

    move-object/from16 v19, v6

    move-object/from16 v20, v3

    move-object/from16 v22, v4

    invoke-static/range {v19 .. v26}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toPairAppsShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/PackageSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;ZLum/c;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v3

    if-nez v3, :cond_13

    goto/16 :goto_8

    :cond_10
    move-object/from16 v27, v9

    iget-object v3, v0, Ldc/m;->e:Landroid/content/Context;

    iget-object v4, v0, Ldc/m;->m:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v5, v0, Ldc/m;->v:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v9, v0, Ldc/m;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v9}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v9

    move-object/from16 v19, v8

    new-instance v8, Ldc/j;

    move-object/from16 p4, v9

    const/4 v9, 0x1

    invoke-direct {v8, v0, v6, v9}, Ldc/j;-><init>(Ldc/m;Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    iput-object v0, v10, Ldc/k;->e:Ldc/m;

    iput-object v1, v10, Ldc/k;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object v2, v10, Ldc/k;->i:Ljava/util/List;

    iput-object v13, v10, Ldc/k;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v15, v10, Ldc/k;->k:Ljava/util/Map;

    iput-object v14, v10, Ldc/k;->l:Ljava/util/Iterator;

    iput-object v6, v10, Ldc/k;->m:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-boolean v11, v10, Ldc/k;->o:Z

    iput-boolean v12, v10, Ldc/k;->p:Z

    iput v7, v10, Ldc/k;->n:I

    const/4 v9, 0x4

    iput v9, v10, Ldc/k;->s:I

    move-object/from16 p0, v6

    move-object/from16 p1, v3

    move-object/from16 p2, v4

    move-object/from16 p3, v5

    move-object/from16 p5, v8

    move-object/from16 p6, v10

    invoke-static/range {p0 .. p6}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toDeepShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lcom/honeyspace/sdk/source/PackageSource;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v8, v19

    if-ne v3, v8, :cond_11

    return-object v8

    :cond_11
    move-object v9, v2

    move v2, v11

    move-object v4, v14

    move-object v5, v15

    move-object v11, v1

    move-object v15, v8

    move v1, v12

    move-object v8, v13

    move-object v13, v0

    move v0, v7

    move-object v7, v10

    move-object/from16 v10, v27

    move-object/from16 v43, v6

    move-object v6, v3

    move-object/from16 v3, v43

    :goto_7
    check-cast v6, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-nez v6, :cond_16

    move v3, v0

    move v12, v1

    move-object v14, v4

    move-object v1, v11

    move-object v0, v13

    move v11, v2

    move-object v13, v8

    move-object v2, v9

    move-object v9, v10

    move-object v8, v15

    move-object v15, v5

    move-object v10, v7

    goto/16 :goto_5

    :cond_12
    move-object/from16 v27, v9

    iget-object v3, v0, Ldc/m;->e:Landroid/content/Context;

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-static {v6, v3, v4, v5, v4}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v3

    if-nez v3, :cond_13

    :goto_8
    move-object/from16 v9, v27

    goto/16 :goto_b

    :cond_13
    move-object/from16 v9, v27

    goto/16 :goto_a

    :cond_14
    move-object/from16 v27, v9

    iget-object v4, v0, Ldc/m;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    const/4 v5, 0x0

    const/4 v9, 0x1

    const/16 v19, 0x2

    const/16 v20, 0x0

    iput-object v0, v10, Ldc/k;->e:Ldc/m;

    iput-object v1, v10, Ldc/k;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object v2, v10, Ldc/k;->i:Ljava/util/List;

    iput-object v13, v10, Ldc/k;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v15, v10, Ldc/k;->k:Ljava/util/Map;

    iput-object v14, v10, Ldc/k;->l:Ljava/util/Iterator;

    iput-object v6, v10, Ldc/k;->m:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-boolean v11, v10, Ldc/k;->o:Z

    iput-boolean v12, v10, Ldc/k;->p:Z

    iput v7, v10, Ldc/k;->n:I

    const/4 v3, 0x3

    iput v3, v10, Ldc/k;->s:I

    move-object v3, v6

    move-object/from16 v21, v6

    move v6, v9

    move/from16 v22, v7

    move v7, v11

    move-object v9, v8

    move-object v8, v10

    move-object/from16 v42, v9

    move-object/from16 v41, v27

    move/from16 v9, v19

    move-object/from16 v19, v10

    move-object/from16 v10, v20

    invoke-static/range {v3 .. v10}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toApp$default(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Lum/c;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v3, v42

    if-ne v6, v3, :cond_15

    return-object v3

    :cond_15
    move-object v9, v2

    move v2, v11

    move-object v8, v13

    move-object v4, v14

    move-object v5, v15

    move-object/from16 v7, v19

    move-object/from16 v10, v41

    move-object v13, v0

    move-object v11, v1

    move-object v15, v3

    move v1, v12

    move-object/from16 v3, v21

    move/from16 v0, v22

    :goto_9
    check-cast v6, Lcom/honeyspace/sdk/source/entity/IconItem;

    :cond_16
    move v12, v1

    move-object v14, v4

    move-object v1, v11

    move v11, v2

    move-object v2, v9

    move-object v9, v10

    move-object v10, v7

    move v7, v0

    move-object v0, v13

    move-object v13, v8

    move-object v8, v15

    move-object v15, v5

    move-object/from16 v43, v6

    move-object v6, v3

    move-object/from16 v3, v43

    :goto_a
    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v4

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v15, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] Folder Child : "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_b
    move v3, v7

    goto/16 :goto_5

    :cond_17
    invoke-static {}, Luh/a;->k0()V

    const/4 v0, 0x0

    throw v0

    :cond_18
    move-object/from16 v41, v9

    invoke-interface {v15}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_19

    iget-object v0, v0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-object/from16 v9, v41

    invoke-interface {v0, v1, v9}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-object v16

    :cond_19
    new-instance v3, Lfc/f;

    iget-object v4, v0, Ldc/m;->j:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v29

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getColor()I

    move-result v30

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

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

    move-object/from16 v28, v4

    move-object/from16 v35, v15

    invoke-static/range {v28 .. v40}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createFolderItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/IconStyle;ILjava/util/Map;ILum/c;Lum/e;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v4

    invoke-virtual {v0, v1, v12, v13}, Ldc/m;->f(Lcom/honeyspace/sdk/database/entity/ItemData;ZLcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v1

    invoke-direct {v3, v4, v1}, Lfc/f;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;I)V

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_12

    :cond_1a
    const/4 v14, 0x0

    invoke-virtual {v6, v14}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v8

    sget-object v10, Ldc/a;->a:[I

    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    aget v8, v10, v8

    const/4 v10, 0x1

    if-eq v8, v10, :cond_23

    const/4 v10, 0x3

    if-eq v8, v10, :cond_21

    iget-object v10, v0, Ldc/m;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    const/4 v11, 0x4

    if-eq v8, v11, :cond_1e

    const/4 v11, 0x5

    if-eq v8, v11, :cond_1b

    const-string v0, "final item is wrong type"

    invoke-interface {v13, v6, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    invoke-interface {v13, v1, v9}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-object v16

    :cond_1b
    iget-object v7, v0, Ldc/m;->e:Landroid/content/Context;

    invoke-interface {v10}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v21

    iget-object v8, v0, Ldc/m;->v:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v10, v0, Ldc/m;->s:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    const/4 v11, 0x1

    invoke-interface {v10, v11}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v10

    if-eqz v10, :cond_1c

    if-nez v4, :cond_1c

    const/16 v23, 0x1

    goto :goto_c

    :cond_1c
    move/from16 v23, v14

    :goto_c
    new-instance v10, Ldc/j;

    const/4 v11, 0x2

    invoke-direct {v10, v0, v6, v11}, Ldc/j;-><init>(Ldc/m;Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move-object/from16 v22, v8

    move-object/from16 v24, v10

    invoke-static/range {v19 .. v24}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toPairAppsShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/PackageSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;ZLum/c;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v6

    if-nez v6, :cond_1d

    return-object v16

    :cond_1d
    new-instance v7, Lfc/g;

    invoke-virtual {v0, v1, v4, v5}, Ldc/m;->f(Lcom/honeyspace/sdk/database/entity/ItemData;ZLcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v5

    invoke-direct {v7, v6, v5}, Lfc/g;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;I)V

    move-object v6, v9

    goto/16 :goto_10

    :cond_1e
    iget-object v11, v0, Ldc/m;->e:Landroid/content/Context;

    iget-object v12, v0, Ldc/m;->m:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v13, v0, Ldc/m;->v:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    invoke-interface {v10}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v17

    new-instance v10, Lg1/l;

    const/4 v8, 0x5

    invoke-direct {v10, v0, v6, v8, v1}, Lg1/l;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object v0, v7, Ldc/k;->e:Ldc/m;

    iput-object v1, v7, Ldc/k;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object v2, v7, Ldc/k;->i:Ljava/util/List;

    iput-object v5, v7, Ldc/k;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput v3, v7, Ldc/k;->n:I

    iput-boolean v4, v7, Ldc/k;->o:Z

    const/4 v8, 0x2

    iput v8, v7, Ldc/k;->s:I

    move-object v8, v6

    move-object v6, v9

    move-object v9, v11

    move-object/from16 v18, v10

    move-object v10, v12

    move-object v11, v13

    move-object/from16 v12, v17

    move-object/from16 v13, v18

    move-object v14, v7

    invoke-static/range {v8 .. v14}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toDeepShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lcom/honeyspace/sdk/source/PackageSource;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v15, :cond_1f

    return-object v15

    :cond_1f
    :goto_d
    check-cast v7, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-nez v7, :cond_20

    return-object v16

    :cond_20
    new-instance v8, Lfc/e;

    invoke-virtual {v0, v1, v4, v5}, Ldc/m;->f(Lcom/honeyspace/sdk/database/entity/ItemData;ZLcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v5

    invoke-direct {v8, v7, v5}, Lfc/e;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;I)V

    move-object v14, v6

    goto :goto_e

    :cond_21
    move-object v14, v9

    iget-object v7, v0, Ldc/m;->e:Landroid/content/Context;

    const/4 v8, 0x0

    const/4 v9, 0x2

    invoke-static {v6, v7, v8, v9, v8}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toShortcut$default(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v6

    if-nez v6, :cond_22

    return-object v16

    :cond_22
    new-instance v8, Lfc/h;

    invoke-virtual {v0, v1, v4, v5}, Ldc/m;->f(Lcom/honeyspace/sdk/database/entity/ItemData;ZLcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v5

    invoke-direct {v8, v6, v5}, Lfc/h;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;I)V

    :goto_e
    move-object v7, v8

    move-object v6, v14

    goto :goto_10

    :cond_23
    move-object v14, v9

    iget-object v9, v0, Ldc/m;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v17, 0x6

    const/16 v18, 0x0

    iput-object v0, v7, Ldc/k;->e:Ldc/m;

    iput-object v1, v7, Ldc/k;->h:Lcom/honeyspace/sdk/database/entity/ItemData;

    iput-object v2, v7, Ldc/k;->i:Ljava/util/List;

    iput-object v5, v7, Ldc/k;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput v3, v7, Ldc/k;->n:I

    iput-boolean v4, v7, Ldc/k;->o:Z

    const/4 v8, 0x1

    iput v8, v7, Ldc/k;->s:I

    move-object v8, v6

    move/from16 v12, p4

    move-object v13, v7

    move-object v6, v14

    move/from16 v14, v17

    move-object v7, v15

    move-object/from16 v15, v18

    invoke-static/range {v8 .. v15}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toApp$default(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/ui/common/model/AppItemCreator;Lum/c;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v7, :cond_24

    return-object v7

    :cond_24
    :goto_f
    check-cast v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0, v1, v4, v5}, Ldc/m;->f(Lcom/honeyspace/sdk/database/entity/ItemData;ZLcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v5

    new-instance v7, Lfc/c;

    invoke-direct {v7, v8, v5}, Lfc/c;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;I)V

    :goto_10
    sget-object v5, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v5

    if-eqz v5, :cond_25

    iget-object v5, v0, Ldc/m;->n:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v5}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v5

    if-eqz v5, :cond_25

    if-eqz v4, :cond_25

    invoke-virtual {v7}, Lfc/i;->c()I

    move-result v4

    invoke-virtual {v0}, Ldc/m;->c()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v5

    invoke-static {v0, v7, v3, v4, v5}, Luh/a;->p0(Lgc/a;Lfc/i;IILcom/honeyspace/sdk/database/field/DisplayType;)V

    goto :goto_11

    :cond_25
    const/16 v4, 0xc

    const/4 v5, 0x0

    invoke-static {v0, v7, v3, v5, v4}, Luh/a;->o0(Lgc/a;Lfc/i;III)V

    :goto_11
    iget-object v0, v0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v0, v1, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    move-object v3, v7

    :goto_12
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v16

    :cond_26
    move-object/from16 v0, v29

    invoke-interface {v13, v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-object v16
.end method

.method public final m(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ZLcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 6

    iget-object v1, p0, Ldc/m;->e:Landroid/content/Context;

    iget-object v0, p0, Ldc/m;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v2

    iget-object v3, p0, Ldc/m;->v:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v0, p0, Ldc/m;->s:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    const/4 v4, 0x1

    invoke-interface {v0, v4}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    move v4, v0

    :goto_0
    new-instance v5, Ldc/j;

    const/4 v0, 0x3

    invoke-direct {v5, p0, p1, v0}, Ldc/j;-><init>(Ldc/m;Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toPairAppsShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lcom/honeyspace/sdk/source/PackageSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;ZLum/c;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    new-instance v1, Lfc/g;

    invoke-virtual {p0, p1, p3, p4}, Ldc/m;->f(Lcom/honeyspace/sdk/database/entity/ItemData;ZLcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result p0

    invoke-direct {v1, v0, p0}, Lfc/g;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;I)V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final n(Lcom/honeyspace/sdk/database/entity/ItemData;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v2

    if-eqz v2, :cond_d

    iget-object v2, v0, Ldc/m;->n:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual/range {p0 .. p0}, Ldc/m;->b()Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "makeNewMultiDisplayPosition : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Ldc/m;->c()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v3, v4, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    const/4 v4, -0x1

    const/4 v5, 0x0

    iget-object v0, v0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz v3, :cond_7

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

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v14

    const/16 v15, 0x60

    const/16 v16, 0x0

    move-object v6, v3

    invoke-direct/range {v6 .. v16}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    invoke-virtual {v1, v3}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->setMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    move-object v0, v5

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v0

    :cond_4
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v6

    if-ge v0, v6, :cond_5

    move-object v5, v2

    move v0, v6

    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_4

    :goto_1
    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    :cond_6
    invoke-virtual {v1, v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    goto :goto_3

    :cond_7
    invoke-interface {v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewMultiDisplayPositionId()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v7

    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v8

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v9

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_2

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_9

    goto :goto_2

    :cond_9
    move-object v2, v5

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v2

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v10

    if-ge v2, v10, :cond_b

    move-object v5, v3

    move v2, v10

    :cond_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_a

    :goto_2
    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz v5, :cond_c

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    :cond_c
    move v10, v4

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0xe0

    const/4 v15, 0x0

    new-instance v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-object v5, v0

    invoke-direct/range {v5 .. v15}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    invoke-virtual {v1, v0}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->setMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_d
    :goto_3
    return-void
.end method

.method public final o(Lcom/honeyspace/sdk/database/field/HiddenType;Ljava/util/List;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 3

    iget-object p0, p0, Ldc/m;->x:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "HideApps"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p0

    sget-object v0, Lmm/n;->a:Lmm/n;

    if-eqz p0, :cond_0

    new-instance v1, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {v1, p1, v2, p2}, Lcom/honeyspace/sdk/source/entity/HideAppsSharedEventData;-><init>(Lcom/honeyspace/sdk/database/field/HiddenType;Ljava/util/List;Ljava/util/List;)V

    invoke-interface {p0, v1, p3}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public final p(Lfc/i;IILcom/honeyspace/sdk/database/field/ContainerType;)V
    .locals 8

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "containerType"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    iget-object v1, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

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

    invoke-virtual/range {v2 .. v7}, Ldc/m;->q(Lcom/honeyspace/sdk/database/entity/ItemData;Lfc/i;IILcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    return-void
.end method

.method public final q(Lcom/honeyspace/sdk/database/entity/ItemData;Lfc/i;IILcom/honeyspace/sdk/database/field/ContainerType;)V
    .locals 10

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-eq p4, v1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lfc/i;->c()I

    move-result p4

    goto :goto_0

    :cond_1
    move p4, v0

    :goto_0
    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v2

    if-eqz v2, :cond_12

    iget-object v2, p0, Ldc/m;->n:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v2

    iget-object v3, p0, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-nez v2, :cond_2

    invoke-virtual {p0, p1}, Ldc/m;->n(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-interface {v3, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    :cond_2
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v2

    sget-object v4, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v2, v4, :cond_a

    sget-object v2, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne p5, v2, :cond_a

    invoke-virtual {p0}, Ldc/m;->b()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_3

    move-object v4, v5

    goto :goto_1

    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_4

    goto :goto_1

    :cond_4
    move-object v7, v4

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v7

    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v9

    if-ge v7, v9, :cond_6

    move-object v4, v8

    move v7, v9

    :cond_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_5

    :goto_1
    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz v4, :cond_7

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v2

    goto :goto_2

    :cond_7
    move v2, v1

    :goto_2
    invoke-virtual {p0}, Ldc/m;->c()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    sget-object v7, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v4, v7, :cond_8

    move v4, v6

    goto :goto_3

    :cond_8
    move v4, v0

    :goto_3
    if-eqz v4, :cond_9

    invoke-virtual {p1, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    invoke-virtual {p1, v1, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setPosition(II)V

    goto :goto_4

    :cond_9
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v4

    if-eqz v4, :cond_a

    invoke-virtual {v4, v2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerId(I)V

    invoke-virtual {v4, v1, v1}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setPosition(II)V

    :cond_a
    :goto_4
    sget-object v1, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne p5, v1, :cond_10

    invoke-interface {v3, p3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    if-nez v1, :cond_c

    :cond_b
    iget-object p0, p0, Ldc/m;->q:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {p0, v0, v6, v5}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    :cond_c
    sget-object p0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v1, p0, :cond_d

    move v0, v6

    :cond_d
    if-eqz v0, :cond_10

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p0

    if-nez p0, :cond_e

    goto :goto_5

    :cond_e
    invoke-virtual {p0, p3}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerId(I)V

    :goto_5
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p0

    if-nez p0, :cond_f

    goto :goto_6

    :cond_f
    invoke-virtual {p0, p4}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setRank(I)V

    goto :goto_6

    :cond_10
    invoke-virtual {p1, p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    invoke-virtual {p1, p4}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    :goto_6
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p0

    if-nez p0, :cond_11

    goto :goto_7

    :cond_11
    invoke-virtual {p0, p5}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    goto :goto_7

    :cond_12
    invoke-virtual {p1, p4}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    invoke-virtual {p1, p3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    :goto_7
    invoke-virtual {p1, p5}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    instance-of p0, p2, Lfc/c;

    if-eqz p0, :cond_13

    check-cast p2, Lfc/c;

    iget-object p0, p2, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->toStringWithoutUserInfo()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setComponent(Ljava/lang/String;)V

    :cond_13
    return-void
.end method
