.class public final Lha/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Z

.field public final i:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final j:Lha/o;

.field public final k:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public final l:Landroid/graphics/Point;

.field public final m:Ljava/lang/String;

.field public final n:Lmm/j;

.field public final o:Lmm/j;

.field public final p:Lha/n;

.field public q:Ljava/lang/Integer;

.field public r:Lcom/honeyspace/sdk/source/entity/IconStyle;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZLcom/honeyspace/common/utils/CoverSyncHelper;Lha/o;Lcom/honeyspace/sdk/source/DeviceStatusSource;Landroid/graphics/Point;IZLcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v1, p4

    move-object/from16 v2, p5

    move-object/from16 v12, p6

    move-object/from16 v8, p9

    const-string v3, "context"

    invoke-static {v9, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "coverSyncHelper"

    invoke-static {v11, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "deviceStatusSource"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "taskbarUtil"

    invoke-static {v8, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v9, v0, Lha/q;->e:Landroid/content/Context;

    iput-boolean v10, v0, Lha/q;->h:Z

    iput-object v11, v0, Lha/q;->i:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iput-object v1, v0, Lha/q;->j:Lha/o;

    iput-object v2, v0, Lha/q;->k:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v12, v0, Lha/q;->l:Landroid/graphics/Point;

    const-string v3, "ApplistLayoutStyle"

    iput-object v3, v0, Lha/q;->m:Ljava/lang/String;

    new-instance v3, Lha/p;

    const/4 v13, 0x1

    invoke-direct {v3, v0, v13}, Lha/p;-><init>(Lha/q;I)V

    invoke-static {v3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v3

    iput-object v3, v0, Lha/q;->n:Lmm/j;

    new-instance v3, Lha/p;

    const/4 v14, 0x0

    invoke-direct {v3, v0, v14}, Lha/p;-><init>(Lha/q;I)V

    invoke-static {v3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v3

    iput-object v3, v0, Lha/q;->o:Lmm/j;

    sget-object v3, Lha/o;->h:Lha/o;

    if-ne v1, v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeIncludeCutout()Landroid/graphics/Point;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Point;->x:I

    goto :goto_0

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Point;->x:I

    :goto_0
    if-ne v1, v3, :cond_2

    if-eqz p8, :cond_1

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v3

    invoke-virtual {v8, v9}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result v5

    sub-int/2addr v3, v5

    goto :goto_1

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeIncludeCutout()Landroid/graphics/Point;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Point;->y:I

    goto :goto_1

    :cond_2
    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Point;->y:I

    :goto_1
    move v5, v3

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    const/4 v3, 0x4

    const/4 v15, 0x2

    const/4 v6, 0x6

    const/4 v7, 0x3

    if-ne v10, v13, :cond_9

    invoke-virtual/range {p4 .. p4}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    if-eqz v8, :cond_8

    if-eq v8, v13, :cond_7

    if-eq v8, v15, :cond_4

    if-ne v8, v7, :cond_3

    goto/16 :goto_2

    :cond_3
    new-instance v0, Landroidx/fragment/app/y;

    invoke-direct {v0}, Landroidx/fragment/app/y;-><init>()V

    throw v0

    :cond_4
    invoke-interface {v2, v10}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v2

    if-eqz v2, :cond_5

    new-instance v8, Lha/u;

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    new-instance v7, Landroidx/appcompat/widget/j4;

    invoke-direct {v7, v1, v14, v13, v15}, Landroidx/appcompat/widget/j4;-><init>(Lha/o;ZZI)V

    move-object v1, v8

    move-object/from16 v2, p1

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object/from16 v7, p6

    invoke-direct/range {v1 .. v7}, Lha/u;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V

    goto/16 :goto_3

    :cond_5
    invoke-virtual {v11, v10}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay(Z)Z

    move-result v2

    if-eqz v2, :cond_6

    new-instance v16, Lha/t;

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    new-instance v7, Landroidx/appcompat/widget/j4;

    invoke-direct {v7, v1, v13, v14, v3}, Landroidx/appcompat/widget/j4;-><init>(Lha/o;ZZI)V

    move-object/from16 v1, v16

    move-object/from16 v2, p1

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lha/t;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;I)V

    move-object/from16 v8, v16

    goto/16 :goto_3

    :cond_6
    new-instance v8, Lha/v;

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v7

    new-instance v3, Landroidx/appcompat/widget/j4;

    invoke-direct {v3, v1, v14, v14, v6}, Landroidx/appcompat/widget/j4;-><init>(Lha/o;ZZI)V

    move-object v1, v8

    move-object/from16 v2, p1

    move-object v6, v3

    move v3, v4

    move v4, v5

    move-object v5, v7

    move-object/from16 v7, p6

    invoke-direct/range {v1 .. v7}, Lha/v;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V

    goto/16 :goto_3

    :cond_7
    new-instance v8, Lha/y;

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v7

    new-instance v3, Landroidx/appcompat/widget/j4;

    invoke-direct {v3, v1, v14, v14, v6}, Landroidx/appcompat/widget/j4;-><init>(Lha/o;ZZI)V

    move-object v1, v8

    move-object/from16 v2, p1

    move-object v6, v3

    move v3, v4

    move v4, v5

    move-object v5, v7

    move-object/from16 v7, p6

    invoke-direct/range {v1 .. v7}, Lha/y;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V

    goto/16 :goto_3

    :cond_8
    :goto_2
    new-instance v8, Lha/w;

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v7

    new-instance v3, Landroidx/appcompat/widget/j4;

    invoke-direct {v3, v1, v14, v14, v6}, Landroidx/appcompat/widget/j4;-><init>(Lha/o;ZZI)V

    move-object v1, v8

    move-object/from16 v2, p1

    move-object v6, v3

    move v3, v4

    move v4, v5

    move-object v5, v7

    move-object/from16 v7, p6

    invoke-direct/range {v1 .. v7}, Lha/w;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V

    goto/16 :goto_3

    :cond_9
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    if-eqz v6, :cond_10

    if-eq v6, v13, :cond_e

    if-eq v6, v15, :cond_b

    if-ne v6, v7, :cond_a

    goto/16 :goto_5

    :cond_a
    new-instance v0, Landroidx/fragment/app/y;

    invoke-direct {v0}, Landroidx/fragment/app/y;-><init>()V

    throw v0

    :cond_b
    invoke-interface {v2, v10}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v2

    if-eqz v2, :cond_c

    new-instance v8, Lha/i;

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    new-instance v7, Landroidx/appcompat/widget/j4;

    invoke-direct {v7, v1, v14, v13, v15}, Landroidx/appcompat/widget/j4;-><init>(Lha/o;ZZI)V

    move-object v1, v8

    move-object/from16 v2, p1

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object/from16 v7, p6

    invoke-direct/range {v1 .. v7}, Lha/i;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V

    goto/16 :goto_3

    :cond_c
    invoke-virtual {v11, v10}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay(Z)Z

    move-result v2

    if-eqz v2, :cond_d

    new-instance v16, Lha/g;

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    new-instance v7, Landroidx/appcompat/widget/j4;

    invoke-direct {v7, v1, v13, v14, v3}, Landroidx/appcompat/widget/j4;-><init>(Lha/o;ZZI)V

    move-object/from16 v1, v16

    move-object/from16 v2, p1

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lha/g;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;I)V

    goto/16 :goto_4

    :cond_d
    new-instance v8, Lha/k;

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    new-instance v7, Landroidx/appcompat/widget/j4;

    const/4 v2, 0x6

    invoke-direct {v7, v1, v14, v14, v2}, Landroidx/appcompat/widget/j4;-><init>(Lha/o;ZZI)V

    move-object v1, v8

    move-object/from16 v2, p1

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object/from16 v7, p6

    invoke-direct/range {v1 .. v7}, Lha/k;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V

    goto :goto_3

    :cond_e
    if-eqz p8, :cond_f

    new-instance v17, Lha/s;

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    new-instance v7, Landroidx/appcompat/widget/j4;

    const/4 v2, 0x6

    invoke-direct {v7, v1, v14, v14, v2}, Landroidx/appcompat/widget/j4;-><init>(Lha/o;ZZI)V

    move-object/from16 v1, v17

    move-object/from16 v2, p1

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object/from16 v7, p6

    move-object/from16 v8, p9

    invoke-direct/range {v1 .. v8}, Lha/s;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    move-object/from16 v8, v17

    goto :goto_3

    :cond_f
    new-instance v8, Lha/d0;

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    new-instance v7, Landroidx/appcompat/widget/j4;

    const/4 v2, 0x6

    invoke-direct {v7, v1, v14, v14, v2}, Landroidx/appcompat/widget/j4;-><init>(Lha/o;ZZI)V

    move-object v1, v8

    move-object/from16 v2, p1

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object/from16 v7, p6

    invoke-direct/range {v1 .. v7}, Lha/d0;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V

    :goto_3
    move-object/from16 v16, v8

    :goto_4
    move-object/from16 v8, v16

    goto :goto_6

    :cond_10
    :goto_5
    new-instance v8, Lha/a0;

    invoke-virtual/range {p0 .. p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v6

    new-instance v7, Landroidx/appcompat/widget/j4;

    const/4 v2, 0x6

    invoke-direct {v7, v1, v14, v14, v2}, Landroidx/appcompat/widget/j4;-><init>(Lha/o;ZZI)V

    move-object v1, v8

    move-object/from16 v2, p1

    move v3, v4

    move v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object/from16 v7, p6

    invoke-direct/range {v1 .. v7}, Lha/a0;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V

    :goto_6
    iput-object v8, v0, Lha/q;->p:Lha/n;

    invoke-virtual/range {p0 .. p1}, Lha/q;->a(Landroid/content/Context;)Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;

    move-result-object v1

    invoke-virtual {v11, v10}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay(Z)Z

    move-result v2

    if-eqz v2, :cond_11

    new-instance v2, Landroid/graphics/Point;

    iget v3, v12, Landroid/graphics/Point;->x:I

    mul-int/2addr v3, v15

    iget v4, v12, Landroid/graphics/Point;->y:I

    invoke-direct {v2, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    move-object v12, v2

    :cond_11
    invoke-virtual {v1, v12, v14}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v1

    new-instance v2, Landroid/graphics/Point;

    invoke-virtual {v8}, Lha/n;->w()I

    move-result v3

    invoke-virtual {v8}, Lha/n;->x()I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setIconPadding(Landroid/graphics/Point;)V

    invoke-virtual {v1, v13}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setApplyThemeLabel(Z)V

    invoke-virtual/range {p0 .. p0}, Lha/q;->b()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v2

    if-nez v2, :cond_12

    invoke-virtual/range {p0 .. p0}, Lha/q;->b()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/source/entity/ThemeItem;->TITLE_BACKGROUND:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {v2, v3}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_12

    invoke-virtual/range {p0 .. p0}, Lha/q;->b()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/source/entity/ThemeItem;->HOME_TITLE_COLOR:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {v2, v3}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadColor(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setTextColor(I)V

    :cond_12
    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, v0, Lha/q;->q:Ljava/lang/Integer;

    iput-object v1, v0, Lha/q;->r:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v10, :cond_14

    invoke-virtual/range {p0 .. p0}, Lha/q;->b()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v2

    if-nez v2, :cond_13

    invoke-virtual/range {p0 .. p0}, Lha/q;->b()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/source/entity/ThemeItem;->TITLE_BACKGROUND:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {v2, v3}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_13

    invoke-virtual/range {p0 .. p0}, Lha/q;->b()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/source/entity/ThemeItem;->HOME_TITLE_COLOR:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadColor(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result v0

    goto :goto_7

    :cond_13
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f060029

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v0

    :goto_7
    invoke-virtual {v1, v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setTextColor(I)V

    :cond_14
    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;
    .locals 2

    iget-object v0, p0, Lha/q;->j:Lha/o;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 p0, 0x3

    if-ne v0, p0, :cond_0

    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_1
    iget-object v0, p0, Lha/q;->k:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-boolean v1, p0, Lha/q;->h:Z

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lha/q;->i:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {p0, v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay(Z)Z

    move-result p0

    if-eqz p0, :cond_3

    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_3
    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_4
    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_5
    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;-><init>(Landroid/content/Context;)V

    :goto_0
    return-object p0
.end method

.method public final b()Lcom/honeyspace/sdk/source/OpenThemeDataSource;
    .locals 0

    iget-object p0, p0, Lha/q;->o:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    return-object p0
.end method

.method public final c()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lha/q;->n:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method

.method public final d()V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateIconStyle() deviceType: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lha/q;->j:Lha/o;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lha/q;->e:Landroid/content/Context;

    invoke-virtual {p0, v0}, Lha/q;->a(Landroid/content/Context;)Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;

    move-result-object v0

    iget-object v1, p0, Lha/q;->i:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-boolean v2, p0, Lha/q;->h:Z

    invoke-virtual {v1, v2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay(Z)Z

    move-result v1

    iget-object v2, p0, Lha/q;->l:Landroid/graphics/Point;

    if-eqz v1, :cond_0

    new-instance v1, Landroid/graphics/Point;

    iget v3, v2, Landroid/graphics/Point;->x:I

    mul-int/lit8 v3, v3, 0x2

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-direct {v1, v3, v2}, Landroid/graphics/Point;-><init>(II)V

    move-object v2, v1

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v2, v1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    new-instance v1, Landroid/graphics/Point;

    iget-object v2, p0, Lha/q;->p:Lha/n;

    invoke-virtual {v2}, Lha/n;->w()I

    move-result v3

    invoke-virtual {v2}, Lha/n;->x()I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setIconPadding(Landroid/graphics/Point;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setApplyThemeLabel(Z)V

    invoke-virtual {p0}, Lha/q;->b()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lha/q;->b()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/source/entity/ThemeItem;->TITLE_BACKGROUND:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {v1, v2}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadDrawable(Lcom/honeyspace/sdk/source/entity/ThemeItem;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lha/q;->b()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/source/entity/ThemeItem;->HOME_TITLE_COLOR:Lcom/honeyspace/sdk/source/entity/ThemeItem;

    invoke-interface {v1, v2}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->loadColor(Lcom/honeyspace/sdk/source/entity/ThemeItem;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setTextColor(I)V

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lha/q;->q:Ljava/lang/Integer;

    iput-object v0, p0, Lha/q;->r:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lha/q;->m:Ljava/lang/String;

    return-object p0
.end method
