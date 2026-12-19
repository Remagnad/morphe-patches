.class public final Lg9/k2;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Landroid/content/ContentResolver;

.field public final l:Lf9/m0;

.field public final m:Ljava/lang/String;

.field public final n:Ljava/lang/String;

.field public final o:Ljava/lang/String;

.field public final p:Ljava/lang/String;

.field public final q:Ljava/lang/String;

.field public final r:Ljava/lang/String;

.field public final s:Ljava/lang/String;

.field public final t:Ljava/lang/String;

.field public final u:Ljava/lang/String;

.field public final v:Ljava/lang/String;

.field public final w:Landroid/net/Uri;

.field public final x:Ljava/lang/String;

.field public final y:Ljava/lang/String;

.field public final z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/ContentResolver;Lf9/m0;)V
    .locals 1

    const-string v0, "packageDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "com.samsung.android.app.galaxyfinder/moreoptions"

    invoke-direct {p0, v0, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lg9/k2;->k:Landroid/content/ContentResolver;

    iput-object p3, p0, Lg9/k2;->l:Lf9/m0;

    const-string p1, "com.google.android.googlequicksearchbox"

    iput-object p1, p0, Lg9/k2;->m:Ljava/lang/String;

    const-string p1, "com.google.android.googlequicksearchbox.SearchActivity"

    iput-object p1, p0, Lg9/k2;->n:Ljava/lang/String;

    const-string p1, "com.google.android.youtube"

    iput-object p1, p0, Lg9/k2;->o:Ljava/lang/String;

    const-string p1, "com.google.android.youtube.app.honeycomb.Shell$HomeActivity"

    iput-object p1, p0, Lg9/k2;->p:Ljava/lang/String;

    const-string p1, "utm_source"

    iput-object p1, p0, Lg9/k2;->q:Ljava/lang/String;

    const-string p1, "com.samsung.android.app.galaxyfinder"

    iput-object p1, p0, Lg9/k2;->r:Ljava/lang/String;

    const-string p1, "utm_medium"

    iput-object p1, p0, Lg9/k2;->s:Ljava/lang/String;

    const-string p1, "search"

    iput-object p1, p0, Lg9/k2;->t:Ljava/lang/String;

    const-string p1, "utm_campaign"

    iput-object p1, p0, Lg9/k2;->u:Ljava/lang/String;

    const-string p1, "sfinder"

    iput-object p1, p0, Lg9/k2;->v:Ljava/lang/String;

    const-string p1, "content://com.google.settings/partner"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lg9/k2;->w:Landroid/net/Uri;

    const-string p1, "name"

    iput-object p1, p0, Lg9/k2;->x:Ljava/lang/String;

    const-string p1, "value"

    iput-object p1, p0, Lg9/k2;->y:Ljava/lang/String;

    const-string p1, "search_client_id"

    iput-object p1, p0, Lg9/k2;->z:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    new-instance p2, Lc9/w0;

    iget-object v0, p0, Lg9/f0;->h:Ljava/lang/String;

    const-string v1, "com.samsung.android.app.galaxyfinder/moreoptions"

    invoke-direct {p2, v1, v0}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v0, Le9/c;->a:Z

    const/4 v1, 0x0

    const-string v2, "android.intent.action.VIEW"

    if-nez v0, :cond_6

    invoke-static {}, Lf9/o;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, v1

    goto/16 :goto_3

    :cond_0
    new-instance v0, Lc9/i;

    invoke-direct {v0}, Lc9/i;-><init>()V

    invoke-virtual {p1}, Lg9/v;->c()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f1302ac

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "searchContext.resources.\u2026link_google\n            )"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, v0, Lc9/i0;->a:Ljava/lang/String;

    iget-object v3, p0, Lg9/k2;->m:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lc9/i;->l(Ljava/lang/String;)V

    iget-object v3, p0, Lg9/k2;->n:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lc9/i;->k(Ljava/lang/String;)V

    iget-object v3, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-virtual {p1}, Lg9/v;->e()Z

    move-result v4

    const-string v5, "https://www.google.com/search?"

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v5

    :try_start_0
    iget-object v6, p0, Lg9/k2;->k:Landroid/content/ContentResolver;

    if-eqz v6, :cond_2

    iget-object v7, p0, Lg9/k2;->w:Landroid/net/Uri;

    const/4 v8, 0x0

    iget-object v9, p0, Lg9/k2;->x:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " = ? "

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/String;

    iget-object v11, p0, Lg9/k2;->z:Ljava/lang/String;

    const/4 v12, 0x0

    aput-object v11, v10, v12

    const/4 v11, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v6, :cond_2

    :try_start_1
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_1

    iget-object v7, p0, Lg9/k2;->y:Ljava/lang/String;

    invoke-interface {v6, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {v6, v1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_1
    invoke-static {v6, v1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception v7

    :try_start_3
    throw v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v8

    :try_start_4
    invoke-static {v6, v7}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v8
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_2
    :goto_0
    const-string v6, "ro.com.google.clientidbase.ms"

    invoke-static {v6}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_4

    if-eqz v4, :cond_3

    const-string v4, "tablet-"

    goto :goto_1

    :cond_3
    const-string v4, "ms-"

    :goto_1
    invoke-static {v4, v6}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_2

    :cond_4
    move-object v7, v1

    :goto_2
    if-eqz v7, :cond_5

    const-string v4, "client"

    invoke-virtual {v5, v4, v7}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    :cond_5
    const-string v4, "q"

    invoke-virtual {v5, v4, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v5}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    const-string v4, "parse(\"https://www.googl\u2026eyword)\n        }.build()"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 v3, 0x10210000

    invoke-virtual {v4, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v0, v4}, Lc9/i0;->j(Landroid/content/Intent;)V

    :goto_3
    if-eqz v0, :cond_6

    invoke-virtual {p2}, Lc9/w0;->b()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    :cond_6
    new-instance v0, Landroid/content/ComponentName;

    iget-object v3, p0, Lg9/k2;->o:Ljava/lang/String;

    iget-object v4, p0, Lg9/k2;->p:Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, p0, Lg9/k2;->l:Lf9/m0;

    invoke-virtual {v5, v0}, Lf9/m0;->a(Landroid/content/ComponentName;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_4

    :cond_7
    new-instance v1, Lc9/i;

    invoke-direct {v1}, Lc9/i;-><init>()V

    invoke-virtual {p1}, Lg9/v;->c()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f1302ad

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "searchContext.resources.\u2026.search_web_link_youtube)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, v1, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lc9/i;->l(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Lc9/i;->k(Ljava/lang/String;)V

    iget-object p1, p0, Lg9/f0;->h:Ljava/lang/String;

    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v4, "https"

    invoke-virtual {v0, v4}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    const-string v4, "www.youtube.com"

    invoke-virtual {v0, v4}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    const-string v4, "results"

    invoke-virtual {v0, v4}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    const-string v4, "search_query"

    invoke-virtual {v0, v4, p1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    iget-object p1, p0, Lg9/k2;->q:Ljava/lang/String;

    iget-object v4, p0, Lg9/k2;->r:Ljava/lang/String;

    invoke-virtual {v0, p1, v4}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    iget-object p1, p0, Lg9/k2;->s:Ljava/lang/String;

    iget-object v4, p0, Lg9/k2;->t:Ljava/lang/String;

    invoke-virtual {v0, p1, v4}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    iget-object p1, p0, Lg9/k2;->u:Ljava/lang/String;

    iget-object p0, p0, Lg9/k2;->v:Ljava/lang/String;

    invoke-virtual {v0, p1, p0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p0

    const-string p1, "Builder().apply {\n      \u2026MPAIGN)\n        }.build()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 p0, 0x14010000

    invoke-virtual {p1, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iput-object p1, v1, Lc9/i0;->i:Landroid/content/Intent;

    :goto_4
    if-eqz v1, :cond_8

    invoke-virtual {p2}, Lc9/w0;->b()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    invoke-static {p2}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
