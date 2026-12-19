.class public final Lj8/a;
.super Lj8/e0;
.source "SourceFile"


# instance fields
.field public final A:Ljava/util/ArrayList;

.field public B:I

.field public C:Ljava/lang/String;

.field public D:I

.field public E:I

.field public F:I

.field public final p:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public final q:Ljava/util/HashMap;

.field public final r:Ljava/lang/String;

.field public s:Lcom/honeyspace/data/db/SpaceDB;

.field public t:I

.field public u:I

.field public v:I

.field public w:I

.field public x:I

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/HashMap;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lj8/e0;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lj8/a;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object p3, p0, Lj8/a;->q:Ljava/util/HashMap;

    const-string p1, "ApplistItemRestoreParser"

    iput-object p1, p0, Lj8/a;->r:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lj8/a;->t:I

    iput p1, p0, Lj8/a;->u:I

    iput p1, p0, Lj8/a;->v:I

    iput p1, p0, Lj8/a;->w:I

    iput p1, p0, Lj8/a;->x:I

    iput p1, p0, Lj8/a;->y:I

    iput p1, p0, Lj8/a;->z:I

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lj8/a;->A:Ljava/util/ArrayList;

    iput p1, p0, Lj8/a;->B:I

    const-string p2, ""

    iput-object p2, p0, Lj8/a;->C:Ljava/lang/String;

    iput p1, p0, Lj8/a;->D:I

    iput p1, p0, Lj8/a;->E:I

    iput p1, p0, Lj8/a;->F:I

    return-void
.end method


# virtual methods
.method public final A(Lorg/xmlpull/v1/XmlPullParser;Z)V
    .locals 10

    const-string v0, "screen"

    invoke-static {p0, p1, v0}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    iget v2, p0, Lj8/a;->z:I

    if-eq v2, v0, :cond_1

    invoke-virtual {p0, v0}, Lj8/a;->u(I)V

    :cond_1
    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v2, 0x1

    const/4 v3, 0x0

    iget-object v4, p0, Lj8/a;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    const-string v5, "spaceDB"

    if-ne v4, v0, :cond_3

    iget v0, p0, Lj8/a;->v:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lj8/a;->v:I

    iget v0, p0, Lj8/a;->y:I

    invoke-virtual {p0, p1, v1, v0}, Lj8/e0;->l(Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    iget v6, p0, Lj8/a;->x:I

    add-int/2addr v6, v2

    iput v6, p0, Lj8/a;->x:I

    invoke-virtual {v0, v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object v6, p0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v6

    invoke-virtual {v6, v0}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "[parseFolder] "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_3
    const-string v0, "title"

    invoke-static {p0, p1, v0}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lj8/a;->C:Ljava/lang/String;

    const-string v0, "color"

    invoke-static {p0, p1, v0}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lj8/a;->D:I

    const-string v0, "options"

    invoke-static {p0, p1, v0}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lj8/a;->E:I

    :goto_0
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    :cond_4
    :goto_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_5

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v7

    if-le v7, v0, :cond_d

    :cond_5
    if-eq v6, v2, :cond_d

    const/4 v7, 0x2

    if-eq v6, v7, :cond_6

    goto :goto_1

    :cond_6
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "tag "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v7, "tagName"

    if-eqz p2, :cond_7

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6}, Ldn/n;->x0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_7
    sget-object v8, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    const-string v9, "favorite"

    if-ne v4, v8, :cond_9

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    iget v6, p0, Lj8/a;->v:I

    add-int/2addr v6, v2

    iput v6, p0, Lj8/a;->v:I

    invoke-virtual {p0, v6, v1, p1, v2}, Lj8/e0;->i(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v6

    iget-object v7, p0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v7, :cond_8

    invoke-virtual {v7}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v7

    invoke-virtual {v7, v6}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "[parseFolderChild] "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_8
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_9
    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-virtual {p0, p1, v2}, Lj8/a;->w(Lorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v6

    goto :goto_2

    :cond_a
    move-object v6, v3

    :goto_2
    if-nez v6, :cond_b

    goto :goto_1

    :cond_b
    iget-object v7, p0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v7, :cond_c

    invoke-virtual {v7}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v7

    invoke-virtual {v7, v6}, Lw8/d;->n(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "[parseFolderChildForFront] "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_c
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_d
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lj8/a;->r:Ljava/lang/String;

    return-object p0
.end method

.method public final u(I)V
    .locals 20

    move-object/from16 v0, p0

    iget v1, v0, Lj8/a;->y:I

    add-int/lit8 v1, v1, 0x1

    move v3, v1

    iput v1, v0, Lj8/a;->y:I

    move/from16 v1, p1

    iput v1, v0, Lj8/a;->z:I

    new-instance v1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v2, v1

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->PAGE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v4

    iget v5, v0, Lj8/a;->u:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget v9, v0, Lj8/a;->z:I

    iget-object v10, v0, Lj8/a;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x7f38

    const/16 v19, 0x0

    invoke-direct/range {v2 .. v19}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v2, v0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v2

    invoke-virtual {v2, v1}, Lw8/d;->m(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    const/4 v2, -0x1

    iput v2, v0, Lj8/a;->x:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[addNewApplistPage] "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "spaceDB"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public final v()V
    .locals 36

    move-object/from16 v0, p0

    iget-object v1, v0, Lj8/e0;->m:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->getDataParser()Lcom/honeyspace/sdk/source/DefaultLayoutDataSource;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/DefaultLayoutDataSource;->getHiddenApps()Ljava/util/HashMap;

    move-result-object v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    sget-object v2, Lnm/p;->e:Lnm/p;

    :goto_0
    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->getDataParser()Lcom/honeyspace/sdk/source/DefaultLayoutDataSource;

    move-result-object v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    iget-object v0, v0, Lj8/e0;->e:Landroid/content/Context;

    invoke-virtual {v1, v0}, Lcom/honeyspace/common/utils/BnrUtils;->setRestoreHidden(Landroid/content/Context;)V

    return-void

    :cond_1
    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[deleteAndAddHiddenApps] size : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    :cond_2
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/field/HiddenType;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[deleteAndAddHiddenApps] : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, v0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    const/16 v34, 0x0

    const-string v35, "spaceDB"

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v3

    invoke-virtual {v3}, Lw8/d;->d()Ljava/util/ArrayList;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v7

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v7, v8, :cond_4

    goto :goto_3

    :cond_4
    const/4 v6, 0x0

    :goto_3
    if-eqz v6, :cond_3

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-object v5, v0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v5

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v7

    iget-object v8, v5, Lw8/d;->a:Ljava/lang/Object;

    check-cast v8, Lf3/d0;

    invoke-virtual {v8}, Lf3/d0;->b()V

    iget-object v8, v5, Lw8/d;->l:Ljava/lang/Object;

    check-cast v8, Lk/d;

    invoke-virtual {v8}, Lk/d;->c()Lk3/j;

    move-result-object v10

    int-to-long v11, v7

    invoke-interface {v10, v6, v11, v12}, Lk3/g;->x(IJ)V

    iget-object v7, v5, Lw8/d;->a:Ljava/lang/Object;

    check-cast v7, Lf3/d0;

    invoke-virtual {v7}, Lf3/d0;->c()V

    :try_start_0
    invoke-interface {v10}, Lk3/j;->l()I

    iget-object v7, v5, Lw8/d;->a:Ljava/lang/Object;

    check-cast v7, Lf3/d0;

    invoke-virtual {v7}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v5, v5, Lw8/d;->a:Ljava/lang/Object;

    check-cast v5, Lf3/d0;

    invoke-virtual {v5}, Lf3/d0;->l()V

    invoke-virtual {v8, v10}, Lk/d;->h(Lk3/j;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "[deleteHiddenApp] "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :catchall_0
    move-exception v0

    iget-object v1, v5, Lw8/d;->a:Ljava/lang/Object;

    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {v8, v10}, Lk/d;->h(Lk3/j;)V

    throw v0

    :cond_6
    invoke-static/range {v35 .. v35}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v34

    :cond_7
    const-string v3, "componentName"

    invoke-static {v9, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v4, v3

    iget v5, v0, Lj8/a;->v:I

    add-int/2addr v6, v5

    move v5, v6

    iput v6, v0, Lj8/a;->v:I

    sget-object v6, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v7, 0x0

    const/4 v8, 0x0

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

    sget-object v25, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    const/16 v26, -0x1

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const v32, 0x7cfffec

    const/16 v33, 0x0

    invoke-direct/range {v4 .. v33}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-virtual {v3, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setHidden(Lcom/honeyspace/sdk/database/field/HiddenType;)V

    const/4 v2, -0x1

    invoke-virtual {v3, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object v2, v0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v2

    invoke-virtual {v2, v3}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "[addHiddenApp] "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_8
    invoke-static/range {v35 .. v35}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v34

    :cond_9
    invoke-static/range {v35 .. v35}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v34

    :cond_a
    return-void
.end method

.method public final w(Lorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
    .locals 39

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz p2, :cond_0

    const-string v2, "screen"

    invoke-static {v0, v1, v2}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v2

    goto :goto_0

    :cond_0
    const v2, 0x7fffffff

    :goto_0
    const-string v3, "packageName"

    invoke-static {v0, v1, v3}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "className"

    invoke-static {v0, v1, v4}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lj8/e0;->s(Ljava/lang/String;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v3

    iget-object v4, v0, Lj8/a;->A:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_1

    :cond_2
    move-object v5, v6

    :goto_1
    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    const/4 v3, -0x1

    const/4 v4, 0x1

    const-string v7, "spaceDB"

    if-nez v5, :cond_4

    iget v5, v0, Lj8/a;->v:I

    add-int/2addr v5, v4

    iput v5, v0, Lj8/a;->v:I

    invoke-virtual {v0, v5, v3, v1, v4}, Lj8/e0;->j(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v5

    invoke-virtual {v5, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object v1, v0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    invoke-virtual {v1, v5}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v8, "[addItemForMainDisplay] "

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_4
    :goto_2
    if-eqz p2, :cond_d

    if-nez v2, :cond_d

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v1

    const/4 v8, 0x0

    if-eq v1, v3, :cond_8

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-eq v1, v3, :cond_5

    goto :goto_3

    :cond_5
    iget-object v1, v0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v3

    invoke-virtual {v1, v3}, Lw8/d;->h(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v1

    iget-object v3, v0, Lj8/a;->C:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_3

    :cond_6
    move v1, v8

    goto :goto_4

    :cond_7
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_8
    :goto_3
    move v1, v4

    :goto_4
    if-eqz v1, :cond_b

    iget v1, v0, Lj8/a;->v:I

    add-int/2addr v1, v4

    move v10, v1

    iput v1, v0, Lj8/a;->v:I

    sget-object v11, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    iget-object v12, v0, Lj8/a;->C:Ljava/lang/String;

    iget v1, v0, Lj8/a;->B:I

    move/from16 v31, v1

    iget v1, v0, Lj8/a;->D:I

    move/from16 v20, v1

    iget v1, v0, Lj8/a;->E:I

    move/from16 v19, v1

    new-instance v1, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v9, v1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const v26, 0x7fffffff

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const v37, 0x7def9f8

    const/16 v38, 0x0

    invoke-direct/range {v9 .. v38}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v3, v0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v3

    invoke-virtual {v3, v1}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "[addFolderForMainDisplay] "

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v1

    invoke-virtual {v5, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    sget-object v1, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v5, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v5, v8}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object v1, v0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    invoke-virtual {v1, v5}, Lw8/d;->o(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    goto :goto_5

    :cond_9
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_a
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_b
    :goto_5
    new-instance v1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    iget v3, v0, Lj8/a;->w:I

    add-int/lit8 v9, v3, 0x1

    iput v9, v0, Lj8/a;->w:I

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v10

    iget-object v11, v0, Lj8/a;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v12, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget v13, v0, Lj8/a;->y:I

    const/4 v14, 0x0

    const/4 v15, 0x0

    iget v3, v0, Lj8/a;->x:I

    add-int/2addr v3, v4

    iput v3, v0, Lj8/a;->x:I

    const/16 v17, 0x60

    const/16 v18, 0x0

    move-object v8, v1

    move/from16 v16, v3

    invoke-direct/range {v8 .. v18}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    iget-object v3, v0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v3, :cond_c

    invoke-virtual {v3}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v3

    invoke-virtual {v3, v1}, Lw8/d;->n(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v8, "[addFolderMultiDisplayPosition] "

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v1

    iput v1, v0, Lj8/a;->F:I

    goto :goto_6

    :cond_c
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_d
    :goto_6
    if-nez p2, :cond_f

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v1, v3, :cond_f

    iget v1, v0, Lj8/a;->B:I

    invoke-virtual {v5, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    sget-object v1, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v5, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v5, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object v1, v0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    invoke-virtual {v1, v5}, Lw8/d;->o(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    goto :goto_7

    :cond_e
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_f
    if-eqz p2, :cond_11

    iget v1, v0, Lj8/a;->F:I

    invoke-virtual {v5, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    sget-object v1, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v5, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v5, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object v1, v0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    invoke-virtual {v1, v5}, Lw8/d;->o(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    goto :goto_7

    :cond_10
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_11
    :goto_7
    new-instance v1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    iget v3, v0, Lj8/a;->w:I

    add-int/lit8 v7, v3, 0x1

    iput v7, v0, Lj8/a;->w:I

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v8

    iget-object v9, v0, Lj8/a;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-eqz p2, :cond_12

    sget-object v3, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    goto :goto_8

    :cond_12
    sget-object v3, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    :goto_8
    move-object v10, v3

    if-eqz p2, :cond_13

    iget v3, v0, Lj8/a;->F:I

    goto :goto_9

    :cond_13
    iget v3, v0, Lj8/a;->y:I

    :goto_9
    move v11, v3

    const/4 v12, 0x0

    const/4 v13, 0x0

    if-eqz p2, :cond_14

    goto :goto_a

    :cond_14
    iget v2, v0, Lj8/a;->x:I

    add-int/2addr v2, v4

    iput v2, v0, Lj8/a;->x:I

    :goto_a
    move v14, v2

    const/16 v15, 0x60

    const/16 v16, 0x0

    move-object v6, v1

    invoke-direct/range {v6 .. v16}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V

    return-object v1
.end method

.method public final x(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V
    .locals 28

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move/from16 v2, p3

    const-string v3, "Error occurred during parse settings : "

    if-nez v2, :cond_0

    iget-object v4, v1, Lj8/a;->q:Ljava/util/HashMap;

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-void

    :cond_0
    invoke-virtual {v1, v0}, Lj8/e0;->g(Lj8/h0;)Lcom/honeyspace/data/db/SpaceDB;

    move-result-object v0

    iput-object v0, v1, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    const-string v5, "spaceDB"

    if-eqz v0, :cond_21

    invoke-static {v0}, Lj8/e0;->d(Lcom/honeyspace/data/db/SpaceDB;)I

    move-result v0

    sget-object v6, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v7, v1, Lj8/a;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v7, v6, :cond_2

    add-int/lit8 v0, v0, 0x1

    iget-object v6, v1, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v6

    new-instance v9, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v8, v9

    sget-object v10, Lcom/honeyspace/sdk/HoneyType;->APP_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v10

    const/16 v11, -0xa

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

    const/16 v24, 0x7fb8

    const/16 v25, 0x0

    move-object v4, v9

    move v9, v0

    invoke-direct/range {v8 .. v25}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-virtual {v6, v4}, Lw8/d;->m(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    move v4, v0

    goto :goto_0

    :cond_1
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_2
    iget-object v4, v1, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v4, :cond_20

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->APP_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v8

    const-string v9, "type"

    invoke-static {v8, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "displayType"

    invoke-static {v6, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v4

    invoke-virtual {v4, v8, v6}, Lw8/d;->f(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v4

    move/from16 v27, v4

    move v4, v0

    move/from16 v0, v27

    :goto_0
    iput v0, v1, Lj8/a;->t:I

    const/4 v0, 0x1

    add-int/2addr v4, v0

    iput v4, v1, Lj8/a;->u:I

    iget-object v6, v1, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v6, :cond_1f

    invoke-virtual {v6}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v6

    new-instance v12, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v8, v12

    iget v9, v1, Lj8/a;->u:I

    sget-object v10, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v10

    iget v11, v1, Lj8/a;->t:I

    const/4 v13, 0x0

    const/4 v14, 0x0

    move v15, v14

    iget-object v0, v1, Lj8/a;->p:Lcom/honeyspace/sdk/database/field/DisplayType;

    move-object/from16 v16, v0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x7f38

    const/16 v25, 0x0

    const/4 v0, 0x0

    move-object/from16 v26, v3

    move-object v3, v12

    move-object v12, v0

    invoke-direct/range {v8 .. v25}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-virtual {v6, v3}, Lw8/d;->m(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v7, v0, :cond_4

    :cond_3
    iget-object v0, v1, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v0, :cond_1e

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v1, v0, v4}, Lj8/e0;->t(Lcom/honeyspace/data/db/SpaceDB;I)V

    :cond_4
    iput v4, v1, Lj8/a;->y:I

    const/4 v0, -0x1

    iput v0, v1, Lj8/a;->z:I

    iget-object v0, v1, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v0, :cond_1d

    invoke-static {v0}, Lj8/e0;->e(Lcom/honeyspace/data/db/SpaceDB;)I

    move-result v0

    iput v0, v1, Lj8/a;->v:I

    iget-object v0, v1, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v0, :cond_1c

    invoke-static {v0}, Lj8/e0;->f(Lcom/honeyspace/data/db/SpaceDB;)I

    move-result v0

    iput v0, v1, Lj8/a;->w:I

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v7, v0, :cond_14

    iget-object v0, v1, Lj8/a;->A:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v3, v1, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v3, :cond_13

    invoke-virtual {v3}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v3

    invoke-virtual {v3}, Lw8/d;->c()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_12

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v8

    iget v9, v1, Lj8/a;->t:I

    const/4 v10, 0x0

    if-ne v8, v9, :cond_6

    const/4 v8, 0x1

    goto :goto_1

    :cond_6
    move v8, v10

    :goto_1
    if-eqz v8, :cond_5

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getContainerId()I

    move-result v11

    if-ne v11, v4, :cond_8

    const/4 v11, 0x1

    goto :goto_3

    :cond_8
    move v11, v10

    :goto_3
    if-eqz v11, :cond_7

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_9
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_a
    invoke-static {v6}, Lnm/m;->N0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    iput v3, v1, Lj8/a;->B:I

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v1, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v4, :cond_11

    invoke-virtual {v4}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v4

    invoke-virtual {v4}, Lw8/d;->d()Ljava/util/ArrayList;

    move-result-object v4

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_b
    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v12

    sget-object v13, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v12, v13, :cond_c

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_c

    const/4 v11, 0x1

    goto :goto_6

    :cond_c
    move v11, v10

    :goto_6
    if-eqz v11, :cond_b

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_d
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v8

    sget-object v9, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v8, v9, :cond_e

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_e
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_f
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_14

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    iget-object v6, v1, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v6, :cond_10

    invoke-virtual {v6}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v6

    invoke-virtual {v6, v4}, Lw8/d;->g(I)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_8

    :cond_10
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v6, 0x0

    throw v6

    :cond_11
    const/4 v6, 0x0

    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_12
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "Collection contains no element matching the predicate."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_13
    const/4 v6, 0x0

    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_14
    :try_start_0
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v0

    :goto_9
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_15

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v4

    if-le v4, v0, :cond_1b

    :cond_15
    const/4 v4, 0x1

    if-eq v3, v4, :cond_1b

    const/4 v5, 0x2

    if-eq v3, v5, :cond_16

    goto :goto_9

    :cond_16
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "tag "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v2, :cond_17

    const-string v5, "tagName"

    invoke-static {v3, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Ldn/n;->x0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_17
    const-string v5, "favorite"

    invoke-static {v3, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_19

    sget-object v3, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v7, v3, :cond_18

    invoke-virtual/range {p0 .. p1}, Lj8/a;->y(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_9

    :cond_18
    invoke-virtual/range {p0 .. p1}, Lj8/a;->z(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_9

    :cond_19
    const-string v5, "folder"

    invoke-static {v3, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a

    move-object/from16 v3, p1

    invoke-virtual {v1, v3, v2}, Lj8/a;->A(Lorg/xmlpull/v1/XmlPullParser;Z)V

    goto :goto_9

    :cond_1a
    move-object/from16 v3, p1

    goto :goto_9

    :cond_1b
    invoke-virtual/range {p0 .. p0}, Lj8/a;->v()V
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_a

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v26

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_a

    :catch_1
    move-exception v0

    move-object/from16 v3, v26

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_a
    return-void

    :cond_1c
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_1d
    const/4 v0, 0x0

    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1e
    const/4 v0, 0x0

    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1f
    const/4 v0, 0x0

    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_20
    const/4 v0, 0x0

    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_21
    const/4 v0, 0x0

    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final y(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 6

    const-string v0, "screen"

    invoke-static {p0, p1, v0}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget v2, p0, Lj8/a;->z:I

    if-eq v2, v0, :cond_0

    invoke-virtual {p0, v0}, Lj8/a;->u(I)V

    :cond_0
    if-ne v0, v1, :cond_1

    move v2, v1

    goto :goto_0

    :cond_1
    iget v2, p0, Lj8/a;->y:I

    :goto_0
    iget v3, p0, Lj8/a;->v:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, p0, Lj8/a;->v:I

    invoke-static {p0, p1, v3, v2}, Lj8/e0;->k(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v2

    const-string v3, "hidden"

    invoke-static {p0, p1, v3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result p1

    sget-object v3, Lcom/honeyspace/sdk/database/field/HiddenType;->Companion:Lcom/honeyspace/sdk/database/field/HiddenType$Companion;

    invoke-virtual {v3, p1}, Lcom/honeyspace/sdk/database/field/HiddenType$Companion;->getType(I)Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object p1

    sget-object v3, Lcom/honeyspace/sdk/database/field/HiddenType;->TSS:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-ne p1, v3, :cond_4

    const-string v3, "mdc.singlesku"

    const/4 v5, 0x0

    invoke-static {v3, v5}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "mdc.singlesku.activated"

    invoke-static {v3, v5}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_2

    move v5, v4

    :cond_2
    if-nez v5, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "[parseApplication] change TSSHidden to Unhidden : "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p1, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    goto :goto_1

    :cond_3
    const-string v3, "[parseApplication] HiddenFlagEnabled"

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_4
    :goto_1
    invoke-virtual {v2, p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setHidden(Lcom/honeyspace/sdk/database/field/HiddenType;)V

    if-ne v0, v1, :cond_5

    goto :goto_2

    :cond_5
    iget p1, p0, Lj8/a;->x:I

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lj8/a;->x:I

    :goto_2
    invoke-virtual {v2, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    iget-object p1, p0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p1

    invoke-virtual {p1, v2}, Lw8/d;->l(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "[parseApplication] "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_6
    const-string p0, "spaceDB"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final z(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 2

    const-string v0, "screen"

    invoke-static {p0, p1, v0}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget v1, p0, Lj8/a;->z:I

    if-eq v1, v0, :cond_0

    invoke-virtual {p0, v0}, Lj8/a;->u(I)V

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lj8/a;->w(Lorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p1

    iget-object v0, p0, Lj8/a;->s:Lcom/honeyspace/data/db/SpaceDB;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lw8/d;->n(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[parseApplicationForFront] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_1
    const-string p0, "spaceDB"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
