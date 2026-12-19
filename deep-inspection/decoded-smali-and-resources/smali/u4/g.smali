.class public final Lu4/g;
.super Lu4/p;
.source "SourceFile"


# instance fields
.field public A:Z

.field public B:I

.field public C:I

.field public final s:Lu4/q;

.field public final t:Landroid/os/Bundle;

.field public u:Landroid/content/ComponentName;

.field public v:I

.field public w:I

.field public x:I

.field public y:Ljava/lang/String;

.field public z:Z


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    iput-object p1, p0, Lu4/g;->s:Lu4/q;

    iput-object p2, p0, Lu4/g;->t:Landroid/os/Bundle;

    const/4 p1, -0x1

    iput p1, p0, Lu4/g;->v:I

    iput p1, p0, Lu4/g;->w:I

    iput p1, p0, Lu4/g;->x:I

    const-string p2, ""

    iput-object p2, p0, Lu4/g;->y:Ljava/lang/String;

    const/4 p2, 0x1

    iput-boolean p2, p0, Lu4/g;->z:Z

    iput-boolean p2, p0, Lu4/g;->A:Z

    iput p1, p0, Lu4/g;->B:I

    iput p1, p0, Lu4/g;->C:I

    const-string p1, "add_post_position_item"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    iput p2, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 5

    const/4 v0, -0x4

    iget-object v1, p0, Lu4/g;->t:Landroid/os/Bundle;

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lu4/p;->j()Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    :cond_1
    const-string v2, "component"

    const-class v3, Landroid/content/ComponentName;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ComponentName;

    iput-object v2, p0, Lu4/g;->u:Landroid/content/ComponentName;

    if-nez v2, :cond_2

    const-string v1, "component name is null"

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    return v0

    :cond_2
    const-string v2, "page"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lu4/g;->v:I

    const-string v2, "screenType"

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lu4/g;->B:I

    const-string v2, "type"

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lu4/g;->C:I

    iget v4, p0, Lu4/g;->v:I

    if-eq v4, v3, :cond_5

    iget v4, p0, Lu4/g;->B:I

    if-eq v4, v3, :cond_5

    if-ne v2, v3, :cond_3

    goto :goto_0

    :cond_3
    const-string v0, "coordination_position"

    const-class v2, Landroid/graphics/Point;

    invoke-virtual {v1, v0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Point;

    iget v2, p0, Lu4/g;->v:I

    if-eq v2, v3, :cond_4

    if-eqz v0, :cond_4

    iget v2, v0, Landroid/graphics/Point;->x:I

    iput v2, p0, Lu4/g;->w:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    iput v0, p0, Lu4/g;->x:I

    :cond_4
    const-string v0, "target_apps_screen"

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lu4/g;->A:Z

    const-string v0, "folder_name"

    const-string v3, ""

    invoke-virtual {v1, v0, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "param.getString(KEY_FOLDER_NAME, \"\")"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lu4/g;->y:Ljava/lang/String;

    const-string v0, "preloaded_folder"

    invoke-virtual {v1, v0, v2}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lu4/g;->z:Z

    const/4 p0, 0x0

    return p0

    :cond_5
    :goto_0
    return v0
.end method

.method public final l()V
    .locals 40

    move-object/from16 v0, p0

    iget-object v1, v0, Lu4/g;->s:Lu4/q;

    check-cast v1, Lu4/n;

    iget-object v1, v1, Lu4/n;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    if-eqz v1, :cond_3

    iget-object v2, v0, Lu4/g;->u:Landroid/content/ComponentName;

    if-eqz v2, :cond_2

    iget-boolean v3, v0, Lu4/g;->A:Z

    const-string v4, "it.flattenToShortString()"

    if-eqz v3, :cond_0

    new-instance v3, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v7, v0, Lu4/g;->z:Z

    iget-object v8, v0, Lu4/g;->y:Ljava/lang/String;

    iget v9, v0, Lu4/g;->v:I

    const/4 v10, 0x0

    const/16 v11, 0x10

    const/4 v12, 0x0

    move-object v5, v3

    invoke-direct/range {v5 .. v12}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;-><init>(Ljava/lang/String;ZLjava/lang/String;IZILkotlin/jvm/internal/f;)V

    invoke-interface {v1, v3}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->insert(Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;)V

    goto/16 :goto_0

    :cond_0
    iget v3, v0, Lu4/g;->B:I

    sget-object v5, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v5

    if-ne v3, v5, :cond_1

    new-instance v3, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;

    move-object v6, v3

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v2

    move-object v7, v2

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v8, v0, Lu4/g;->C:I

    const/4 v9, 0x1

    iget-object v10, v0, Lu4/g;->y:Ljava/lang/String;

    const/4 v11, 0x0

    const/4 v12, 0x0

    iget v13, v0, Lu4/g;->v:I

    iget v14, v0, Lu4/g;->w:I

    iget v15, v0, Lu4/g;->x:I

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x3e30

    const/16 v22, 0x0

    invoke-direct/range {v6 .. v22}, Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;-><init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZILkotlin/jvm/internal/f;)V

    invoke-interface {v1, v3}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->insert(Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;)V

    goto :goto_0

    :cond_1
    new-instance v3, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    move-object/from16 v23, v3

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v24, v2

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v2, v0, Lu4/g;->C:I

    move/from16 v25, v2

    const/16 v26, 0x1

    iget-object v2, v0, Lu4/g;->y:Ljava/lang/String;

    move-object/from16 v27, v2

    const/16 v28, 0x0

    const/16 v29, 0x0

    iget v2, v0, Lu4/g;->v:I

    move/from16 v30, v2

    iget v2, v0, Lu4/g;->w:I

    move/from16 v31, v2

    iget v0, v0, Lu4/g;->x:I

    move/from16 v32, v0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x3e30

    const/16 v39, 0x0

    invoke-direct/range {v23 .. v39}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;-><init>(Ljava/lang/String;IZLjava/lang/String;ZZIIIIILjava/lang/String;[BZILkotlin/jvm/internal/f;)V

    invoke-interface {v1, v3}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->insert(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V

    :cond_2
    :goto_0
    return-void

    :cond_3
    const-string v0, "postPositionDataSource"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method
