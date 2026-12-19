.class public final Ll3/f;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "SourceFile"


# static fields
.field public static final synthetic n:I


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lj4/c;

.field public final i:Lf3/i0;

.field public final j:Z

.field public k:Z

.field public final l:Lm3/a;

.field public m:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lj4/c;Lf3/i0;Z)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    iget v5, p4, Lf3/i0;->a:I

    new-instance v6, Ll3/d;

    invoke-direct {v6, p4, p3}, Ll3/d;-><init>(Lf3/i0;Lj4/c;)V

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;ILandroid/database/DatabaseErrorHandler;)V

    iput-object p1, p0, Ll3/f;->e:Landroid/content/Context;

    iput-object p3, p0, Ll3/f;->h:Lj4/c;

    iput-object p4, p0, Ll3/f;->i:Lf3/i0;

    iput-boolean p5, p0, Ll3/f;->j:Z

    new-instance p3, Lm3/a;

    if-nez p2, :cond_0

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p4, "randomUUID().toString()"

    invoke-static {p2, p4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    const-string p4, "context.cacheDir"

    invoke-static {p1, p4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p4, 0x0

    invoke-direct {p3, p2, p1, p4}, Lm3/a;-><init>(Ljava/lang/String;Ljava/io/File;Z)V

    iput-object p3, p0, Ll3/f;->l:Lm3/a;

    return-void
.end method


# virtual methods
.method public final N(Z)Lk3/b;
    .locals 3

    iget-object v0, p0, Ll3/f;->l:Lm3/a;

    :try_start_0
    iget-boolean v1, p0, Ll3/f;->m:Z

    const/4 v2, 0x0

    if-nez v1, :cond_0

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getDatabaseName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Lm3/a;->a(Z)V

    iput-boolean v2, p0, Ll3/f;->k:Z

    invoke-virtual {p0, p1}, Ll3/f;->Z(Z)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    iget-boolean v2, p0, Ll3/f;->k:Z

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Ll3/f;->close()V

    invoke-virtual {p0, p1}, Ll3/f;->N(Z)Lk3/b;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Lm3/a;->b()V

    return-object p0

    :cond_1
    :try_start_1
    invoke-virtual {p0, v1}, Ll3/f;->U(Landroid/database/sqlite/SQLiteDatabase;)Ll3/c;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v0}, Lm3/a;->b()V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Lm3/a;->b()V

    throw p0
.end method

.method public final U(Landroid/database/sqlite/SQLiteDatabase;)Ll3/c;
    .locals 1

    const-string v0, "sqLiteDatabase"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ll3/f;->h:Lj4/c;

    invoke-static {p0, p1}, Le2/b;->f(Lj4/c;Landroid/database/sqlite/SQLiteDatabase;)Ll3/c;

    move-result-object p0

    return-object p0
.end method

.method public final Y(Z)Landroid/database/sqlite/SQLiteDatabase;
    .locals 1

    const-string v0, "{\n                super.\u2026eDatabase()\n            }"

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    return-object p0
.end method

.method public final Z(Z)Landroid/database/sqlite/SQLiteDatabase;
    .locals 5

    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getDatabaseName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ll3/f;->e:Landroid/content/Context;

    if-eqz v0, :cond_0

    invoke-virtual {v1, v0}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Invalid database parent file, not a directory: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SupportSQLite"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Ll3/f;->Y(Z)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V

    const-wide/16 v2, 0x1f4

    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :try_start_2
    invoke-virtual {p0, p1}, Ll3/f;->Y(Z)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object p0

    :catchall_1
    move-exception v2

    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V

    instance-of v3, v2, Ll3/e;

    if-eqz v3, :cond_3

    check-cast v2, Ll3/e;

    iget v3, v2, Ll3/e;->e:I

    invoke-static {v3}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v3

    iget-object v2, v2, Ll3/e;->h:Ljava/lang/Throwable;

    if-eqz v3, :cond_2

    const/4 v4, 0x1

    if-eq v3, v4, :cond_2

    const/4 v4, 0x2

    if-eq v3, v4, :cond_2

    const/4 v4, 0x3

    if-eq v3, v4, :cond_2

    instance-of v3, v2, Landroid/database/sqlite/SQLiteException;

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    throw v2

    :cond_2
    throw v2

    :cond_3
    instance-of v3, v2, Landroid/database/sqlite/SQLiteException;

    if-eqz v3, :cond_5

    if-eqz v0, :cond_4

    iget-boolean v3, p0, Ll3/f;->j:Z

    if-eqz v3, :cond_4

    :goto_0
    invoke-virtual {v1, v0}, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z

    :try_start_3
    invoke-virtual {p0, p1}, Ll3/f;->Y(Z)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0
    :try_end_3
    .catch Ll3/e; {:try_start_3 .. :try_end_3} :catch_1

    return-object p0

    :catch_1
    move-exception p0

    iget-object p0, p0, Ll3/e;->h:Ljava/lang/Throwable;

    throw p0

    :cond_4
    throw v2

    :cond_5
    throw v2
.end method

.method public final close()V
    .locals 3

    iget-object v0, p0, Ll3/f;->l:Lm3/a;

    :try_start_0
    iget-boolean v1, v0, Lm3/a;->a:Z

    invoke-virtual {v0, v1}, Lm3/a;->a(Z)V

    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V

    iget-object v1, p0, Ll3/f;->h:Lj4/c;

    const/4 v2, 0x0

    iput-object v2, v1, Lj4/c;->h:Ljava/lang/Object;

    const/4 v1, 0x0

    iput-boolean v1, p0, Ll3/f;->m:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Lm3/a;->b()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Lm3/a;->b()V

    throw p0
.end method

.method public final onConfigure(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    const-string v0, "db"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Ll3/f;->i:Lf3/i0;

    invoke-virtual {p0, p1}, Ll3/f;->U(Landroid/database/sqlite/SQLiteDatabase;)Ll3/c;

    move-result-object p0

    invoke-virtual {v0, p0}, Lf3/i0;->c(Ll3/c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    new-instance p1, Ll3/e;

    const/4 v0, 0x1

    invoke-direct {p1, v0, p0}, Ll3/e;-><init>(ILjava/lang/Throwable;)V

    throw p1
.end method

.method public final onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    const-string v0, "sqLiteDatabase"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Ll3/f;->i:Lf3/i0;

    invoke-virtual {p0, p1}, Ll3/f;->U(Landroid/database/sqlite/SQLiteDatabase;)Ll3/c;

    move-result-object p0

    invoke-virtual {v0, p0}, Lf3/i0;->d(Ll3/c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    new-instance p1, Ll3/e;

    const/4 v0, 0x2

    invoke-direct {p1, v0, p0}, Ll3/e;-><init>(ILjava/lang/Throwable;)V

    throw p1
.end method

.method public final onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 1

    const-string v0, "db"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ll3/f;->k:Z

    :try_start_0
    iget-object v0, p0, Ll3/f;->i:Lf3/i0;

    invoke-virtual {p0, p1}, Ll3/f;->U(Landroid/database/sqlite/SQLiteDatabase;)Ll3/c;

    move-result-object p0

    invoke-virtual {v0, p0, p2, p3}, Lf3/i0;->e(Ll3/c;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    new-instance p1, Ll3/e;

    const/4 p2, 0x4

    invoke-direct {p1, p2, p0}, Ll3/e;-><init>(ILjava/lang/Throwable;)V

    throw p1
.end method

.method public final onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    const-string v0, "db"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Ll3/f;->k:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Ll3/f;->i:Lf3/i0;

    invoke-virtual {p0, p1}, Ll3/f;->U(Landroid/database/sqlite/SQLiteDatabase;)Ll3/c;

    move-result-object p1

    invoke-virtual {v0, p1}, Lf3/i0;->f(Ll3/c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance p1, Ll3/e;

    const/4 v0, 0x5

    invoke-direct {p1, v0, p0}, Ll3/e;-><init>(ILjava/lang/Throwable;)V

    throw p1

    :cond_0
    :goto_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Ll3/f;->m:Z

    return-void
.end method

.method public final onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 1

    const-string v0, "sqLiteDatabase"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ll3/f;->k:Z

    :try_start_0
    iget-object v0, p0, Ll3/f;->i:Lf3/i0;

    invoke-virtual {p0, p1}, Ll3/f;->U(Landroid/database/sqlite/SQLiteDatabase;)Ll3/c;

    move-result-object p0

    invoke-virtual {v0, p0, p2, p3}, Lf3/i0;->g(Ll3/c;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    new-instance p1, Ll3/e;

    const/4 p2, 0x3

    invoke-direct {p1, p2, p0}, Ll3/e;-><init>(ILjava/lang/Throwable;)V

    throw p1
.end method
