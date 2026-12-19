.class public Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;
.super Landroid/content/ContentProvider;
.source "SourceFile"


# static fields
.field public static final j:Landroid/net/Uri;

.field public static final k:Landroid/net/Uri;

.field public static final l:Landroid/net/Uri;

.field public static final m:Landroid/net/Uri;

.field public static final n:Landroid/content/UriMatcher;


# instance fields
.field public volatile e:Luk/a;

.field public h:Landroid/database/sqlite/SQLiteDatabase;

.field public i:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    sget-object v0, Lvk/a;->a:Landroid/net/Uri;

    sput-object v0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->j:Landroid/net/Uri;

    sget-object v0, Lvk/e;->a:Landroid/net/Uri;

    sput-object v0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->k:Landroid/net/Uri;

    sget-object v0, Lvk/b;->a:Landroid/net/Uri;

    sput-object v0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->l:Landroid/net/Uri;

    sget-object v0, Lvk/d;->a:Landroid/net/Uri;

    sput-object v0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->m:Landroid/net/Uri;

    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    const-string v1, "com.samsung.app.honeyspace.edge.history.cocktailprovider"

    const-string v2, "cocktail_history"

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "cocktail_history/#"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "panel_history"

    const/4 v3, 0x5

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "panel_history/#"

    const/4 v3, 0x6

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "handler_size_history"

    const/4 v3, 0x7

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "ontrimmemory_history"

    const/16 v3, 0x8

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->n:Landroid/content/UriMatcher;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->h:Landroid/database/sqlite/SQLiteDatabase;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->i:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method

.method public static b(ILandroid/net/Uri;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 v1, 0x5

    if-eq p0, v1, :cond_0

    const/4 v1, 0x7

    if-eq p0, v1, :cond_0

    const/16 v1, 0x8

    if-eq p0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    const/4 v1, 0x2

    if-le p0, v1, :cond_1

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static c(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x5

    if-eq p0, v0, :cond_2

    const/4 v0, 0x6

    if-eq p0, v0, :cond_2

    const/4 v0, 0x7

    if-ne p0, v0, :cond_0

    const-string p0, "handler_size_history"

    return-object p0

    :cond_0
    const/16 v0, 0x8

    if-ne p0, v0, :cond_1

    const-string p0, "ontrimmemory_history"

    return-object p0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The type is not found. matchType ="

    invoke-static {v1, p0}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    const-string p0, "panel_history"

    return-object p0

    :cond_3
    const-string p0, "cocktail_history"

    return-object p0
.end method


# virtual methods
.method public final a()Luk/a;
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->e:Luk/a;

    if-nez v0, :cond_3

    const-class v0, Luk/a;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->e:Luk/a;

    if-nez v1, :cond_2

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Luk/a;->e:Luk/a;

    if-nez v2, :cond_1

    const-class v2, Luk/a;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget-object v3, Luk/a;->e:Luk/a;

    if-nez v3, :cond_0

    const-string v3, "create CocktailDBHelper"

    invoke-static {v3}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    new-instance v3, Luk/a;

    invoke-direct {v3, v1}, Luk/a;-><init>(Landroid/content/Context;)V

    sput-object v3, Luk/a;->e:Luk/a;

    invoke-static {}, Landroid/os/Trace;->endSection()V

    :cond_0
    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0

    :cond_1
    :goto_0
    sget-object v1, Luk/a;->e:Luk/a;

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->e:Luk/a;

    :cond_2
    monitor-exit v0

    goto :goto_1

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    :cond_3
    :goto_1
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->e:Luk/a;

    return-object p0
.end method

.method public final call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 9

    const-string v0, "call method="

    const-string v1, "Edge.CocktailProvider"

    invoke-static {v0, p1, v1}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-nez p3, :cond_0

    invoke-super {p0, p1, p2, p3}, Landroid/content/ContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v2, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "updateHandlerSizeHistory"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_1
    const-string v0, "updatePanelHistory"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_2
    const-string v0, "updateOnTrimMemoryHistory"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_3
    const-string v0, "updateCocktailHistory"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    :goto_0
    const/4 v0, 0x0

    packed-switch v2, :pswitch_data_0

    move-object v2, v0

    goto :goto_1

    :pswitch_0
    new-instance v2, Lvk/b;

    invoke-direct {v2}, Lvk/b;-><init>()V

    goto :goto_1

    :pswitch_1
    new-instance v2, Lvk/e;

    invoke-direct {v2}, Lvk/e;-><init>()V

    goto :goto_1

    :pswitch_2
    new-instance v2, Lvk/d;

    invoke-direct {v2}, Lvk/d;-><init>()V

    goto :goto_1

    :pswitch_3
    new-instance v2, Lvk/a;

    invoke-direct {v2}, Lvk/a;-><init>()V

    :goto_1
    if-nez v2, :cond_5

    invoke-super {p0, p1, p2, p3}, Landroid/content/ContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    :cond_5
    invoke-virtual {v2}, Lg/b;->f()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2}, Lg/b;->j()Ljava/lang/String;

    move-result-object v4

    const-string v5, "name"

    invoke-virtual {p3, v5, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lg/b;->h()I

    move-result v2

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_6

    goto :goto_2

    :cond_6
    new-instance v7, Landroid/content/ContentValues;

    invoke-direct {v7}, Landroid/content/ContentValues;-><init>()V

    invoke-virtual {v7, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const-string v6, "timestamp"

    invoke-virtual {v7, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-virtual {p0, v3, v7}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    :goto_2
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, " ORDER BY timestamp DESC LIMIT -1 OFFSET "

    const-string v7, "_id IN (SELECT _id FROM "

    if-ltz v2, :cond_8

    if-lez v2, :cond_7

    :try_start_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :catch_0
    move-exception v0

    goto :goto_4

    :cond_7
    move-object v2, v0

    :goto_3
    invoke-virtual {v5, v3, v2, v0}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :goto_4
    const-string v2, "truncateHistory"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_5
    invoke-super {p0, p1, p2, p3}, Landroid/content/ContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x5d6f5839 -> :sswitch_3
        0x686ffba9 -> :sswitch_2
        0x727d8d59 -> :sswitch_1
        0x75803c52 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final d()Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->h:Landroid/database/sqlite/SQLiteDatabase;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->a()Luk/a;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->h:Landroid/database/sqlite/SQLiteDatabase;

    :cond_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->h:Landroid/database/sqlite/SQLiteDatabase;

    return-object p0
.end method

.method public final delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 2

    sget-object v0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->n:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->c(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->b(ILandroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->d()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/String;

    aput-object p1, p3, v0

    invoke-virtual {p0, v1, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->d()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    invoke-virtual {p0, v1, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move v0, p0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return v0
.end method

.method public final dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 0

    const-string p1, "[Cocktail History]"

    sget-object p3, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->j:Landroid/net/Uri;

    invoke-virtual {p0, p2, p1, p3}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->e(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/net/Uri;)V

    const-string p1, "[Panel History]"

    sget-object p3, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->k:Landroid/net/Uri;

    invoke-virtual {p0, p2, p1, p3}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->e(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/net/Uri;)V

    const-string p1, "[Handler Size History]"

    sget-object p3, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->l:Landroid/net/Uri;

    invoke-virtual {p0, p2, p1, p3}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->e(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/net/Uri;)V

    const-string p1, "[OnTrim Memory History]"

    sget-object p3, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->m:Landroid/net/Uri;

    invoke-virtual {p0, p2, p1, p3}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->e(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/net/Uri;)V

    return-void
.end method

.method public final e(Ljava/io/PrintWriter;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 7

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p3

    invoke-virtual/range {v0 .. v6}, Landroid/content/ContentProvider;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p0

    if-nez p0, :cond_1

    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_0
    return-void

    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-eqz p2, :cond_2

    new-instance p2, Lvk/c;

    invoke-direct {p2}, Lvk/c;-><init>()V

    const-string p3, "_id"

    invoke-interface {p0, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p3

    invoke-interface {p0, p3}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    iput p3, p2, Lvk/c;->a:I

    const-string p3, "name"

    invoke-interface {p0, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p3

    invoke-interface {p0, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lvk/c;->b:Ljava/lang/String;

    const-string p3, "timestamp"

    invoke-interface {p0, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p3

    invoke-interface {p0, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, p2, Lvk/c;->c:J

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
.end method

.method public final getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->n:Landroid/content/UriMatcher;

    invoke-virtual {p0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p0

    const/4 p1, 0x1

    if-eq p0, p1, :cond_5

    const/4 p1, 0x2

    if-eq p0, p1, :cond_4

    const/4 p1, 0x5

    if-eq p0, p1, :cond_3

    const/4 p1, 0x6

    if-eq p0, p1, :cond_2

    const/4 p1, 0x7

    if-eq p0, p1, :cond_1

    const/16 p1, 0x8

    if-eq p0, p1, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const-string p0, "vnd.android.cursor.item/vnd.com.samsung.app.honeyspace.edge.history.cocktailprovider.ontrimmemory_history"

    return-object p0

    :cond_1
    const-string p0, "vnd.android.cursor.dir/vnd.com.samsung.app.honeyspace.edge.history.cocktailprovider.handler_size_history"

    return-object p0

    :cond_2
    const-string p0, "vnd.android.cursor.dir/vnd.com.samsung.app.honeyspace.edge.history.cocktailprovider.panel_history"

    return-object p0

    :cond_3
    const-string p0, "vnd.android.cursor.item/vnd.com.samsung.app.honeyspace.edge.history.cocktailprovider.panel_history"

    return-object p0

    :cond_4
    const-string p0, "vnd.android.cursor.dir/vnd.com.samsung.app.honeyspace.edge.history.cocktailprovider.cocktail_history"

    return-object p0

    :cond_5
    const-string p0, "vnd.android.cursor.item/vnd.com.samsung.app.honeyspace.edge.history.cocktailprovider.cocktail_history"

    return-object p0
.end method

.method public final insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 7

    const-string v0, "Failed to add trigger tableName="

    const-string v1, "insert illegal type: "

    sget-object v2, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->n:Landroid/content/UriMatcher;

    invoke-virtual {v2, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v3

    invoke-static {v3}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->c(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eq v3, v5, :cond_3

    const/4 v5, 0x2

    if-eq v3, v5, :cond_3

    const/4 v5, 0x5

    if-eq v3, v5, :cond_2

    const/4 v5, 0x6

    if-eq v3, v5, :cond_2

    const/4 v5, 0x7

    if-eq v3, v5, :cond_1

    const/16 v5, 0x8

    if-eq v3, v5, :cond_0

    :try_start_0
    const-string p0, "Edge.CocktailProvider"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v6

    :cond_0
    sget-object p1, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->m:Landroid/net/Uri;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->l:Landroid/net/Uri;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->k:Landroid/net/Uri;

    goto :goto_0

    :cond_3
    sget-object p1, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->j:Landroid/net/Uri;

    :goto_0
    move-object v6, p1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->d()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    const-string p1, ""

    invoke-virtual {p0, v4, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p0

    const-wide/16 v1, 0x0

    cmp-long p2, p0, v1

    if-ltz p2, :cond_4

    invoke-static {v6, p0, p1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p0

    goto :goto_1

    :cond_4
    new-instance p0, Landroid/database/SQLException;

    invoke-virtual {v0, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/database/SQLException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    move-object p0, v6

    :goto_1
    return-object p0
.end method

.method public final onCreate()Z
    .locals 0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->a()Luk/a;

    const/4 p0, 0x1

    return p0
.end method

.method public final query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p1

    const-string v2, "_id = "

    const-string v3, "Table is empty. uri= "

    :try_start_0
    sget-object v4, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->n:Landroid/content/UriMatcher;

    invoke-virtual {v4, v1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v4

    invoke-static {v4}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->c(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v1}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->b(ILandroid/net/Uri;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_2

    new-instance v7, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v7}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    invoke-virtual {v7, v5}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    if-eqz v4, :cond_0

    invoke-virtual {v2, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/database/sqlite/SQLiteQueryBuilder;->appendWhere(Ljava/lang/CharSequence;)V

    :cond_0
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->i:Landroid/database/sqlite/SQLiteDatabase;

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->a()Luk/a;

    move-result-object v1

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->i:Landroid/database/sqlite/SQLiteDatabase;

    :cond_1
    iget-object v8, v0, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->i:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move-object/from16 v14, p5

    invoke-virtual/range {v7 .. v14}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "update: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->n:Landroid/content/UriMatcher;

    invoke-virtual {v1, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    if-eqz p4, :cond_0

    array-length v4, p4

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_0

    aget-object v6, p4, v5

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    const-string v2, "Edge.CocktailProvider"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->c(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->b(ILandroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    :try_start_0
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->d()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    const-string p3, "_id=?"

    const/4 p4, 0x1

    new-array p4, p4, [Ljava/lang/String;

    aput-object p1, p4, v3

    invoke-virtual {p0, v1, p2, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/history/CocktailProvider;->d()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    invoke-virtual {p0, v1, p2, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    move v3, p0

    goto :goto_2

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    return v3
.end method
