.class public final Lg9/y2;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Lf9/c1;

.field public final l:Landroid/app/SearchableInfo;

.field public final m:Landroid/content/ContentResolver;

.field public final n:Ljava/lang/String;

.field public final o:I

.field public final p:Ljava/lang/String;

.field public final q:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lf9/c1;Ljava/lang/String;Landroid/app/SearchableInfo;Landroid/content/ContentResolver;)V
    .locals 1

    const-string v0, "keyword"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lf9/c1;->a:Ljava/lang/String;

    invoke-direct {p0, v0, p2}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lg9/y2;->k:Lf9/c1;

    iput-object p3, p0, Lg9/y2;->l:Landroid/app/SearchableInfo;

    iput-object p4, p0, Lg9/y2;->m:Landroid/content/ContentResolver;

    const-string p1, "SearchEngineSearchableLegacy"

    iput-object p1, p0, Lg9/y2;->n:Ljava/lang/String;

    const/16 p1, 0x14

    iput p1, p0, Lg9/y2;->o:I

    const-string p1, "intent_extra_from"

    iput-object p1, p0, Lg9/y2;->p:Ljava/lang/String;

    const-string p1, "intent_extra_target_type"

    iput-object p1, p0, Lg9/y2;->q:Ljava/lang/String;

    return-void
.end method

.method public static m(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    iget-object p2, p0, Lg9/f0;->e:Ljava/lang/String;

    iget-object v0, p0, Lg9/y2;->l:Landroid/app/SearchableInfo;

    :try_start_0
    iget-object v1, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lg9/y2;->k(Landroid/app/SearchableInfo;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    if-eqz v3, :cond_4

    iget-object v1, p0, Lg9/f0;->h:Ljava/lang/String;

    iget-object v8, p1, Lg9/v;->b:Landroid/os/CancellationSignal;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-lez v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v5

    :goto_0
    const/4 v9, 0x0

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Landroid/app/SearchableInfo;->getSuggestSelection()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Landroid/app/SearchableInfo;->semShouldIncludeInInsightSearch()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v1}, Lg9/y2;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_1
    new-array v2, v4, [Ljava/lang/String;

    aput-object v1, v2, v5

    invoke-virtual {v0}, Landroid/app/SearchableInfo;->getSuggestSelection()Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    move-object v6, v2

    goto :goto_1

    :cond_2
    move-object v5, v9

    move-object v6, v5

    :goto_1
    iget-object v2, p0, Lg9/y2;->m:Landroid/content/ContentResolver;

    const/4 v4, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_3

    :try_start_1
    invoke-virtual {p1}, Lg9/v;->b()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0}, Lg9/f0;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v0, v2, v1}, Lg9/y2;->j(Landroid/content/Context;Landroid/app/SearchableInfo;Ljava/lang/String;Landroid/database/Cursor;)Lc9/w0;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {v1, v9}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object v9, p1

    goto :goto_2

    :catchall_0
    move-exception p1

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-static {v1, p1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    :cond_3
    :goto_2
    if-nez v9, :cond_5

    :cond_4
    new-instance v9, Lc9/v0;

    iget-object p1, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {v9, p2, p1}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    :catch_0
    invoke-virtual {v0}, Landroid/app/SearchableInfo;->getSuggestPackage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "queryImpl: fail get result "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lg9/y2;->n:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v9, Lc9/v0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {v9, p2, p0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_3
    invoke-static {v9}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final j(Landroid/content/Context;Landroid/app/SearchableInfo;Ljava/lang/String;Landroid/database/Cursor;)Lc9/w0;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    invoke-interface/range {p4 .. p4}, Landroid/database/Cursor;->getCount()I

    move-result v4

    invoke-virtual/range {p2 .. p2}, Landroid/app/SearchableInfo;->getSuggestPackage()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Search Result Cursor Size ["

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lg9/y2;->n:Ljava/lang/String;

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface/range {p4 .. p4}, Landroid/database/Cursor;->getCount()I

    move-result v4

    new-instance v6, Lc9/w0;

    invoke-virtual/range {p0 .. p0}, Lg9/f0;->a()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Lg9/f0;->b()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Landroid/app/SearchableInfo;->getSuggestPackage()Ljava/lang/String;

    move-result-object v7

    const-string v8, "searchableInfo.suggestPackage"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Lc9/w0;->n(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Landroid/app/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "searchableInfo.searchActivity.className"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Lc9/w0;->h(Ljava/lang/String;)V

    iget-object v7, v0, Lg9/y2;->k:Lf9/c1;

    invoke-virtual {v7}, Lf9/c1;->d()Landroid/content/ComponentName;

    move-result-object v8

    invoke-virtual {v6, v8}, Lc9/w0;->l(Landroid/content/ComponentName;)V

    invoke-virtual {v7}, Lf9/c1;->f()Landroid/content/Intent;

    move-result-object v8

    if-nez v8, :cond_0

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    invoke-virtual {v7}, Lf9/c1;->g()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v8

    :cond_0
    invoke-virtual {v6, v8}, Lc9/w0;->m(Landroid/content/Intent;)V

    invoke-virtual/range {p0 .. p0}, Lg9/f0;->b()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lc9/w0;->o(Ljava/lang/String;)V

    invoke-virtual {v7}, Lf9/c1;->c()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lc9/w0;->k(Ljava/lang/String;)V

    invoke-virtual {v7}, Lf9/c1;->b()Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Lc9/w0;->j(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v4}, Lc9/w0;->i(I)V

    invoke-virtual {v7}, Lf9/c1;->h()Landroid/content/Intent;

    move-result-object v7

    const-string v8, "query"

    if-eqz v7, :cond_1

    invoke-virtual {v6}, Lc9/w0;->e()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    :goto_0
    invoke-virtual {v6, v7}, Lc9/w0;->p(Landroid/content/Intent;)V

    if-nez v4, :cond_2

    invoke-virtual/range {p0 .. p0}, Lg9/f0;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "buildResult: empty result for "

    invoke-static {v1, v0, v5}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v6

    :cond_2
    invoke-virtual/range {p2 .. p2}, Landroid/app/SearchableInfo;->semGetSearchLayoutStyle()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_3

    const-string v4, "suggest_template_default"

    :cond_3
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p4 .. p4}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_1
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_0

    goto :goto_2

    :sswitch_0
    const-string v9, "suggest_template_content_voice"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    goto :goto_2

    :cond_4
    sget-object v9, Lc9/t0;->e:Lc9/t0;

    invoke-virtual {v9, v3, v1}, Lc9/t0;->d(Landroid/database/Cursor;Landroid/app/SearchableInfo;)Lc9/i0;

    move-result-object v9

    goto :goto_3

    :sswitch_1
    const-string v9, "suggest_template_content_music"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    goto :goto_2

    :cond_5
    sget-object v9, Lc9/r0;->e:Lc9/r0;

    invoke-virtual {v9, v3, v1}, Lc9/r0;->d(Landroid/database/Cursor;Landroid/app/SearchableInfo;)Lc9/i0;

    move-result-object v9

    goto :goto_3

    :sswitch_2
    const-string v9, "suggest_template_content_image"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_6

    goto :goto_2

    :cond_6
    invoke-static {v3, v1}, Lc9/p0;->d(Landroid/database/Cursor;Landroid/app/SearchableInfo;)Lc9/l;

    move-result-object v9

    goto :goto_3

    :sswitch_3
    const-string v9, "suggest_template_history_web"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    goto :goto_2

    :cond_7
    sget-object v9, Lc9/q0;->e:Lc9/q0;

    invoke-virtual {v9, v3, v1}, Lc9/q0;->d(Landroid/database/Cursor;Landroid/app/SearchableInfo;)Lc9/i0;

    move-result-object v9

    goto :goto_3

    :sswitch_4
    const-string v9, "suggest_template_history_call"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_8

    goto :goto_2

    :cond_8
    sget-object v9, Lc9/s0;->e:Lc9/s0;

    invoke-virtual {v9, v3, v1}, Lc9/s0;->d(Landroid/database/Cursor;Landroid/app/SearchableInfo;)Lc9/i0;

    move-result-object v9

    goto :goto_3

    :sswitch_5
    const-string v9, "suggest_template_planner"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_9

    goto :goto_2

    :cond_9
    sget-object v9, Lc9/p0;->e:Lc9/p0;

    invoke-virtual {v9, v3, v1}, Lc9/p0;->e(Landroid/database/Cursor;Landroid/app/SearchableInfo;)Lc9/i0;

    move-result-object v9

    goto :goto_3

    :goto_2
    invoke-static {v3, v1}, Lc9/o0;->d(Landroid/database/Cursor;Landroid/app/SearchableInfo;)Lc9/d;

    move-result-object v9

    :goto_3
    invoke-virtual {v9}, Lc9/i0;->f()Z

    move-result v10

    if-eqz v10, :cond_a

    const/4 v9, 0x0

    move-object/from16 p1, v4

    goto/16 :goto_e

    :cond_a
    invoke-virtual {v9}, Lc9/i0;->e()Landroid/content/Intent;

    move-result-object v10

    if-nez v10, :cond_19

    invoke-virtual/range {p2 .. p2}, Landroid/app/SearchableInfo;->getSuggestIntentAction()Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {p2 .. p2}, Landroid/app/SearchableInfo;->getSuggestIntentData()Ljava/lang/String;

    move-result-object v11

    invoke-virtual/range {p2 .. p2}, Landroid/app/SearchableInfo;->getSearchActivity()Landroid/content/ComponentName;

    move-result-object v12

    const-string v13, "suggest_target_type"

    invoke-static {v3, v13}, Lg9/y2;->m(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "suggest_intent_action"

    invoke-static {v3, v14}, Lg9/y2;->m(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "suggest_intent_data"

    invoke-static {v3, v15}, Lg9/y2;->m(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v1, "suggest_intent_data_id"

    invoke-static {v3, v1}, Lg9/y2;->m(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 p1, v4

    const-string v4, "suggest_intent_extra_data"

    invoke-static {v3, v4}, Lg9/y2;->m(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v3, Landroid/content/Intent;

    if-nez v14, :cond_b

    goto :goto_4

    :cond_b
    move-object v10, v14

    :goto_4
    invoke-direct {v3, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz v15, :cond_d

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_c

    goto :goto_5

    :cond_c
    const/4 v10, 0x0

    goto :goto_6

    :cond_d
    :goto_5
    const/4 v10, 0x1

    :goto_6
    if-eqz v10, :cond_10

    if-eqz v11, :cond_f

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_e

    goto :goto_7

    :cond_e
    const/4 v10, 0x0

    goto :goto_8

    :cond_f
    :goto_7
    const/4 v10, 0x1

    :goto_8
    if-nez v10, :cond_15

    :cond_10
    if-nez v15, :cond_11

    goto :goto_9

    :cond_11
    move-object v11, v15

    :goto_9
    invoke-static {v11}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    if-eqz v10, :cond_14

    if-eqz v1, :cond_12

    invoke-static {v10, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    goto :goto_a

    :cond_12
    const/4 v1, 0x0

    :goto_a
    if-nez v1, :cond_13

    goto :goto_b

    :cond_13
    move-object v10, v1

    goto :goto_b

    :cond_14
    const/4 v10, 0x0

    :goto_b
    invoke-virtual {v3, v10}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    :cond_15
    if-eqz v4, :cond_16

    const-string v1, "intent_extra_data_key"

    invoke-virtual {v3, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_16
    if-eqz v2, :cond_17

    invoke-virtual {v3, v8, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_17
    if-eqz v13, :cond_18

    iget-object v1, v0, Lg9/y2;->q:Ljava/lang/String;

    invoke-virtual {v3, v1, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_18
    invoke-virtual {v3, v12}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    iget-object v1, v0, Lg9/y2;->p:Ljava/lang/String;

    const-string v4, "com.samsung.android.app.galaxyfinder"

    invoke-virtual {v3, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const v1, 0x10008000

    invoke-virtual {v3, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v9, v3}, Lc9/i0;->j(Landroid/content/Intent;)V

    goto :goto_c

    :cond_19
    move-object/from16 p1, v4

    :goto_c
    invoke-virtual {v9}, Lc9/i0;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc9/d0;

    if-nez v3, :cond_1a

    new-instance v3, Lc9/d0;

    invoke-direct {v3}, Lc9/d0;-><init>()V

    const-string v4, "<set-?>"

    invoke-static {v1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v3, Lc9/i0;->f:Ljava/lang/String;

    const/4 v4, 0x0

    iput v4, v3, Lc9/i0;->e:I

    invoke-interface {v5, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v1, v4

    goto :goto_d

    :cond_1a
    const/4 v1, 0x0

    :goto_d
    invoke-virtual {v3}, Lc9/i0;->a()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v3

    iget v4, v0, Lg9/y2;->o:I

    if-lt v3, v4, :cond_1b

    goto :goto_f

    :cond_1b
    move v9, v1

    :goto_e
    invoke-interface/range {p4 .. p4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_21

    move v1, v9

    :goto_f
    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1c
    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc9/d0;

    if-eqz v2, :cond_1c

    invoke-virtual {v2}, Lc9/i0;->a()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Lc9/i0;->h(I)V

    invoke-virtual {v2}, Lc9/i0;->b()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1e

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1d

    goto :goto_11

    :cond_1d
    move v3, v1

    goto :goto_12

    :cond_1e
    :goto_11
    const/4 v3, 0x1

    :goto_12
    if-nez v3, :cond_1f

    invoke-virtual {v6}, Lc9/w0;->b()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v2}, Lc9/i0;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lc9/i0;->i(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1f
    invoke-virtual {v6}, Lc9/w0;->b()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v2}, Lc9/i0;->a()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_10

    :cond_20
    return-object v6

    :cond_21
    move-object/from16 v4, p1

    move-object/from16 v1, p2

    move-object/from16 v3, p4

    goto/16 :goto_1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x72565998 -> :sswitch_5
        0x5d5cb453 -> :sswitch_4
        0x5dd9febf -> :sswitch_3
        0x7906be2b -> :sswitch_2
        0x794302f5 -> :sswitch_1
        0x79bef602 -> :sswitch_0
    .end sparse-switch
.end method

.method public final k(Landroid/app/SearchableInfo;Ljava/lang/String;)Landroid/net/Uri;
    .locals 4

    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "content"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/app/SearchableInfo;->getSuggestAuthority()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/app/SearchableInfo;->getSuggestPath()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/util/StringTokenizer;

    invoke-virtual {p1}, Landroid/app/SearchableInfo;->getSuggestPath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "/"

    invoke-direct {v1, v2, v3}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/app/SearchableInfo;->semShouldIncludeInInsightSearch()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "search_suggest_regex_query"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    goto :goto_1

    :cond_1
    const-string v1, "search_suggest_query"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    :goto_1
    invoke-virtual {p1}, Landroid/app/SearchableInfo;->getSuggestSelection()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p1}, Landroid/app/SearchableInfo;->semShouldIncludeInInsightSearch()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0, p2}, Lg9/y2;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    goto :goto_2

    :cond_2
    invoke-virtual {v0, p2}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    :cond_3
    :goto_2
    invoke-virtual {p1}, Landroid/app/SearchableInfo;->semShouldIncludeInInsightSearch()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lg9/f0;->b()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    iget p0, p0, Lg9/y2;->o:I

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "limit"

    invoke-virtual {v0, p1, p0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    :cond_4
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public final l(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_15

    sget-object v0, Lg9/b;->s:Lg9/b;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\\.+"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    const-string v3, "str"

    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "&"

    invoke-static {v3, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "\n"

    const-string v6, ""

    if-nez v4, :cond_14

    const-string v4, "|"

    invoke-static {v4, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14

    invoke-static {v6, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14

    invoke-static {v5, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14

    const-string v7, "."

    invoke-static {v7, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    goto/16 :goto_7

    :cond_0
    const-string v8, "\\p{Space}+"

    invoke-static {v8}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v9

    const-string v10, "compile(pattern)"

    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, " . "

    invoke-virtual {v9, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1, v10}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v9, "nativePattern.matcher(in\u2026).replaceAll(replacement)"

    invoke-static {p1, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ldn/f;

    invoke-direct {v10, v8}, Ldn/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, p1}, Ldn/f;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v8

    const/4 v10, 0x0

    if-nez v8, :cond_3

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v8

    invoke-interface {p1, v8}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v8

    :cond_1
    invoke-interface {v8}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v8}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    const/4 v12, 0x1

    if-nez v11, :cond_2

    move v11, v12

    goto :goto_0

    :cond_2
    move v11, v10

    :goto_0
    if-nez v11, :cond_1

    invoke-interface {v8}, Ljava/util/ListIterator;->nextIndex()I

    move-result v8

    add-int/2addr v8, v12

    invoke-static {p1, v8}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    goto :goto_1

    :cond_3
    sget-object p1, Lnm/o;->e:Lnm/o;

    :goto_1
    new-array v8, v10, [Ljava/lang/String;

    invoke-interface {p1, v8}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    array-length v8, p1

    :goto_2
    if-ge v10, v8, :cond_13

    aget-object v11, p1, v10

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v2, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/regex/Matcher;->matches()Z

    move-result v11

    if-eqz v11, :cond_11

    aget-object v11, p1, v10

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v8, -0x1

    if-ge v10, v11, :cond_12

    add-int/lit8 v11, v10, 0x1

    aget-object v11, p1, v11

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v2, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/regex/Matcher;->matches()Z

    move-result v11

    if-nez v11, :cond_12

    sget-object v11, Lg9/b;->t:Lg9/b;

    invoke-static {v0, v11}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v4, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    goto :goto_3

    :cond_5
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_6
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v3, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    goto :goto_4

    :cond_7
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_8
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_f

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v7, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_8

    goto :goto_3

    :cond_9
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_a
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_b

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v3, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_a

    goto :goto_4

    :cond_b
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_c
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v4, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_c

    :goto_3
    move-object v11, v4

    goto :goto_5

    :cond_d
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_e
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_f

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v7, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_e

    :goto_4
    move-object v11, v3

    goto :goto_5

    :cond_f
    const/4 v11, 0x0

    :goto_5
    if-eqz v11, :cond_10

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_10
    invoke-virtual {v9}, Ljava/util/ArrayList;->clear()V

    goto :goto_6

    :cond_11
    aget-object v11, p1, v10

    if-eqz v11, :cond_12

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_12
    :goto_6
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_2

    :cond_13
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_8

    :cond_14
    :goto_7
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :cond_15
    :goto_8
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "doEncodeQuery() mQueryText l: "

    invoke-static {v1, v0}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lg9/y2;->n:Ljava/lang/String;

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1
.end method
