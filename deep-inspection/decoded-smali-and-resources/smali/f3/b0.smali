.class public final Lf3/b0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/Class;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/util/ArrayList;

.field public final e:Ljava/util/ArrayList;

.field public final f:Ljava/util/ArrayList;

.field public g:Ljava/util/concurrent/Executor;

.field public h:Ljava/util/concurrent/Executor;

.field public i:Z

.field public final j:I

.field public k:Z

.field public l:Z

.field public final m:J

.field public final n:Lf/u0;

.field public final o:Ljava/util/LinkedHashSet;

.field public p:Ljava/util/HashSet;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf3/b0;->a:Landroid/content/Context;

    iput-object p2, p0, Lf3/b0;->b:Ljava/lang/Class;

    iput-object p3, p0, Lf3/b0;->c:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lf3/b0;->d:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lf3/b0;->e:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lf3/b0;->f:Ljava/util/ArrayList;

    const/4 p1, 0x1

    iput p1, p0, Lf3/b0;->j:I

    iput-boolean p1, p0, Lf3/b0;->k:Z

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lf3/b0;->m:J

    new-instance p1, Lf/u0;

    const/16 p2, 0x14

    invoke-direct {p1, p2}, Lf/u0;-><init>(I)V

    iput-object p1, p0, Lf3/b0;->n:Lf/u0;

    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lf3/b0;->o:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public final a()Lf3/d0;
    .locals 22

    move-object/from16 v0, p0

    iget-object v1, v0, Lf3/b0;->g:Ljava/util/concurrent/Executor;

    if-nez v1, :cond_0

    iget-object v2, v0, Lf3/b0;->h:Ljava/util/concurrent/Executor;

    if-nez v2, :cond_0

    sget-object v1, Ll/a;->c:Lf/t0;

    iput-object v1, v0, Lf3/b0;->h:Ljava/util/concurrent/Executor;

    iput-object v1, v0, Lf3/b0;->g:Ljava/util/concurrent/Executor;

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    iget-object v2, v0, Lf3/b0;->h:Ljava/util/concurrent/Executor;

    if-nez v2, :cond_1

    iput-object v1, v0, Lf3/b0;->h:Ljava/util/concurrent/Executor;

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    iget-object v1, v0, Lf3/b0;->h:Ljava/util/concurrent/Executor;

    iput-object v1, v0, Lf3/b0;->g:Ljava/util/concurrent/Executor;

    :cond_2
    :goto_0
    iget-object v1, v0, Lf3/b0;->p:Ljava/util/HashSet;

    iget-object v14, v0, Lf3/b0;->o:Ljava/util/LinkedHashSet;

    const/4 v2, 0x1

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v14, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v2

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    const-string v0, "Inconsistency detected. A Migration was supplied to addMigration(Migration... migrations) that has a start or end version equal to a start version supplied to fallbackToDestructiveMigrationFrom(int... startVersions). Start version: "

    invoke-static {v0, v3}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    new-instance v5, Lqh/a;

    invoke-direct {v5}, Lqh/a;-><init>()V

    iget-wide v3, v0, Lf3/b0;->m:J

    const-wide/16 v6, 0x0

    cmp-long v1, v3, v6

    const-string v17, "Required value was null."

    if-lez v1, :cond_6

    iget-object v0, v0, Lf3/b0;->c:Ljava/lang/String;

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Cannot create auto-closing database for an in-memory database."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    new-instance v1, Lf3/k;

    iget-object v4, v0, Lf3/b0;->c:Ljava/lang/String;

    iget-object v6, v0, Lf3/b0;->n:Lf/u0;

    iget-object v7, v0, Lf3/b0;->d:Ljava/util/ArrayList;

    iget-boolean v8, v0, Lf3/b0;->i:Z

    iget v3, v0, Lf3/b0;->j:I

    if-eqz v3, :cond_2c

    iget-object v9, v0, Lf3/b0;->a:Landroid/content/Context;

    const-string v15, "context"

    invoke-static {v9, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v18, 0x2

    const/4 v10, 0x3

    if-eq v3, v2, :cond_7

    move v10, v3

    goto :goto_2

    :cond_7
    const-string v2, "activity"

    invoke-virtual {v9, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type android.app.ActivityManager"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/app/ActivityManager;

    invoke-virtual {v2}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_2

    :cond_8
    move/from16 v10, v18

    :goto_2
    iget-object v11, v0, Lf3/b0;->g:Ljava/util/concurrent/Executor;

    if-eqz v11, :cond_2b

    iget-object v12, v0, Lf3/b0;->h:Ljava/util/concurrent/Executor;

    if-eqz v12, :cond_2a

    iget-boolean v13, v0, Lf3/b0;->k:Z

    iget-boolean v3, v0, Lf3/b0;->l:Z

    iget-object v2, v0, Lf3/b0;->e:Ljava/util/ArrayList;

    move-object/from16 v16, v15

    iget-object v15, v0, Lf3/b0;->f:Ljava/util/ArrayList;

    const/4 v0, 0x1

    move-object/from16 v19, v2

    move-object v2, v1

    move/from16 v20, v3

    move-object v3, v9

    move v9, v10

    move-object v10, v11

    move-object v11, v12

    move v12, v13

    move/from16 v13, v20

    move-object/from16 v21, v16

    move-object/from16 v16, v15

    move-object/from16 v15, v19

    invoke-direct/range {v2 .. v16}, Lf3/k;-><init>(Landroid/content/Context;Ljava/lang/String;Lqh/a;Lf/u0;Ljava/util/ArrayList;ZILjava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZLjava/util/LinkedHashSet;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    const-string v2, ".canonicalName"

    move-object/from16 v3, p0

    iget-object v3, v3, Lf3/b0;->b:Ljava/lang/Class;

    const-string v4, "klass"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v4

    invoke-static {v4}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v4}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    const-string v6, "fullPackage"

    invoke-static {v4, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x0

    if-nez v6, :cond_9

    move v6, v0

    goto :goto_3

    :cond_9
    move v6, v7

    :goto_3
    if-eqz v6, :cond_a

    goto :goto_4

    :cond_a
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v6, v0

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "this as java.lang.String).substring(startIndex)"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_4
    const/16 v6, 0x2e

    const/16 v8, 0x5f

    invoke-virtual {v5, v6, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    const-string v8, "this as java.lang.String\u2026replace(oldChar, newChar)"

    invoke-static {v5, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "_Impl"

    invoke-virtual {v5, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :try_start_0
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_b

    move v8, v0

    goto :goto_5

    :cond_b
    move v8, v7

    :goto_5
    if-eqz v8, :cond_c

    move-object v4, v5

    goto :goto_6

    :cond_c
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_6
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    invoke-static {v4, v0, v6}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    const-string v6, "null cannot be cast to non-null type java.lang.Class<T of androidx.room.Room.getGeneratedImplementation>"

    invoke-static {v4, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2, v1}, Lf3/d0;->f(Lf3/k;)Lk3/f;

    move-result-object v3

    iput-object v3, v2, Lf3/d0;->d:Lk3/f;

    invoke-virtual {v2}, Lf3/d0;->i()Ljava/util/Set;

    move-result-object v3

    new-instance v4, Ljava/util/BitSet;

    invoke-direct {v4}, Ljava/util/BitSet;-><init>()V

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    iget-object v6, v2, Lf3/d0;->h:Ljava/util/LinkedHashMap;

    const/4 v8, -0x1

    iget-object v9, v1, Lf3/k;->p:Ljava/util/List;

    if-eqz v5, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Class;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    add-int/2addr v10, v8

    if-ltz v10, :cond_f

    :goto_8
    add-int/lit8 v11, v10, -0x1

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-virtual {v4, v10}, Ljava/util/BitSet;->set(I)V

    move v8, v10

    goto :goto_9

    :cond_d
    if-gez v11, :cond_e

    goto :goto_9

    :cond_e
    move v10, v11

    goto :goto_8

    :cond_f
    :goto_9
    if-ltz v8, :cond_10

    move v10, v0

    goto :goto_a

    :cond_10
    move v10, v7

    :goto_a
    if-eqz v10, :cond_11

    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v6, v5, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "A required auto migration spec ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") is missing in the database configuration."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_12
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v3, v8

    if-ltz v3, :cond_15

    :goto_b
    add-int/lit8 v5, v3, -0x1

    invoke-virtual {v4, v3}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    if-eqz v3, :cond_14

    if-gez v5, :cond_13

    goto :goto_c

    :cond_13
    move v3, v5

    goto :goto_b

    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unexpected auto migration specs found. Annotate AutoMigrationSpec implementation with @ProvidedAutoMigrationSpec annotation or remove this spec from the builder."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    :goto_c
    invoke-virtual {v2, v6}, Lf3/d0;->g(Ljava/util/LinkedHashMap;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_16
    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvi/a;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v1, Lf3/k;->d:Lf/u0;

    iget-object v6, v5, Lf/u0;->h:Ljava/lang/Object;

    check-cast v6, Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_18

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    if-nez v6, :cond_17

    sget-object v6, Lnm/p;->e:Lnm/p;

    :cond_17
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    goto :goto_e

    :cond_18
    move v6, v7

    :goto_e
    if-nez v6, :cond_16

    new-array v6, v0, [Lvi/a;

    aput-object v4, v6, v7

    invoke-virtual {v5, v6}, Lf/u0;->t([Lvi/a;)V

    goto :goto_d

    :cond_19
    invoke-virtual {v2}, Lf3/d0;->h()Lk3/f;

    move-result-object v3

    const-class v4, Lf3/m0;

    invoke-static {v4, v3}, Lf3/d0;->q(Ljava/lang/Class;Lk3/f;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf3/m0;

    if-eqz v3, :cond_1a

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1a
    invoke-virtual {v2}, Lf3/d0;->h()Lk3/f;

    move-result-object v3

    const-class v4, Lf3/d;

    invoke-static {v4, v3}, Lf3/d0;->q(Ljava/lang/Class;Lk3/f;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf3/d;

    iget-object v4, v2, Lf3/d0;->e:Lf3/u;

    if-nez v3, :cond_29

    iget v3, v1, Lf3/k;->g:I

    const/4 v5, 0x3

    if-ne v3, v5, :cond_1b

    move v3, v0

    goto :goto_f

    :cond_1b
    move v3, v7

    :goto_f
    invoke-virtual {v2}, Lf3/d0;->h()Lk3/f;

    move-result-object v5

    invoke-interface {v5, v3}, Lk3/f;->setWriteAheadLoggingEnabled(Z)V

    iget-object v3, v1, Lf3/k;->e:Ljava/util/List;

    iput-object v3, v2, Lf3/d0;->g:Ljava/util/List;

    iget-object v3, v1, Lf3/k;->h:Ljava/util/concurrent/Executor;

    iput-object v3, v2, Lf3/d0;->b:Ljava/util/concurrent/Executor;

    new-instance v3, Lf/s0;

    iget-object v5, v1, Lf3/k;->i:Ljava/util/concurrent/Executor;

    invoke-direct {v3, v5, v0}, Lf/s0;-><init>(Ljava/util/concurrent/Executor;I)V

    iput-object v3, v2, Lf3/d0;->c:Lf/s0;

    iget-boolean v3, v1, Lf3/k;->f:Z

    iput-boolean v3, v2, Lf3/d0;->f:Z

    iget-object v12, v1, Lf3/k;->j:Landroid/content/Intent;

    if-eqz v12, :cond_1e

    iget-object v11, v1, Lf3/k;->b:Ljava/lang/String;

    if-eqz v11, :cond_1d

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v10, v1, Lf3/k;->a:Landroid/content/Context;

    move-object/from16 v3, v21

    invoke-static {v10, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lf3/x;

    iget-object v5, v4, Lf3/u;->a:Lf3/d0;

    iget-object v14, v5, Lf3/d0;->b:Ljava/util/concurrent/Executor;

    if-eqz v14, :cond_1c

    move-object v9, v3

    move-object v13, v4

    invoke-direct/range {v9 .. v14}, Lf3/x;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Lf3/u;Ljava/util/concurrent/Executor;)V

    iput-object v3, v4, Lf3/u;->k:Lf3/x;

    goto :goto_10

    :cond_1c
    const-string v0, "internalQueryExecutor"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_1d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1e
    :goto_10
    invoke-virtual {v2}, Lf3/d0;->j()Ljava/util/Map;

    move-result-object v3

    new-instance v4, Ljava/util/BitSet;

    invoke-direct {v4}, Ljava/util/BitSet;-><init>()V

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    iget-object v6, v1, Lf3/k;->o:Ljava/util/List;

    if-eqz v5, :cond_25

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Class;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_11
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Class;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v11

    add-int/2addr v11, v8

    if-ltz v11, :cond_22

    :goto_12
    add-int/lit8 v12, v11, -0x1

    invoke-interface {v6, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v13

    if-eqz v13, :cond_20

    invoke-virtual {v4, v11}, Ljava/util/BitSet;->set(I)V

    goto :goto_14

    :cond_20
    if-gez v12, :cond_21

    goto :goto_13

    :cond_21
    move v11, v12

    goto :goto_12

    :cond_22
    :goto_13
    move v11, v8

    :goto_14
    if-ltz v11, :cond_23

    move v12, v0

    goto :goto_15

    :cond_23
    move v12, v7

    :goto_15
    if-eqz v12, :cond_24

    iget-object v12, v2, Lf3/d0;->l:Ljava/util/LinkedHashMap;

    invoke-interface {v6, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    invoke-interface {v12, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    :cond_24
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "A required type converter ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ") for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is missing in the database configuration."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_25
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v0, v8

    if-ltz v0, :cond_28

    :goto_16
    add-int/lit8 v1, v0, -0x1

    invoke-virtual {v4, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v3

    if-eqz v3, :cond_27

    if-gez v1, :cond_26

    goto :goto_17

    :cond_26
    move v0, v1

    goto :goto_16

    :cond_27
    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected type converter "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ". Annotate TypeConverter class with @ProvidedTypeConverter annotation or remove this converter from the builder."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_28
    :goto_17
    return-object v2

    :cond_29
    const/4 v0, 0x0

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "autoCloser"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    throw v0

    :catch_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Failed to create an instance of "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_1
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Cannot access the constructor "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_2
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot find implementation for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " does not exist"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2c
    const/4 v0, 0x0

    throw v0
.end method

.method public final b()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lf3/b0;->k:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lf3/b0;->l:Z

    return-void
.end method
