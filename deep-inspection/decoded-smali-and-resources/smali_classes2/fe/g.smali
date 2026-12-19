.class public Lfe/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lc1/l;
.implements Lu0/c;
.implements Ldagger/hilt/android/internal/builders/ActivityComponentBuilder;
.implements Lfm/r;


# static fields
.field public static k:Lfe/g;


# instance fields
.field public final synthetic e:I

.field public h:Ljava/lang/Object;

.field public i:Ljava/lang/Object;

.field public j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    iput p1, p0, Lfe/g;->e:I

    const/16 v0, 0xb

    if-eq p1, v0, :cond_0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance p1, Ln4/b;

    invoke-direct {p1}, Ln4/b;-><init>()V

    iput-object p1, p0, Lfe/g;->h:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 26
    iput-object p1, p0, Lfe/g;->j:Ljava/lang/Object;

    return-void

    .line 27
    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfe/g;->h:Ljava/lang/Object;

    .line 29
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lfe/g;->i:Ljava/lang/Object;

    .line 30
    new-instance p1, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {p1}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object p1, p0, Lfe/g;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(La4/h0;)V
    .locals 1

    const/16 v0, 0xa

    iput v0, p0, Lfe/g;->e:I

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ln4/b;

    invoke-direct {v0}, Ln4/b;-><init>()V

    iput-object v0, p0, Lfe/g;->h:Ljava/lang/Object;

    .line 37
    iput-object p1, p0, Lfe/g;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/location/LocationManager;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lfe/g;->e:I

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Lf/z0;

    invoke-direct {v0}, Lf/z0;-><init>()V

    iput-object v0, p0, Lfe/g;->j:Ljava/lang/Object;

    .line 46
    iput-object p1, p0, Lfe/g;->h:Ljava/lang/Object;

    .line 47
    iput-object p2, p0, Lfe/g;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroidx/picker/features/composable/ComposableStrategy;)V
    .locals 2

    const/4 v0, 0x7

    iput v0, p0, Lfe/g;->e:I

    const-string v0, "composableStrategy"

    .line 1
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfe/g;->h:Ljava/lang/Object;

    .line 3
    new-instance v0, Le2/c;

    invoke-direct {v0, p1}, Le2/c;-><init>(Landroidx/picker/features/composable/ComposableStrategy;)V

    iput-object v0, p0, Lfe/g;->i:Ljava/lang/Object;

    .line 4
    new-instance p1, Lan/c;

    iget-object v0, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast v0, Le2/c;

    .line 5
    iget v0, v0, Le2/c;->f:I

    const/4 v1, 0x0

    .line 6
    invoke-direct {p1, v1, v0}, Lan/c;-><init>(II)V

    iput-object p1, p0, Lfe/g;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/samsung/android/honeyboard/support/category/RepeatableCategoryImageButton;)V
    .locals 1

    const/16 v0, 0xc

    iput v0, p0, Lfe/g;->e:I

    .line 40
    iput-object p1, p0, Lfe/g;->j:Ljava/lang/Object;

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lfe/g;->h:Ljava/lang/Object;

    .line 43
    new-instance p1, Landroidx/activity/e;

    const/16 v0, 0x19

    invoke-direct {p1, v0, p0}, Landroidx/activity/e;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lfe/g;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Le0/h;Le0/h;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Lfe/g;->e:I

    .line 38
    iput-object p1, p0, Lfe/g;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p2, p0, Lfe/g;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lf3/d0;)V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Lfe/g;->e:I

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lfe/g;->h:Ljava/lang/Object;

    .line 33
    new-instance v1, Lw8/e;

    const/4 v2, 0x3

    invoke-direct {v1, p0, p1, v2}, Lw8/e;-><init>(Ljava/lang/Object;Lf3/d0;I)V

    iput-object v1, p0, Lfe/g;->i:Ljava/lang/Object;

    .line 34
    new-instance v1, Lfe/e;

    invoke-direct {v1, p0, p1, v0}, Lfe/e;-><init>(Ljava/lang/Object;Lf3/d0;I)V

    iput-object v1, p0, Lfe/g;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lg0/f;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lfe/g;->e:I

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lfe/g;->h:Ljava/lang/Object;

    .line 50
    new-instance v0, Lh0/b;

    invoke-direct {v0}, Lh0/b;-><init>()V

    iput-object v0, p0, Lfe/g;->i:Ljava/lang/Object;

    .line 51
    iput-object p1, p0, Lfe/g;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lgl/t;Lgl/k;)V
    .locals 1

    const/16 v0, 0xd

    iput v0, p0, Lfe/g;->e:I

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lfe/g;->h:Ljava/lang/Object;

    .line 54
    iput-object p2, p0, Lfe/g;->i:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lgl/t;Lgl/k;I)V
    .locals 0

    .line 7
    const/16 p3, 0xd

    iput p3, p0, Lfe/g;->e:I

    invoke-direct {p0, p1, p2}, Lfe/g;-><init>(Lgl/t;Lgl/k;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/animation/Animator;Landroidx/fragment/app/u1;)V
    .locals 1

    const/4 v0, 0x6

    .line 8
    iput v0, p0, Lfe/g;->e:I

    iput-object p1, p0, Lfe/g;->j:Ljava/lang/Object;

    iput-object p2, p0, Lfe/g;->h:Ljava/lang/Object;

    iput-object p3, p0, Lfe/g;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 9
    iput p4, p0, Lfe/g;->e:I

    iput-object p1, p0, Lfe/g;->h:Ljava/lang/Object;

    iput-object p2, p0, Lfe/g;->i:Ljava/lang/Object;

    iput-object p3, p0, Lfe/g;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 4

    const/16 v0, 0x9

    iput v0, p0, Lfe/g;->e:I

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lfe/g;->j:Ljava/lang/Object;

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lfe/g;->h:Ljava/lang/Object;

    .line 13
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lfe/g;->i:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 14
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 15
    iget-object v1, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lh4/f;

    .line 16
    iget-object v2, v2, Lh4/f;->b:Lg4/a;

    .line 17
    new-instance v3, Ld4/o;

    .line 18
    iget-object v2, v2, Lw0/h;->h:Ljava/lang/Object;

    .line 19
    check-cast v2, Ljava/util/List;

    invoke-direct {v3, v2}, Ld4/o;-><init>(Ljava/util/List;)V

    .line 20
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 21
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh4/f;

    .line 22
    iget-object v1, v1, Lh4/f;->c:Lg4/a;

    .line 23
    iget-object v2, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-virtual {v1}, Lg4/a;->o()Ld4/e;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public final a(I)Le2/g;
    .locals 5

    iget-object v0, p0, Lfe/g;->j:Ljava/lang/Object;

    check-cast v0, Lan/c;

    iget v1, v0, Lan/a;->e:I

    iget v0, v0, Lan/a;->h:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gt p1, v0, :cond_0

    if-gt v1, p1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-eqz v0, :cond_2

    iget-object p0, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast p0, Le2/c;

    iget-object v0, p0, Le2/c;->c:Ljava/util/LinkedHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le2/g;

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v3, p1}, Le2/c;->a(II)Le2/e;

    move-result-object v1

    invoke-virtual {p0, v2, p1}, Le2/c;->a(II)Le2/e;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {p0, v3, p1}, Le2/c;->a(II)Le2/e;

    move-result-object v3

    const/4 v4, 0x3

    invoke-virtual {p0, v4, p1}, Le2/c;->a(II)Le2/e;

    move-result-object p0

    new-instance v4, Le2/f;

    invoke-direct {v4, v1, v2, v3, p0}, Le2/f;-><init>(Le2/e;Le2/e;Le2/e;Le2/e;)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v4

    :goto_1
    return-object v1

    :cond_2
    new-instance p1, Ljava/security/InvalidParameterException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "viewType must be in Composable View Type range "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lfe/g;->j:Ljava/lang/Object;

    check-cast p0, Lan/c;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final activity(Landroid/app/Activity;)Ldagger/hilt/android/internal/builders/ActivityComponentBuilder;
    .locals 0

    invoke-static {p1}, Ldagger/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    iput-object p1, p0, Lfe/g;->j:Ljava/lang/Object;

    return-object p0
.end method

.method public final b(Lorg/json/JSONObject;)V
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lfe/g;->h:Ljava/lang/Object;

    check-cast v2, Lg9/v1;

    if-eqz v2, :cond_15

    instance-of v3, v1, Lfm/l;

    if-eqz v3, :cond_0

    move-object v4, v1

    check-cast v4, Lfm/l;

    iget v4, v4, Lfm/l;->a:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_0

    iget-object v2, v0, Lfe/g;->i:Ljava/lang/Object;

    check-cast v2, Lfm/b;

    iget-object v2, v2, Lfm/b;->d:Ljava/lang/String;

    new-instance v3, Lzh/a;

    const/4 v4, 0x7

    invoke-direct {v3, v4, v0, v1}, Lzh/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2, v3}, Lfm/m;->a(Ljava/lang/String;Lfm/p;)V

    goto/16 :goto_d

    :cond_0
    if-eqz v3, :cond_1

    move-object v0, v1

    check-cast v0, Lfm/l;

    invoke-virtual {v2, v0}, Lg9/v1;->a(Lfm/l;)V

    goto/16 :goto_d

    :cond_1
    const-string v0, "search_query_string"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "success"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14

    const-string v3, "results"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_14

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_14

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_3

    move-object/from16 p1, v1

    move-object/from16 v18, v2

    move/from16 v19, v4

    move-object v1, v0

    goto/16 :goto_c

    :cond_3
    const-string v6, "app_name"

    invoke-static {v5, v6}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v6, "app_store_id"

    invoke-static {v5, v6}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v6, "app_icon_url"

    invoke-static {v5, v6}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v6, "score"

    const-wide/16 v11, 0x0

    invoke-virtual {v5, v6, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    double-to-float v12, v11

    const-string v7, "ranking_hint"

    invoke-static {v5, v7}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v13, "deepview_extra_text"

    invoke-static {v5, v13}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    sget-object v15, Lw8/h0;->e:Lw8/h0;

    iget-object v15, v15, Lw8/h0;->d:Ljava/lang/Object;

    check-cast v15, Landroid/content/Context;

    invoke-virtual {v15}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v15

    const/16 v16, 0x1

    :try_start_0
    invoke-virtual {v15, v8, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move/from16 v15, v16

    goto :goto_1

    :catch_0
    move v15, v3

    :goto_1
    const-string v3, "deep_links"

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    move-object/from16 p1, v1

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/16 v17, 0x0

    if-eqz v3, :cond_10

    move-object/from16 v18, v2

    move/from16 v19, v4

    const/4 v2, 0x0

    :goto_2
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_f

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    move-object/from16 v20, v3

    new-instance v3, Lfm/j;

    invoke-direct {v3}, Lfm/j;-><init>()V

    move-object/from16 v21, v0

    const-string v0, "entity_id"

    invoke-static {v4, v0}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lfm/j;->e:Ljava/lang/String;

    const-string v0, "type"

    invoke-static {v4, v0}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lfm/j;->o:Ljava/lang/String;

    move-object/from16 v22, v11

    move v0, v12

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v11

    double-to-float v11, v11

    iput v11, v3, Lfm/j;->p:F

    const-string v11, "name"

    invoke-static {v4, v11}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lfm/j;->h:Ljava/lang/String;

    const-string v11, "description"

    invoke-static {v4, v11}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lfm/j;->i:Ljava/lang/String;

    const-string v11, "image_url"

    invoke-static {v4, v11}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lfm/j;->j:Ljava/lang/String;

    iput-object v9, v3, Lfm/j;->k:Ljava/lang/String;

    iput-object v10, v3, Lfm/j;->l:Ljava/lang/String;

    invoke-static {v4, v7}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lfm/j;->m:Ljava/lang/String;

    const-string v11, "metadata"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    iput-object v11, v3, Lfm/j;->n:Lorg/json/JSONObject;

    if-nez v11, :cond_4

    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    iput-object v11, v3, Lfm/j;->n:Lorg/json/JSONObject;

    :cond_4
    const-string v11, "routing_mode"

    invoke-static {v4, v11}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lfm/j;->q:Ljava/lang/String;

    const-string v11, "uri_scheme"

    invoke-static {v4, v11}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lfm/j;->r:Ljava/lang/String;

    const-string v11, "web_link"

    invoke-static {v4, v11}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lfm/j;->s:Ljava/lang/String;

    iput-object v8, v3, Lfm/j;->t:Ljava/lang/String;

    const-string v11, "click_tracking_link"

    invoke-static {v4, v11}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lfm/j;->u:Ljava/lang/String;

    const-string v11, "android_shortcut_id"

    invoke-static {v4, v11}, Ltm/a;->j0(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lfm/j;->v:Ljava/lang/String;

    const-string v11, "icon_category"

    const-string v12, "other"

    invoke-virtual {v4, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lfm/j;->w:Ljava/lang/String;

    invoke-virtual {v4, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lfm/j;->x:Ljava/lang/String;

    iget-object v4, v3, Lfm/j;->v:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    move-object/from16 v4, v17

    goto :goto_3

    :cond_5
    iget-object v4, v3, Lfm/j;->v:Ljava/lang/String;

    :goto_3
    if-eqz v4, :cond_8

    sget-object v11, Lw8/h0;->e:Lw8/h0;

    iget-object v12, v11, Lw8/h0;->d:Ljava/lang/Object;

    check-cast v12, Landroid/content/Context;

    iget-object v11, v11, Lw8/h0;->b:Ljava/lang/Object;

    check-cast v11, Lfm/b;

    iget-object v11, v11, Lfm/b;->i:Loc/a;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-class v11, Landroid/content/pm/LauncherApps;

    invoke-virtual {v12, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/content/pm/LauncherApps;

    :try_start_1
    new-instance v12, Landroid/content/pm/LauncherApps$ShortcutQuery;

    invoke-direct {v12}, Landroid/content/pm/LauncherApps$ShortcutQuery;-><init>()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v23, v6

    const/16 v6, 0xb

    :try_start_2
    invoke-virtual {v12, v6}, Landroid/content/pm/LauncherApps$ShortcutQuery;->setQueryFlags(I)Landroid/content/pm/LauncherApps$ShortcutQuery;

    invoke-virtual {v12, v8}, Landroid/content/pm/LauncherApps$ShortcutQuery;->setPackage(Ljava/lang/String;)Landroid/content/pm/LauncherApps$ShortcutQuery;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v6

    invoke-virtual {v11, v12, v6}, Landroid/content/pm/LauncherApps;->getShortcuts(Landroid/content/pm/LauncherApps$ShortcutQuery;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_7

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/content/pm/ShortcutInfo;

    invoke-virtual {v11}, Landroid/content/pm/ShortcutInfo;->isEnabled()Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-virtual {v11}, Landroid/content/pm/ShortcutInfo;->getId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    if-eqz v11, :cond_6

    move/from16 v4, v16

    goto :goto_4

    :catch_1
    move-object/from16 v23, v6

    :catch_2
    :cond_7
    const/4 v4, 0x0

    :goto_4
    if-nez v4, :cond_9

    goto :goto_8

    :cond_8
    move-object/from16 v23, v6

    :cond_9
    if-nez v15, :cond_d

    iget-object v4, v3, Lfm/j;->s:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    iget-object v6, v3, Lfm/j;->r:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_a

    move-object/from16 v6, v17

    goto :goto_5

    :cond_a
    iget-object v6, v3, Lfm/j;->r:Ljava/lang/String;

    :goto_5
    if-eqz v6, :cond_c

    iget-object v6, v3, Lfm/j;->r:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_b

    move-object/from16 v6, v17

    goto :goto_6

    :cond_b
    iget-object v6, v3, Lfm/j;->r:Ljava/lang/String;

    :goto_6
    const-string v11, "android-app://"

    invoke-virtual {v6, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c

    move/from16 v6, v16

    goto :goto_7

    :cond_c
    const/4 v6, 0x0

    :goto_7
    if-nez v4, :cond_d

    if-nez v6, :cond_d

    :goto_8
    move-object/from16 v3, v17

    :cond_d
    if-eqz v3, :cond_e

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_e
    add-int/lit8 v2, v2, 0x1

    move v12, v0

    move-object/from16 v3, v20

    move-object/from16 v0, v21

    move-object/from16 v11, v22

    move-object/from16 v6, v23

    goto/16 :goto_2

    :cond_f
    move-object/from16 v21, v0

    goto :goto_9

    :cond_10
    move-object/from16 v21, v0

    move-object/from16 v18, v2

    move/from16 v19, v4

    :goto_9
    move-object/from16 v22, v11

    move v0, v12

    if-nez v15, :cond_11

    const-string v2, "not_installed_max_results"

    const v3, 0x7fffffff

    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v1

    goto :goto_a

    :cond_11
    const/4 v3, 0x0

    :goto_a
    move-object v13, v1

    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_b

    :cond_12
    new-instance v17, Lfm/a;

    move-object/from16 v7, v17

    move-object/from16 v11, v22

    move v12, v0

    invoke-direct/range {v7 .. v13}, Lfm/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FLjava/util/List;)V

    :goto_b
    move-object/from16 v0, v17

    move-object/from16 v1, v21

    if-eqz v0, :cond_13

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_13
    :goto_c
    add-int/lit8 v4, v19, 0x1

    move-object v0, v1

    move-object/from16 v2, v18

    move-object/from16 v1, p1

    goto/16 :goto_0

    :cond_14
    move-object v1, v0

    move-object/from16 v18, v2

    new-instance v0, Lfm/o;

    invoke-direct {v0, v1}, Lfm/o;-><init>(Ljava/util/ArrayList;)V

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v2, v18

    iget-object v1, v2, Lg9/v1;->a:Lg9/w1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "SearchEngineBranch"

    const-string v4, "BranchSearchResult is received"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, v2, Lg9/v1;->b:Lkotlin/jvm/internal/z;

    iput-object v0, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object v0, v1, Lg9/w1;->l:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_15
    :goto_d
    return-void
.end method

.method public final build()Ldagger/hilt/android/components/ActivityComponent;
    .locals 2

    iget-object v0, p0, Lfe/g;->j:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    const-class v1, Landroid/app/Activity;

    invoke-static {v0, v1}, Ldagger/internal/Preconditions;->checkBuilderRequirement(Ljava/lang/Object;Ljava/lang/Class;)V

    new-instance v0, Lgl/i;

    iget-object v1, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast v1, Lgl/t;

    iget-object p0, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast p0, Lgl/k;

    invoke-direct {v0, v1, p0}, Lgl/i;-><init>(Lgl/t;Lgl/k;)V

    return-object v0
.end method

.method public final c(Ljava/lang/String;)Landroid/location/Location;
    .locals 3

    iget-object v0, p0, Lfe/g;->i:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroid/location/LocationManager;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    :try_start_0
    check-cast v0, Landroid/location/LocationManager;

    invoke-virtual {v0, p1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast p0, Landroid/location/LocationManager;

    invoke-virtual {p0, p1}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const-string p1, "TwilightManager"

    const-string v0, "Failed to get last known location"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    return-object v2
.end method

.method public final d(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 3

    iget-object v0, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v2, p0, Lfe/g;->j:Ljava/lang/Object;

    check-cast v2, [Ljava/lang/Class;

    :try_start_0
    invoke-virtual {p1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v0
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_1

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    :catch_0
    move-object p1, v1

    :catch_1
    :cond_0
    if-eqz p1, :cond_1

    iget-object p0, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Class;

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, p1

    :cond_2
    :goto_0
    return-object v1
.end method

.method public e(Ln4/b;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lfe/g;->j:Ljava/lang/Object;

    return-object p0
.end method

.method public final f(FFLjava/lang/Object;Ljava/lang/Object;FFF)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast v0, Ln4/b;

    iput p1, v0, Ln4/b;->a:F

    iput p2, v0, Ln4/b;->b:F

    iput-object p3, v0, Ln4/b;->c:Ljava/lang/Object;

    iput-object p4, v0, Ln4/b;->d:Ljava/lang/Object;

    iput p5, v0, Ln4/b;->e:F

    iput p6, v0, Ln4/b;->f:F

    iput p7, v0, Ln4/b;->g:F

    invoke-virtual {p0, v0}, Lfe/g;->e(Ln4/b;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final finalize()V
    .locals 1

    iget v0, p0, Lfe/g;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :pswitch_0
    invoke-virtual {p0}, Lfe/g;->k()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xc
        :pswitch_0
    .end packed-switch
.end method

.method public final varargs g(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Lfe/g;->d(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/AssertionError;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Unexpectedly could not call: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw p1

    :cond_0
    new-instance p2, Ljava/lang/AssertionError;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Method "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " not supported for object "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p2
.end method

.method public final varargs h(Ljava/lang/Object;[Ljava/lang/Object;)V
    .locals 1

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Lfe/g;->d(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_1
    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_0
    :goto_0
    return-void

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p0

    instance-of p1, p0, Ljava/lang/RuntimeException;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/lang/RuntimeException;

    throw p0

    :cond_1
    new-instance p1, Ljava/lang/AssertionError;

    const-string p2, "Unexpected exception"

    invoke-direct {p1, p2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw p1
.end method

.method public final i(ILg0/e;Landroidx/constraintlayout/widget/e;)Z
    .locals 6

    iget-object v0, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast v0, Lh0/b;

    iget-object v1, p2, Lg0/e;->o0:[I

    const/4 v2, 0x0

    aget v3, v1, v2

    iput v3, v0, Lh0/b;->a:I

    const/4 v3, 0x1

    aget v1, v1, v3

    iput v1, v0, Lh0/b;->b:I

    invoke-virtual {p2}, Lg0/e;->o()I

    move-result v1

    iput v1, v0, Lh0/b;->c:I

    iget-object v0, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast v0, Lh0/b;

    invoke-virtual {p2}, Lg0/e;->i()I

    move-result v1

    iput v1, v0, Lh0/b;->d:I

    iget-object v0, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast v0, Lh0/b;

    iput-boolean v2, v0, Lh0/b;->i:Z

    iput p1, v0, Lh0/b;->j:I

    iget p1, v0, Lh0/b;->a:I

    const/4 v1, 0x3

    if-ne p1, v1, :cond_0

    move p1, v3

    goto :goto_0

    :cond_0
    move p1, v2

    :goto_0
    iget v4, v0, Lh0/b;->b:I

    if-ne v4, v1, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    const/4 v4, 0x0

    if-eqz p1, :cond_2

    iget p1, p2, Lg0/e;->V:F

    cmpl-float p1, p1, v4

    if-lez p1, :cond_2

    move p1, v3

    goto :goto_2

    :cond_2
    move p1, v2

    :goto_2
    if-eqz v1, :cond_3

    iget v1, p2, Lg0/e;->V:F

    cmpl-float v1, v1, v4

    if-lez v1, :cond_3

    move v1, v3

    goto :goto_3

    :cond_3
    move v1, v2

    :goto_3
    const/4 v4, 0x4

    iget-object v5, p2, Lg0/e;->t:[I

    if-eqz p1, :cond_4

    aget p1, v5, v2

    if-ne p1, v4, :cond_4

    iput v3, v0, Lh0/b;->a:I

    :cond_4
    if-eqz v1, :cond_5

    aget p1, v5, v3

    if-ne p1, v4, :cond_5

    iput v3, v0, Lh0/b;->b:I

    :cond_5
    invoke-virtual {p3, p2, v0}, Landroidx/constraintlayout/widget/e;->b(Lg0/e;Lh0/b;)V

    iget-object p1, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast p1, Lh0/b;

    iget p1, p1, Lh0/b;->e:I

    invoke-virtual {p2, p1}, Lg0/e;->K(I)V

    iget-object p1, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast p1, Lh0/b;

    iget p1, p1, Lh0/b;->f:I

    invoke-virtual {p2, p1}, Lg0/e;->H(I)V

    iget-object p0, p0, Lfe/g;->i:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Lh0/b;

    iget-boolean p3, p1, Lh0/b;->h:Z

    iput-boolean p3, p2, Lg0/e;->E:Z

    iget p1, p1, Lh0/b;->g:I

    iput p1, p2, Lg0/e;->Z:I

    if-lez p1, :cond_6

    goto :goto_4

    :cond_6
    move v3, v2

    :goto_4
    iput-boolean v3, p2, Lg0/e;->E:Z

    check-cast p0, Lh0/b;

    iput v2, p0, Lh0/b;->j:I

    iget-boolean p0, p0, Lh0/b;->i:Z

    return p0
.end method

.method public final j(Lg0/f;III)V
    .locals 3

    iget v0, p1, Lg0/e;->a0:I

    iget v1, p1, Lg0/e;->b0:I

    const/4 v2, 0x0

    iput v2, p1, Lg0/e;->a0:I

    iput v2, p1, Lg0/e;->b0:I

    invoke-virtual {p1, p3}, Lg0/e;->K(I)V

    invoke-virtual {p1, p4}, Lg0/e;->H(I)V

    if-gez v0, :cond_0

    iput v2, p1, Lg0/e;->a0:I

    goto :goto_0

    :cond_0
    iput v0, p1, Lg0/e;->a0:I

    :goto_0
    if-gez v1, :cond_1

    iput v2, p1, Lg0/e;->b0:I

    goto :goto_1

    :cond_1
    iput v1, p1, Lg0/e;->b0:I

    :goto_1
    iget-object p0, p0, Lfe/g;->j:Ljava/lang/Object;

    check-cast p0, Lg0/f;

    iput p2, p0, Lg0/f;->s0:I

    invoke-virtual {p0}, Lg0/f;->N()V

    return-void
.end method

.method public final k()V
    .locals 1

    iget-object v0, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast v0, Landroid/os/Handler;

    iget-object p0, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final l(Lg0/f;)V
    .locals 8

    iget-object v0, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p1, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    if-ge v2, v0, :cond_2

    iget-object v4, p1, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg0/e;

    iget-object v5, v4, Lg0/e;->o0:[I

    aget v6, v5, v1

    const/4 v7, 0x3

    if-eq v6, v7, :cond_0

    aget v3, v5, v3

    if-ne v3, v7, :cond_1

    :cond_0
    iget-object v3, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    iget-object p0, p1, Lg0/f;->r0:Lh0/e;

    iput-boolean v3, p0, Lh0/e;->a:Z

    return-void
.end method

.method public final onCancel()V
    .locals 2

    iget-object v0, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast v0, Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->end()V

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/x0;->I(I)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Animator from operation "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lfe/g;->i:Ljava/lang/Object;

    check-cast p0, Landroidx/fragment/app/u1;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " has been canceled."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "FragmentManager"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lfe/g;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    iget-object v0, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast v0, Le0/i;

    const-string v1, "[ "

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    const/16 v2, 0x9

    if-ge v0, v2, :cond_0

    invoke-static {v1}, Lcom/honeyspace/ui/common/parser/a;->o(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast v2, Le0/i;

    iget-object v2, v2, Le0/i;->n:[F

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const-string v0, "] "

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/parser/a;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast p0, Le0/i;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method
