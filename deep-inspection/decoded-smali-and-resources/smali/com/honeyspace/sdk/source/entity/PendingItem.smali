.class public final Lcom/honeyspace/sdk/source/entity/PendingItem;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/BaseItem;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;

.field private static final DIVIDER:Ljava/lang/String; = ";"


# instance fields
.field private activityInfo:Landroid/content/pm/LauncherActivityInfo;

.field private cellX:I

.field private cellY:I

.field private final componentName:Landroid/content/ComponentName;

.field private folderTargetView:Landroid/view/View;

.field private final id:I

.field private intent:Landroid/content/Intent;

.field private final isShortcut:Z

.field private pageId:I

.field private rank:I

.field private final spanX:I

.field private final spanY:I

.field private final user:Landroid/os/UserHandle;

.field private widgetFromAddItemActivity:Z

.field private widgetId:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->Companion:Lcom/honeyspace/sdk/source/entity/PendingItem$Companion;

    return-void
.end method

.method public constructor <init>(IZLandroid/content/ComponentName;IILandroid/os/UserHandle;IIIIILandroid/content/Intent;Landroid/content/pm/LauncherActivityInfo;Landroid/view/View;Z)V
    .locals 5

    move-object v0, p0

    move-object v1, p3

    move-object v2, p6

    move-object/from16 v3, p12

    const-string v4, "componentName"

    invoke-static {p3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "user"

    invoke-static {p6, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "intent"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v4, p1

    .line 2
    iput v4, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->id:I

    move v4, p2

    .line 3
    iput-boolean v4, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut:Z

    .line 4
    iput-object v1, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->componentName:Landroid/content/ComponentName;

    move v1, p4

    .line 5
    iput v1, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanX:I

    move v1, p5

    .line 6
    iput v1, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanY:I

    .line 7
    iput-object v2, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->user:Landroid/os/UserHandle;

    move v1, p7

    .line 8
    iput v1, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellX:I

    move v1, p8

    .line 9
    iput v1, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellY:I

    move v1, p9

    .line 10
    iput v1, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->pageId:I

    move v1, p10

    .line 11
    iput v1, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->rank:I

    move/from16 v1, p11

    .line 12
    iput v1, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetId:I

    .line 13
    iput-object v3, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->intent:Landroid/content/Intent;

    move-object/from16 v1, p13

    .line 14
    iput-object v1, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->activityInfo:Landroid/content/pm/LauncherActivityInfo;

    move-object/from16 v1, p14

    .line 15
    iput-object v1, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->folderTargetView:Landroid/view/View;

    move/from16 v1, p15

    .line 16
    iput-boolean v1, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetFromAddItemActivity:Z

    return-void
.end method

.method public synthetic constructor <init>(IZLandroid/content/ComponentName;IILandroid/os/UserHandle;IIIIILandroid/content/Intent;Landroid/content/pm/LauncherActivityInfo;Landroid/view/View;ZILkotlin/jvm/internal/f;)V
    .locals 20

    move/from16 v0, p16

    and-int/lit8 v1, v0, 0x20

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 17
    invoke-static {v2}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object v1

    const-string v3, "semOf(0)"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v10, v1

    goto :goto_0

    :cond_0
    move-object/from16 v10, p6

    :goto_0
    and-int/lit8 v1, v0, 0x40

    const/4 v3, -0x1

    if-eqz v1, :cond_1

    move v11, v3

    goto :goto_1

    :cond_1
    move/from16 v11, p7

    :goto_1
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_2

    move v12, v3

    goto :goto_2

    :cond_2
    move/from16 v12, p8

    :goto_2
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_3

    move v13, v3

    goto :goto_3

    :cond_3
    move/from16 v13, p9

    :goto_3
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_4

    move v14, v3

    goto :goto_4

    :cond_4
    move/from16 v14, p10

    :goto_4
    and-int/lit16 v1, v0, 0x400

    if-eqz v1, :cond_5

    move v15, v3

    goto :goto_5

    :cond_5
    move/from16 v15, p11

    :goto_5
    and-int/lit16 v1, v0, 0x800

    if-eqz v1, :cond_6

    .line 18
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    move-object/from16 v16, v1

    goto :goto_6

    :cond_6
    move-object/from16 v16, p12

    :goto_6
    and-int/lit16 v1, v0, 0x1000

    const/4 v3, 0x0

    if-eqz v1, :cond_7

    move-object/from16 v17, v3

    goto :goto_7

    :cond_7
    move-object/from16 v17, p13

    :goto_7
    and-int/lit16 v1, v0, 0x2000

    if-eqz v1, :cond_8

    move-object/from16 v18, v3

    goto :goto_8

    :cond_8
    move-object/from16 v18, p14

    :goto_8
    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_9

    move/from16 v19, v2

    goto :goto_9

    :cond_9
    move/from16 v19, p15

    :goto_9
    move-object/from16 v4, p0

    move/from16 v5, p1

    move/from16 v6, p2

    move-object/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    .line 19
    invoke-direct/range {v4 .. v19}, Lcom/honeyspace/sdk/source/entity/PendingItem;-><init>(IZLandroid/content/ComponentName;IILandroid/os/UserHandle;IIIIILandroid/content/Intent;Landroid/content/pm/LauncherActivityInfo;Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/PendingItem;IZLandroid/content/ComponentName;IILandroid/os/UserHandle;IIIIILandroid/content/Intent;Landroid/content/pm/LauncherActivityInfo;Landroid/view/View;ZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/PendingItem;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p16

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getId()I

    move-result v2

    goto :goto_0

    :cond_0
    move/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-boolean v3, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut:Z

    goto :goto_1

    :cond_1
    move/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->componentName:Landroid/content/ComponentName;

    goto :goto_2

    :cond_2
    move-object/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget v5, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanX:I

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget v6, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanY:I

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->user:Landroid/os/UserHandle;

    goto :goto_5

    :cond_5
    move-object/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellX:I

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget v9, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellY:I

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget v10, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->pageId:I

    goto :goto_8

    :cond_8
    move/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget v11, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->rank:I

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget v12, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetId:I

    goto :goto_a

    :cond_a
    move/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_b

    iget-object v13, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->intent:Landroid/content/Intent;

    goto :goto_b

    :cond_b
    move-object/from16 v13, p12

    :goto_b
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_c

    iget-object v14, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->activityInfo:Landroid/content/pm/LauncherActivityInfo;

    goto :goto_c

    :cond_c
    move-object/from16 v14, p13

    :goto_c
    and-int/lit16 v15, v1, 0x2000

    if-eqz v15, :cond_d

    iget-object v15, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->folderTargetView:Landroid/view/View;

    goto :goto_d

    :cond_d
    move-object/from16 v15, p14

    :goto_d
    and-int/lit16 v1, v1, 0x4000

    if-eqz v1, :cond_e

    iget-boolean v1, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetFromAddItemActivity:Z

    goto :goto_e

    :cond_e
    move/from16 v1, p15

    :goto_e
    move/from16 p1, v2

    move/from16 p2, v3

    move-object/from16 p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move-object/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move/from16 p10, v11

    move/from16 p11, v12

    move-object/from16 p12, v13

    move-object/from16 p13, v14

    move-object/from16 p14, v15

    move/from16 p15, v1

    invoke-virtual/range {p0 .. p15}, Lcom/honeyspace/sdk/source/entity/PendingItem;->copy(IZLandroid/content/ComponentName;IILandroid/os/UserHandle;IIIIILandroid/content/Intent;Landroid/content/pm/LauncherActivityInfo;Landroid/view/View;Z)Lcom/honeyspace/sdk/source/entity/PendingItem;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getId()I

    move-result p0

    return p0
.end method

.method public final component10()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->rank:I

    return p0
.end method

.method public final component11()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetId:I

    return p0
.end method

.method public final component12()Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->intent:Landroid/content/Intent;

    return-object p0
.end method

.method public final component13()Landroid/content/pm/LauncherActivityInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->activityInfo:Landroid/content/pm/LauncherActivityInfo;

    return-object p0
.end method

.method public final component14()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->folderTargetView:Landroid/view/View;

    return-object p0
.end method

.method public final component15()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetFromAddItemActivity:Z

    return p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut:Z

    return p0
.end method

.method public final component3()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->componentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanX:I

    return p0
.end method

.method public final component5()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanY:I

    return p0
.end method

.method public final component6()Landroid/os/UserHandle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->user:Landroid/os/UserHandle;

    return-object p0
.end method

.method public final component7()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellX:I

    return p0
.end method

.method public final component8()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellY:I

    return p0
.end method

.method public final component9()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->pageId:I

    return p0
.end method

.method public final copy(IZLandroid/content/ComponentName;IILandroid/os/UserHandle;IIIIILandroid/content/Intent;Landroid/content/pm/LauncherActivityInfo;Landroid/view/View;Z)Lcom/honeyspace/sdk/source/entity/PendingItem;
    .locals 17

    const-string v0, "componentName"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "user"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intent"

    move-object/from16 v13, p12

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/sdk/source/entity/PendingItem;

    move-object v1, v0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    move/from16 v16, p15

    invoke-direct/range {v1 .. v16}, Lcom/honeyspace/sdk/source/entity/PendingItem;-><init>(IZLandroid/content/ComponentName;IILandroid/os/UserHandle;IIIIILandroid/content/Intent;Landroid/content/pm/LauncherActivityInfo;Landroid/view/View;Z)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getId()I

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getId()I

    move-result v3

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->componentName:Landroid/content/ComponentName;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->componentName:Landroid/content/ComponentName;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanX:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanX:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanY:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanY:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->user:Landroid/os/UserHandle;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->user:Landroid/os/UserHandle;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellX:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellX:I

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellY:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellY:I

    if-eq v1, v3, :cond_9

    return v2

    :cond_9
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->pageId:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->pageId:I

    if-eq v1, v3, :cond_a

    return v2

    :cond_a
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->rank:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->rank:I

    if-eq v1, v3, :cond_b

    return v2

    :cond_b
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetId:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetId:I

    if-eq v1, v3, :cond_c

    return v2

    :cond_c
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->intent:Landroid/content/Intent;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->intent:Landroid/content/Intent;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    return v2

    :cond_d
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->activityInfo:Landroid/content/pm/LauncherActivityInfo;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->activityInfo:Landroid/content/pm/LauncherActivityInfo;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    return v2

    :cond_e
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->folderTargetView:Landroid/view/View;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->folderTargetView:Landroid/view/View;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    return v2

    :cond_f
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetFromAddItemActivity:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetFromAddItemActivity:Z

    if-eq p0, p1, :cond_10

    return v2

    :cond_10
    return v0
.end method

.method public final getActivityInfo()Landroid/content/pm/LauncherActivityInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->activityInfo:Landroid/content/pm/LauncherActivityInfo;

    return-object p0
.end method

.method public final getCellX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellX:I

    return p0
.end method

.method public final getCellY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellY:I

    return p0
.end method

.method public final getComponentName()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->componentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final getFolderTargetView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->folderTargetView:Landroid/view/View;

    return-object p0
.end method

.method public getId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->id:I

    return p0
.end method

.method public final getIntent()Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->intent:Landroid/content/Intent;

    return-object p0
.end method

.method public final getPageId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->pageId:I

    return p0
.end method

.method public final getRank()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->rank:I

    return p0
.end method

.method public final getSpanX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanX:I

    return p0
.end method

.method public final getSpanY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanY:I

    return p0
.end method

.method public final getUser()Landroid/os/UserHandle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->user:Landroid/os/UserHandle;

    return-object p0
.end method

.method public final getWidgetFromAddItemActivity()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetFromAddItemActivity:Z

    return p0
.end method

.method public final getWidgetId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetId:I

    return p0
.end method

.method public hashCode()I
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v1, v2

    :cond_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanX:I

    const/16 v3, 0x1f

    invoke-static {v0, v1, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanY:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->user:Landroid/os/UserHandle;

    invoke-virtual {v1}, Landroid/os/UserHandle;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellX:I

    invoke-static {v0, v1, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellY:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->pageId:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->rank:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetId:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->intent:Landroid/content/Intent;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->activityInfo:Landroid/content/pm/LauncherActivityInfo;

    const/4 v3, 0x0

    if-nez v0, :cond_1

    move v0, v3

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->folderTargetView:Landroid/view/View;

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetFromAddItemActivity:Z

    if-eqz p0, :cond_3

    goto :goto_2

    :cond_3
    move v2, p0

    :goto_2
    add-int/2addr v1, v2

    return v1
.end method

.method public final isShortcut()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut:Z

    return p0
.end method

.method public final setActivityInfo(Landroid/content/pm/LauncherActivityInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->activityInfo:Landroid/content/pm/LauncherActivityInfo;

    return-void
.end method

.method public final setCellX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellX:I

    return-void
.end method

.method public final setCellY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellY:I

    return-void
.end method

.method public final setFolderTargetView(Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->folderTargetView:Landroid/view/View;

    return-void
.end method

.method public final setIntent(Landroid/content/Intent;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->intent:Landroid/content/Intent;

    return-void
.end method

.method public final setPageId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->pageId:I

    return-void
.end method

.method public final setRank(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->rank:I

    return-void
.end method

.method public final setWidgetFromAddItemActivity(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetFromAddItemActivity:Z

    return-void
.end method

.method public final setWidgetId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetId:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getId()I

    move-result v1

    iget-boolean v2, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut:Z

    iget-object v3, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->componentName:Landroid/content/ComponentName;

    iget v4, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanX:I

    iget v5, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->spanY:I

    iget-object v6, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->user:Landroid/os/UserHandle;

    iget v7, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellX:I

    iget v8, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->cellY:I

    iget v9, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->pageId:I

    iget v10, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->rank:I

    iget v11, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetId:I

    iget-object v12, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->intent:Landroid/content/Intent;

    iget-object v13, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->activityInfo:Landroid/content/pm/LauncherActivityInfo;

    iget-object v14, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->folderTargetView:Landroid/view/View;

    iget-boolean v0, v0, Lcom/honeyspace/sdk/source/entity/PendingItem;->widgetFromAddItemActivity:Z

    new-instance v15, Ljava/lang/StringBuilder;

    move/from16 p0, v0

    const-string v0, "PendingItem(id="

    invoke-direct {v15, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", isShortcut="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", componentName="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", spanX="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", spanY="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", user="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", cellX="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", cellY="

    const-string v1, ", pageId="

    invoke-static {v15, v7, v0, v8, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v0, ", rank="

    const-string v1, ", widgetId="

    invoke-static {v15, v9, v0, v10, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", intent="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", activityInfo="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", folderTargetView="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", widgetFromAddItemActivity="

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    move/from16 v1, p0

    invoke-static {v15, v1, v0}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
