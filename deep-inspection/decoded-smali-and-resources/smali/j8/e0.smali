.class public Lj8/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static o:Ljava/util/HashMap;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Ljava/lang/String;

.field public final i:Lkotlinx/coroutines/CoroutineScope;

.field public final j:Ljava/util/List;

.field public final k:Lmm/j;

.field public final l:Lmm/j;

.field public final m:Lmm/j;

.field public final n:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lj8/e0;->o:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj8/e0;->e:Landroid/content/Context;

    const-string v0, "ItemRestoreParser"

    iput-object v0, p0, Lj8/e0;->h:Ljava/lang/String;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lj8/e0;->i:Lkotlinx/coroutines/CoroutineScope;

    const-class v0, Lcom/honeyspace/data/db/SpaceDB;

    const-string v1, "OneUI.db"

    invoke-static {p1, v0, v1}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object v1

    invoke-virtual {v1}, Lf3/b0;->b()V

    invoke-virtual {v1}, Lf3/b0;->a()Lf3/d0;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/data/db/SpaceDB;

    const-string v2, "HomeOnly.db"

    invoke-static {p1, v0, v2}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object v2

    invoke-virtual {v2}, Lf3/b0;->b()V

    invoke-virtual {v2}, Lf3/b0;->a()Lf3/d0;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/data/db/SpaceDB;

    const-string v3, "Easy.db"

    invoke-static {p1, v0, v3}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object v0

    invoke-virtual {v0}, Lf3/b0;->b()V

    invoke-virtual {v0}, Lf3/b0;->a()Lf3/d0;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/data/db/SpaceDB;

    const/4 v3, 0x3

    new-array v3, v3, [Lcom/honeyspace/data/db/SpaceDB;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    const/4 v2, 0x2

    aput-object v0, v3, v2

    invoke-static {v3}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lj8/e0;->j:Ljava/util/List;

    new-instance v0, Lj8/d0;

    invoke-direct {v0, p0, v1}, Lj8/d0;-><init>(Lj8/e0;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lj8/e0;->k:Lmm/j;

    new-instance v0, Lj8/d0;

    invoke-direct {v0, p0, v4}, Lj8/d0;-><init>(Lj8/e0;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lj8/e0;->l:Lmm/j;

    new-instance v0, Lj8/d0;

    invoke-direct {v0, p0, v2}, Lj8/d0;-><init>(Lj8/e0;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lj8/e0;->m:Lmm/j;

    sget-object v0, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v0, p1}, Lcom/honeyspace/common/utils/BnrUtils;->isFirstRestore(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lj8/e0;->n:Z

    return-void
.end method

.method public static b(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)F
    .locals 1

    const-string v0, "http://schemas.android.com/apk/res-auto/com.android.launcher3"

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p0, "<this>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-interface {p1, p0, p2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static d(Lcom/honeyspace/data/db/SpaceDB;)I
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    const-string v1, "SELECT max(id) FROM item_group"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    iget-object v2, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-static {p0, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    return v0

    :catchall_0
    move-exception v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    throw v0
.end method

.method public static e(Lcom/honeyspace/data/db/SpaceDB;)I
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    const-string v1, "SELECT max(id) FROM item"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    iget-object v2, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-static {p0, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    return v0

    :catchall_0
    move-exception v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    throw v0
.end method

.method public static f(Lcom/honeyspace/data/db/SpaceDB;)I
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    const-string v1, "SELECT max(id) FROM multi_display_position"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    iget-object v2, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-static {p0, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    return v0

    :catchall_0
    move-exception v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    throw v0
.end method

.method public static h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p0, "<this>"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, ""

    const/4 v0, 0x0

    invoke-interface {p1, v0, p2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    move-object p0, p1

    :cond_0
    return-object p0
.end method

.method public static synthetic k(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, p2, p3, p1, v0}, Lj8/e0;->j(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p0

    return-object p0
.end method

.method public static r(Lcom/honeyspace/sdk/database/entity/ItemGroupData;Landroid/content/res/XmlResourceParser;)V
    .locals 21

    move-object/from16 v0, p1

    new-instance v15, Lcom/honeyspace/sdk/HoneyPositionData;

    move-object v1, v15

    const-string v2, "positionX"

    invoke-static {v0, v2}, Lj8/e0;->b(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)F

    move-result v2

    const-string v3, "positionY"

    invoke-static {v0, v3}, Lj8/e0;->b(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)F

    move-result v3

    const-string v4, "width"

    invoke-static {v0, v4}, Lj8/e0;->b(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)F

    move-result v4

    const-string v5, "height"

    invoke-static {v0, v5}, Lj8/e0;->b(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)F

    move-result v5

    const-string v6, "marginLeft"

    invoke-static {v0, v6}, Lj8/e0;->b(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)F

    move-result v6

    const-string v7, "marginTop"

    invoke-static {v0, v7}, Lj8/e0;->b(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)F

    move-result v7

    const-string v8, "marginRight"

    invoke-static {v0, v8}, Lj8/e0;->b(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)F

    move-result v8

    const-string v9, "marginBottom"

    invoke-static {v0, v9}, Lj8/e0;->b(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)F

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v0, 0x0

    move-object/from16 v20, v15

    move v15, v0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const v18, 0xff00

    const/16 v19, 0x0

    invoke-direct/range {v1 .. v19}, Lcom/honeyspace/sdk/HoneyPositionData;-><init>(FFFFFFFFFFFFFFFFILkotlin/jvm/internal/f;)V

    move-object/from16 v1, p0

    move-object/from16 v0, v20

    invoke-virtual {v1, v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->setPositionData(Lcom/honeyspace/sdk/HoneyPositionData;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget-object p0, p0, Lj8/e0;->j:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/data/db/SpaceDB;

    invoke-virtual {v0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    invoke-virtual {v1}, Lw8/d;->d()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    iget-object v2, v1, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    iget-object v2, v1, Lw8/d;->i:Ljava/lang/Object;

    check-cast v2, Lk/d;

    invoke-virtual {v2}, Lk/d;->c()Lk3/j;

    move-result-object v3

    iget-object v4, v1, Lw8/d;->a:Ljava/lang/Object;

    check-cast v4, Lf3/d0;

    invoke-virtual {v4}, Lf3/d0;->c()V

    :try_start_0
    invoke-interface {v3}, Lk3/j;->l()I

    iget-object v4, v1, Lw8/d;->a:Ljava/lang/Object;

    check-cast v4, Lf3/d0;

    invoke-virtual {v4}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    iget-object v1, v1, Lw8/d;->a:Ljava/lang/Object;

    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {v2, v3}, Lk/d;->h(Lk3/j;)V

    invoke-virtual {v0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v1

    iget-object v2, v1, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    iget-object v2, v1, Lw8/d;->j:Ljava/lang/Object;

    check-cast v2, Lk/d;

    invoke-virtual {v2}, Lk/d;->c()Lk3/j;

    move-result-object v3

    iget-object v4, v1, Lw8/d;->a:Ljava/lang/Object;

    check-cast v4, Lf3/d0;

    invoke-virtual {v4}, Lf3/d0;->c()V

    :try_start_1
    invoke-interface {v3}, Lk3/j;->l()I

    iget-object v4, v1, Lw8/d;->a:Ljava/lang/Object;

    check-cast v4, Lf3/d0;

    invoke-virtual {v4}, Lf3/d0;->p()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    iget-object v1, v1, Lw8/d;->a:Ljava/lang/Object;

    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->l()V

    invoke-virtual {v2, v3}, Lk/d;->h(Lk3/j;)V

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v0

    iget-object v1, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v1, Lf3/d0;

    invoke-virtual {v1}, Lf3/d0;->b()V

    iget-object v1, v0, Lw8/d;->k:Ljava/lang/Object;

    check-cast v1, Lk/d;

    invoke-virtual {v1}, Lk/d;->c()Lk3/j;

    move-result-object v2

    iget-object v3, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v3, Lf3/d0;

    invoke-virtual {v3}, Lf3/d0;->c()V

    :try_start_2
    invoke-interface {v2}, Lk3/j;->l()I

    iget-object v3, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v3, Lf3/d0;

    invoke-virtual {v3}, Lf3/d0;->p()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object v0, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->l()V

    invoke-virtual {v1, v2}, Lk/d;->h(Lk3/j;)V

    goto/16 :goto_0

    :catchall_0
    move-exception p0

    iget-object v0, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->l()V

    invoke-virtual {v1, v2}, Lk/d;->h(Lk3/j;)V

    throw p0

    :catchall_1
    move-exception p0

    iget-object v0, v1, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->l()V

    invoke-virtual {v2, v3}, Lk/d;->h(Lk3/j;)V

    throw p0

    :catchall_2
    move-exception p0

    iget-object v0, v1, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->l()V

    invoke-virtual {v2, v3}, Lk/d;->h(Lk3/j;)V

    throw p0

    :cond_2
    return-void
.end method

.method public final g(Lj8/h0;)Lcom/honeyspace/data/db/SpaceDB;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    iget-object p0, p0, Lj8/e0;->j:Ljava/util/List;

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/data/db/SpaceDB;

    goto :goto_0

    :cond_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_1
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/data/db/SpaceDB;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/data/db/SpaceDB;

    :goto_0
    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lj8/e0;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final i(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 0

    invoke-virtual {p0, p1, p2, p3, p4}, Lj8/e0;->j(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p1

    const-string p2, "screen"

    invoke-static {p0, p3, p2}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    sget-object p0, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    return-object p1
.end method

.method public final j(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 41

    move-object/from16 v7, p0

    move-object/from16 v0, p3

    const-string v1, "packageName"

    invoke-static {v7, v0, v1}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "className"

    invoke-static {v7, v0, v2}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v8

    new-instance v9, Landroid/content/ComponentName;

    invoke-direct {v9, v1, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    iget-object v1, v7, Lj8/e0;->k:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v10, 0x0

    const/4 v3, 0x0

    move-object v11, v10

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "user"

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {v0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v9, v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Landroid/content/ComponentName;Landroid/os/UserHandle;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v3, 0x1

    :cond_1
    invoke-virtual {v9}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "componentName.packageName"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v5, v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v11, v4

    goto :goto_0

    :cond_2
    if-nez v3, :cond_6

    if-nez p4, :cond_3

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {v0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v9, v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-interface {v1, v2}, Lcom/honeyspace/sdk/source/PackageSource;->isComponentExist(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_2

    :cond_3
    if-eqz v11, :cond_4

    iget-object v1, v7, Lj8/e0;->e:Landroid/content/Context;

    iget-object v2, v7, Lj8/e0;->i:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Only packageName matched - "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    new-instance v0, Lmm/f;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Application not found: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lj8/e0;->o:Ljava/util/HashMap;

    new-instance v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    const-string v3, "myUserHandle()"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v9, v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_5

    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v8

    iget-object v1, v7, Lj8/e0;->e:Landroid/content/Context;

    iget-object v2, v7, Lj8/e0;->i:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "set SmartSwitch restored flag. "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    goto :goto_1

    :cond_5
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    iget-object v1, v7, Lj8/e0;->e:Landroid/content/Context;

    iget-object v2, v7, Lj8/e0;->i:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Set DenyList restored flag. "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ",appStoreFlag :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    :goto_1
    new-instance v0, Lmm/f;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, v9, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    :cond_6
    :goto_2
    new-instance v0, Lmm/f;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, v9, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_3
    iget-object v1, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Landroid/content/ComponentName;

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    invoke-virtual {v2, v0}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isDenyIconState(I)Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v2, v7, Lj8/e0;->l:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/DenyIconDataSource;

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "componentName.flattenToShortString()"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Lcom/honeyspace/sdk/database/DenyIconDataSource;->getDenyIconData(Ljava/lang/String;)Lcom/honeyspace/sdk/database/entity/DenyIconData;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/DenyIconData;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v10

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/DenyIconData;->getLabel()Ljava/lang/String;

    move-result-object v2

    move-object v14, v2

    move-object/from16 v18, v10

    goto :goto_4

    :cond_7
    move-object v14, v10

    move-object/from16 v18, v14

    :goto_4
    new-instance v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v11, v2

    sget-object v13, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v15, 0x0

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    sget-object v32, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const v39, 0x7cfefa8

    const/16 v40, 0x0

    move/from16 v12, p1

    move/from16 v24, v0

    move/from16 v33, p2

    invoke-direct/range {v11 .. v40}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    return-object v2
.end method

.method public final l(Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p2

    move/from16 v24, p3

    new-instance v32, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v2, v32

    sget-object v4, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v10, 0x0

    const-string v5, "title"

    invoke-static {v0, v1, v5}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const-string v12, "options"

    invoke-static {v0, v1, v12}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v12

    const-string v13, "color"

    invoke-static {v0, v1, v13}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v13

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    sget-object v23, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const v30, 0x7cff9f8

    const/16 v31, 0x0

    invoke-direct/range {v2 .. v31}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    return-object v32
.end method

.method public final m(Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 0

    invoke-virtual {p0, p1, p2, p3}, Lj8/e0;->n(Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p2

    const-string p3, "screen"

    invoke-static {p0, p1, p3}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p2, p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    sget-object p0, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {p2, p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    return-object p2
.end method

.method public final n(Lorg/xmlpull/v1/XmlPullParser;II)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 33

    move-object/from16 v0, p0

    const-string v1, "uri"

    move-object/from16 v2, p1

    invoke-static {v0, v2, v1}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ";"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    const-string v2, "2;3;0.5;0.5;"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "StringBuilder().append(L\u2026)\n            .toString()"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_1
    move-object v7, v1

    iget-boolean v0, v0, Lj8/e0;->n:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    :goto_1
    sget-object v5, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    sget-object v24, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v16

    new-instance v0, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v3, v0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const v31, 0x7cfeff4

    const/16 v32, 0x0

    move/from16 v4, p2

    move/from16 v25, p3

    invoke-direct/range {v3 .. v32}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    return-object v0
.end method

.method public final o(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 0

    invoke-virtual {p0, p1, p2, p3, p4}, Lj8/e0;->p(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object p1

    const-string p2, "screen"

    invoke-static {p0, p3, p2}, Lj8/e0;->c(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    sget-object p0, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    return-object p1
.end method

.method public final p(IILorg/xmlpull/v1/XmlPullParser;Z)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 38

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    const-string v2, "uri"

    invoke-static {v0, v1, v2}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    const/4 v6, 0x0

    if-eqz v3, :cond_1

    move-object v2, v6

    goto :goto_1

    :cond_1
    invoke-static {v2, v5}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    :goto_1
    const-string v3, "shortcut.ICON_WITHOUT_TRAY"

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v7

    const-string v8, "android.intent.action.MAIN"

    invoke-static {v7, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-virtual {v2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v7

    if-eqz v7, :cond_7

    invoke-virtual {v2}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v7

    if-eqz v7, :cond_7

    invoke-virtual {v2}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->size()I

    move-result v7

    if-ne v7, v4, :cond_7

    const-string v7, "android.intent.category.LAUNCHER"

    invoke-virtual {v2, v7}, Landroid/content/Intent;->hasCategory(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2

    const-string v7, "android.intent.category.INFO"

    invoke-virtual {v2, v7}, Landroid/content/Intent;->hasCategory(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7

    :cond_2
    invoke-virtual {v2}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_3

    goto :goto_2

    :cond_3
    move v7, v5

    goto :goto_3

    :cond_4
    :goto_2
    move v7, v4

    :goto_3
    if-nez v7, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v7

    if-eqz v7, :cond_6

    invoke-virtual {v7}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v7

    const-string v8, "keys"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v7}, Ljava/util/Set;->size()I

    move-result v8

    if-ne v8, v4, :cond_7

    const-string v8, "profile"

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    invoke-interface {v7, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    :cond_6
    move v7, v4

    goto :goto_5

    :cond_7
    :goto_4
    move v7, v5

    :goto_5
    if-nez v7, :cond_8

    goto :goto_6

    :cond_8
    iget-object v7, v0, Lj8/e0;->e:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    if-eqz v7, :cond_9

    invoke-virtual {v7, v2, v5}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    :cond_9
    :goto_6
    const-string v7, "iconPackage"

    invoke-static {v0, v1, v7}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const-string v7, "iconResource"

    invoke-static {v0, v1, v7}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_a

    move v7, v4

    goto :goto_7

    :cond_a
    move v7, v5

    :goto_7
    iget-boolean v8, v0, Lj8/e0;->n:Z

    if-nez v7, :cond_c

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_b

    move v7, v4

    goto :goto_8

    :cond_b
    move v7, v5

    :goto_8
    if-eqz v7, :cond_d

    :cond_c
    if-eqz p4, :cond_e

    if-eqz v8, :cond_d

    goto :goto_9

    :cond_d
    move-object v15, v6

    goto :goto_e

    :cond_e
    :goto_9
    const-string v7, "icon"

    invoke-static {v0, v1, v7}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v2, :cond_f

    goto :goto_b

    :cond_f
    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_10

    goto :goto_a

    :cond_10
    move v4, v5

    :goto_a
    if-eqz v4, :cond_11

    :goto_b
    move-object v3, v6

    goto :goto_c

    :cond_11
    const/4 v3, 0x2

    invoke-static {v7, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    :goto_c
    if-eqz v3, :cond_12

    array-length v4, v3

    invoke-static {v3, v5, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_d

    :cond_12
    move-object v3, v6

    :goto_d
    move-object v15, v3

    :goto_e
    if-eqz v8, :cond_13

    sget-object v3, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_RESTORED:Lcom/honeyspace/sdk/source/entity/IconState;

    goto :goto_f

    :cond_13
    sget-object v3, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    :goto_f
    new-instance v4, Lcom/honeyspace/sdk/database/entity/ItemData;

    if-eqz p4, :cond_14

    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    goto :goto_10

    :cond_14
    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    :goto_10
    move-object v10, v7

    const-string v7, "title"

    invoke-static {v0, v1, v7}, Lj8/e0;->h(Lj8/e0;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v2, :cond_15

    invoke-virtual {v2, v5}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v6

    :cond_15
    move-object v12, v6

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result v21

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    sget-object v29, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const v36, 0x7cfee30

    const/16 v37, 0x0

    move-object v8, v4

    move/from16 v9, p1

    move/from16 v30, p2

    invoke-direct/range {v8 .. v37}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    return-object v4
.end method

.method public final q(Ljava/lang/String;)V
    .locals 8

    new-instance v0, Lk8/b;

    iget-object v1, p0, Lj8/e0;->k:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v2, p0, Lj8/e0;->l:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/DenyIconDataSource;

    invoke-direct {v0, p1, v1, v2}, Lk8/b;-><init>(Ljava/lang/String;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/database/DenyIconDataSource;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v0, Lk8/b;->j:Ljava/lang/String;

    const-string v2, "DENYLIST.json"

    invoke-static {p1, v1, v2}, Lcom/honeyspace/ui/common/parser/a;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " file is not exist."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_0
    :try_start_0
    new-array v1, v3, [Ljava/lang/String;

    invoke-static {p1, v1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Ljava/nio/file/Files;->newBufferedReader(Ljava/nio/file/Path;)Ljava/io/BufferedReader;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v1, Lcom/google/gson/j;

    invoke-direct {v1}, Lcom/google/gson/j;-><init>()V

    new-instance v4, Lcom/honeyspace/core/bnr/denylist/DenyListRestore$parseJsonArray$1$jsonObject$1;

    invoke-direct {v4}, Lcom/honeyspace/core/bnr/denylist/DenyListRestore$parseJsonArray$1$jsonObject$1;-><init>()V

    invoke-virtual {v4}, Lcom/google/gson/reflect/TypeToken;->getType()Ljava/lang/reflect/Type;

    move-result-object v4

    invoke-static {v4}, Lcom/google/gson/reflect/TypeToken;->get(Ljava/lang/reflect/Type;)Lcom/google/gson/reflect/TypeToken;

    move-result-object v4

    invoke-virtual {v1, p1, v4}, Lcom/google/gson/j;->b(Ljava/io/Reader;Lcom/google/gson/reflect/TypeToken;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/gson/p;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v4, 0x0

    if-nez v1, :cond_1

    :try_start_2
    invoke-static {p1, v4}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :cond_1
    :try_start_3
    const-string v5, "DENYLIST"

    iget-object v1, v1, Lcom/google/gson/p;->e:Lcom/google/gson/internal/l;

    invoke-virtual {v1, v5}, Lcom/google/gson/internal/l;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/gson/l;

    const-string v5, "jsonObject.getAsJsonArray(JSON_OBJECT_NAME)"

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/google/gson/l;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/gson/m;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v6, v5, Lcom/google/gson/p;

    if-eqz v6, :cond_2

    check-cast v5, Lcom/google/gson/p;

    invoke-virtual {v0, v5}, Lk8/b;->a(Lcom/google/gson/p;)V

    goto :goto_0

    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Not a JSON Object: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_3
    :try_start_4
    invoke-static {p1, v4}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    move p1, v2

    goto :goto_2

    :catchall_0
    move-exception v1

    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v4

    :try_start_6
    invoke-static {p1, v1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Can\'t open DENYLIST.json file : "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    move p1, v3

    :goto_2
    if-eqz p1, :cond_d

    const-string p1, "clearAndAddDenyIconToDb"

    invoke-static {v0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, v0, Lk8/b;->h:Lcom/honeyspace/sdk/database/DenyIconDataSource;

    invoke-interface {p1}, Lcom/honeyspace/sdk/database/DenyIconDataSource;->clearDenyListIconDb()V

    iget-object v0, v0, Lk8/b;->k:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lk8/a;

    iget-object v6, v6, Lk8/a;->k:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_5

    move v6, v2

    goto :goto_4

    :cond_5
    move v6, v3

    :goto_4
    if-eqz v6, :cond_4

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_6
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lk8/a;

    new-instance v5, Lcom/honeyspace/sdk/database/entity/DenyIconData;

    iget-object v6, v4, Lk8/a;->e:Landroid/content/ComponentName;

    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "info.componentName.flattenToShortString()"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, v4, Lk8/a;->k:Landroid/graphics/Bitmap;

    iget-object v4, v4, Lk8/a;->h:Ljava/lang/String;

    invoke-direct {v5, v6, v7, v4}, Lcom/honeyspace/sdk/database/entity/DenyIconData;-><init>(Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    invoke-interface {p1, v5}, Lcom/honeyspace/sdk/database/DenyIconDataSource;->addDenyListIconToDb(Lcom/honeyspace/sdk/database/entity/DenyIconData;)V

    goto :goto_5

    :cond_7
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lk8/a;

    iget-object v6, v6, Lk8/a;->k:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_9

    move v6, v2

    goto :goto_7

    :cond_9
    move v6, v3

    :goto_7
    if-eqz v6, :cond_8

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_a
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lk8/a;

    new-instance v3, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v4, v2, Lk8/a;->e:Landroid/content/ComponentName;

    const-string v5, "userHandle"

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v3, v4, v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    iget v2, v2, Lk8/a;->l:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_b
    invoke-virtual {p1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "parseAndGetDenyListItems : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_9

    :cond_c
    sput-object p1, Lj8/e0;->o:Ljava/util/HashMap;

    goto :goto_a

    :cond_d
    const-string p1, "No DenyList items"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_a
    return-void
.end method

.method public final s(Ljava/lang/String;Ljava/lang/String;)Landroid/content/ComponentName;
    .locals 5

    new-instance v0, Landroid/content/ComponentName;

    invoke-direct {v0, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object p2

    iget-object p0, p0, Lj8/e0;->k:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    const-string v4, "user"

    invoke-static {p2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v0, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Landroid/content/ComponentName;Landroid/os/UserHandle;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v1, 0x1

    :cond_1
    invoke-virtual {v3, p1, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v4

    if-eqz v4, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_2
    if-nez v1, :cond_3

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    :cond_3
    return-object v0
.end method

.method public final t(Lcom/honeyspace/data/db/SpaceDB;I)V
    .locals 22

    move-object/from16 v1, p0

    move/from16 v3, p2

    const-string v13, "Error occurred during setup layout : "

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v0

    new-instance v15, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object v2, v15

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->FINDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v4

    const/16 v5, -0xa

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v16, 0x0

    move/from16 v14, v16

    move-object/from16 v20, v15

    move/from16 v15, v16

    move-object/from16 v21, v13

    move/from16 v13, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x7fb8

    const/16 v19, 0x0

    invoke-direct/range {v2 .. v19}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    move-object/from16 v2, v20

    invoke-virtual {v0, v2}, Lw8/d;->m(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v0

    invoke-virtual {v0}, Lw8/d;->c()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v2, v1, Lj8/e0;->e:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v5, "space_layout"

    const-string v6, "xml"

    invoke-virtual {v4, v5, v6, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v2

    :try_start_0
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v3

    :cond_0
    :goto_0
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_1

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v5

    if-le v5, v3, :cond_8

    :cond_1
    const/4 v5, 0x1

    if-eq v4, v5, :cond_8

    const/4 v6, 0x2

    if-eq v4, v6, :cond_2

    goto :goto_0

    :cond_2
    new-array v4, v5, [Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v6, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 v7, 0x0

    aput-object v6, v4, v7

    invoke-static {v4}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v4

    sget-object v6, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v6}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v6

    if-eqz v6, :cond_3

    sget-object v6, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/field/DisplayType;

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_5
    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_7

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v11

    if-ne v11, v6, :cond_6

    move v11, v5

    goto :goto_3

    :cond_6
    move v11, v7

    :goto_3
    if-eqz v11, :cond_5

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    invoke-static {v8}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_4

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-static {v8, v2}, Lj8/e0;->r(Lcom/honeyspace/sdk/database/entity/ItemGroupData;Landroid/content/res/XmlResourceParser;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/data/db/SpaceDB;->r()Lw8/d;

    move-result-object v8

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v8, v6}, Lw8/d;->p(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v3, v21

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :catch_1
    move-exception v0

    move-object/from16 v3, v21

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_8
    :goto_4
    return-void
.end method
