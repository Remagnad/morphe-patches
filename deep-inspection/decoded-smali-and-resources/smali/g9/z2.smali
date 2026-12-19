.class public final Lg9/z2;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Lf9/c1;

.field public final l:Landroid/content/ContentResolver;

.field public final m:Landroid/content/pm/PackageManager;

.field public final n:Ljava/lang/String;

.field public final o:Landroid/net/Uri;

.field public final p:I

.field public final q:I

.field public final r:I

.field public final s:I

.field public final t:I

.field public final u:I

.field public final v:I

.field public final w:I


# direct methods
.method public constructor <init>(Lf9/c1;Ljava/lang/String;Landroid/content/ContentResolver;Landroid/content/pm/PackageManager;)V
    .locals 1

    iget-object v0, p1, Lf9/c1;->a:Ljava/lang/String;

    invoke-direct {p0, v0, p2}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lg9/z2;->k:Lf9/c1;

    iput-object p3, p0, Lg9/z2;->l:Landroid/content/ContentResolver;

    iput-object p4, p0, Lg9/z2;->m:Landroid/content/pm/PackageManager;

    const-string p2, "SearchEngineSearchableV2"

    iput-object p2, p0, Lg9/z2;->n:Ljava/lang/String;

    iget-object p1, p1, Lf9/c1;->k:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "content://"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string p2, "parse(\"content://${searchable.authority}\")"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lg9/z2;->o:Landroid/net/Uri;

    const/4 p1, 0x1

    iput p1, p0, Lg9/z2;->p:I

    const/4 p2, 0x2

    iput p2, p0, Lg9/z2;->q:I

    const/4 p3, 0x4

    iput p3, p0, Lg9/z2;->r:I

    iput p1, p0, Lg9/z2;->s:I

    iput p2, p0, Lg9/z2;->t:I

    const/4 p1, 0x3

    iput p1, p0, Lg9/z2;->u:I

    iput p3, p0, Lg9/z2;->v:I

    const/4 p1, 0x5

    iput p1, p0, Lg9/z2;->w:I

    return-void
.end method


# virtual methods
.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    const-string v1, ", "

    new-instance v2, Lc9/w0;

    iget-object v3, v0, Lg9/f0;->h:Ljava/lang/String;

    iget-object v4, v0, Lg9/f0;->e:Ljava/lang/String;

    invoke-direct {v2, v4, v3}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, v0, Lg9/z2;->k:Lf9/c1;

    iget-object v4, v3, Lf9/c1;->d:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lc9/w0;->n(Ljava/lang/String;)V

    iget-object v4, v3, Lf9/c1;->e:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lc9/w0;->h(Ljava/lang/String;)V

    iget-object v4, v3, Lf9/c1;->f:Landroid/content/ComponentName;

    iput-object v4, v2, Lc9/w0;->j:Landroid/content/ComponentName;

    iget-object v4, v3, Lf9/c1;->g:Ljava/lang/String;

    iput-object v4, v2, Lc9/w0;->h:Ljava/lang/String;

    iget-object v4, v3, Lf9/c1;->h:Landroid/graphics/drawable/Drawable;

    iput-object v4, v2, Lc9/w0;->i:Landroid/graphics/drawable/Drawable;

    iget-object v4, v3, Lf9/c1;->o:Landroid/content/Intent;

    iput-object v4, v2, Lc9/w0;->l:Landroid/content/Intent;

    iget-object v4, v3, Lf9/c1;->n:Landroid/content/Intent;

    const-string v5, "query"

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v4, :cond_3

    sget-object v8, Lg9/l3;->a:Ljava/util/HashMap;

    iget-object v8, v2, Lc9/w0;->f:Ljava/lang/String;

    iget-object v9, v0, Lg9/z2;->l:Landroid/content/ContentResolver;

    const-string v10, "resolver"

    invoke-static {v9, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v10, v0, Lg9/z2;->m:Landroid/content/pm/PackageManager;

    const-string v11, "packageManager"

    invoke-static {v10, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "packageName"

    invoke-static {v8, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v11, Lg9/l3;->a:Ljava/util/HashMap;

    invoke-virtual {v11, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    invoke-virtual {v11, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/Intent;

    goto :goto_1

    :cond_0
    new-instance v12, Landroid/content/Intent;

    const-string v13, "com.samsung.android.search.intent.ACTION_CONTENT_SEARCH"

    invoke-direct {v12, v13}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v8}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v10, v12, v6}, Landroid/content/pm/PackageManager;->queryIntentContentProviders(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v10

    const-string v12, "packageManager.queryInte\u2026          0\n            )"

    invoke-static {v10, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move-object v12, v7

    :cond_1
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/content/pm/ResolveInfo;

    iget-object v13, v13, Landroid/content/pm/ResolveInfo;->providerInfo:Landroid/content/pm/ProviderInfo;

    iget-object v13, v13, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "content://"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v13

    const-string v14, "parse(\n                \"\u2026authority}\"\n            )"

    invoke-static {v13, v14}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "getInfo"

    invoke-virtual {v9, v13, v14, v7, v7}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v13

    if-eqz v13, :cond_1

    const-string v12, "inAppSearchActivity"

    const-class v14, Landroid/content/Intent;

    invoke-virtual {v13, v12, v14}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/os/Parcelable;

    check-cast v12, Landroid/content/Intent;

    goto :goto_0

    :cond_2
    invoke-virtual {v11, v8, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v8, v12

    :goto_1
    if-eqz v8, :cond_4

    iget-object v4, v2, Lc9/w0;->b:Ljava/lang/String;

    invoke-virtual {v8, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-object v4, v8

    goto :goto_2

    :cond_3
    move-object v4, v7

    :cond_4
    :goto_2
    iput-object v4, v2, Lc9/w0;->k:Landroid/content/Intent;

    iget-object v4, v0, Lg9/z2;->o:Landroid/net/Uri;

    invoke-virtual {v4}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v8

    iget-object v9, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-virtual {v8, v5, v9}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    const-string v8, "requestId"

    const-string v9, "-1"

    invoke-virtual {v5, v8, v9}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    const-string v8, "limit"

    const-string v9, "20"

    invoke-virtual {v5, v8, v9}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v9

    const-string v5, "buildTargetUri()"

    invoke-static {v9, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "Call: "

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v3, Lf9/c1;->a:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v15, v0, Lg9/z2;->n:Ljava/lang/String;

    invoke-static {v15, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v8, v0, Lg9/z2;->l:Landroid/content/ContentResolver;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v5, p1

    iget-object v14, v5, Lg9/v;->b:Landroid/os/CancellationSignal;

    invoke-virtual/range {v8 .. v14}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v5

    if-eqz v5, :cond_7

    :try_start_0
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    invoke-interface {v5, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget v6, v0, Lg9/z2;->p:I

    invoke-interface {v5, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget v8, v0, Lg9/z2;->q:I

    invoke-interface {v5, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    iget v9, v0, Lg9/z2;->r:I

    invoke-interface {v5, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-interface {v5}, Landroid/database/Cursor;->getCount()I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "response: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", ql="

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v15, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "totalCount"

    invoke-static {v9, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v2, Lc9/w0;->d:I

    new-instance v1, Lc9/d0;

    invoke-direct {v1}, Lc9/d0;-><init>()V

    :goto_3
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v0, v5, v8}, Lg9/z2;->j(Landroid/database/Cursor;Ljava/lang/String;)Lmm/f;

    move-result-object v3

    iget-object v4, v3, Lmm/f;->e:Ljava/lang/Object;

    iget-object v3, v3, Lmm/f;->h:Ljava/lang/Object;

    check-cast v3, Lc9/i0;

    iget-object v6, v1, Lc9/i0;->a:Ljava/lang/String;

    invoke-static {v6, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v9, v2, Lc9/w0;->e:Ljava/util/ArrayList;

    if-nez v6, :cond_5

    :try_start_1
    new-instance v1, Lc9/d0;

    invoke-direct {v1}, Lc9/d0;-><init>()V

    move-object v6, v4

    check-cast v6, Ljava/lang/String;

    const-string v10, "<set-?>"

    invoke-static {v6, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v1, Lc9/i0;->f:Ljava/lang/String;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v4}, Lc9/i0;->i(Ljava/lang/String;)V

    invoke-virtual {v1}, Lc9/i0;->f()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :cond_6
    invoke-static {v5, v7}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-static {v5, v1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "query: empty for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    :goto_4
    invoke-static {v2}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final j(Landroid/database/Cursor;Ljava/lang/String;)Lmm/f;
    .locals 7

    iget v0, p0, Lg9/z2;->s:I

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lg9/z2;->t:I

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lg9/z2;->u:I

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lg9/z2;->v:I

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    if-nez v3, :cond_0

    move-object v3, v4

    :cond_0
    iget v5, p0, Lg9/z2;->w:I

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "Widget"

    invoke-static {p2, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    new-instance p2, Lc9/g0;

    invoke-direct {p2}, Lc9/g0;-><init>()V

    const-string v6, "widgetCnt"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    iput p1, p2, Lc9/g0;->m:I

    goto :goto_0

    :cond_1
    new-instance p2, Lc9/d;

    invoke-direct {p2}, Lc9/d;-><init>()V

    :goto_0
    if-nez v1, :cond_2

    move-object v1, v4

    :cond_2
    invoke-virtual {p2, v1}, Lc9/i0;->i(Ljava/lang/String;)V

    if-nez v2, :cond_3

    move-object v2, v4

    :cond_3
    iput-object v2, p2, Lc9/i0;->b:Ljava/lang/String;

    const/4 p1, 0x0

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_4

    goto :goto_1

    :cond_4
    move v2, p1

    goto :goto_2

    :cond_5
    :goto_1
    move v2, v1

    :goto_2
    const/4 v6, 0x0

    if-eqz v2, :cond_6

    move-object v0, v6

    goto :goto_3

    :cond_6
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    :goto_3
    iput-object v0, p2, Lc9/i0;->g:Landroid/net/Uri;

    if-eqz v5, :cond_7

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_8

    :cond_7
    move p1, v1

    :cond_8
    if-eqz p1, :cond_9

    goto :goto_4

    :cond_9
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "intentStr"

    invoke-static {v5, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intent://"

    invoke-static {v5, v0, v4}, Ldn/n;->y0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Luh/a;->E(Landroid/content/Intent;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    const-string p1, "com.samsung.android.app.tips"

    iget-object p0, p0, Lg9/f0;->e:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    const p0, 0x10008000

    invoke-virtual {v6, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_a
    :goto_4
    iput-object v6, p2, Lc9/i0;->i:Landroid/content/Intent;

    new-instance p0, Lmm/f;

    invoke-direct {p0, v3, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method
