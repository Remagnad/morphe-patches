.class public final Lr6/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lt6/a;
.implements Ly0/x;
.implements Lcom/google/gson/internal/m;
.implements Lih/a;
.implements Lhk/o;
.implements Ltk/b;
.implements Ldagger/hilt/android/internal/managers/ComponentSupplier;
.implements Lfm/r;


# instance fields
.field public final synthetic e:I

.field public h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Lr6/c;->e:I

    .line 11
    invoke-direct {p0, v0}, Lr6/c;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 4

    iput p1, p0, Lr6/c;->e:I

    const/16 v0, 0x9

    if-eq p1, v0, :cond_2

    const/16 v0, 0xd

    if-eq p1, v0, :cond_1

    const/16 v0, 0xf

    if-eq p1, v0, :cond_0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    .line 2
    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lr6/c;->h:Ljava/lang/Object;

    return-void

    :cond_1
    const/4 p1, 0x0

    .line 4
    invoke-direct {p0, v0, p1}, Lr6/c;-><init>(ILjava/lang/Object;)V

    return-void

    .line 5
    :cond_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0

    const-wide/16 v2, 0x400

    div-long/2addr v0, v2

    long-to-int p1, v0

    .line 7
    div-int/lit8 v0, p1, 0x8

    .line 8
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "maxMemory = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " cacheSize = "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "Edge.PanelImageLruCache"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    new-instance p1, Lvj/a;

    invoke-direct {p1, v0}, Lvj/a;-><init>(I)V

    iput-object p1, p0, Lr6/c;->h:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 10
    iput p1, p0, Lr6/c;->e:I

    iput-object p2, p0, Lr6/c;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/behavior/SwipeDismissBehavior;)V
    .locals 2

    const/4 v0, 0x2

    iput v0, p0, Lr6/c;->e:I

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    const v0, 0x3dcccccd    # 0.1f

    .line 14
    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 15
    iput v0, p1, Lcom/google/android/material/behavior/SwipeDismissBehavior;->f:F

    const v0, 0x3f19999a    # 0.6f

    .line 16
    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 17
    iput p0, p1, Lcom/google/android/material/behavior/SwipeDismissBehavior;->g:F

    const/4 p0, 0x0

    .line 18
    iput p0, p1, Lcom/google/android/material/behavior/SwipeDismissBehavior;->d:I

    return-void
.end method


# virtual methods
.method public final a(JJ)V
    .locals 2

    sget v0, Lih/e;->g:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v1, Lih/d;

    iget-object v1, v1, Lih/d;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] restore: onProgress: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "e"

    invoke-static {v1, v0}, Lch/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Lih/d;

    iget-object p0, p0, Lih/d;->m:Lhh/b;

    move-object v0, p0

    check-cast v0, Lih/c;

    iget-object v0, v0, Lih/c;->b:Lih/e;

    iput-wide p1, v0, Lih/e;->c:J

    check-cast p0, Lih/c;

    iget-object p0, p0, Lih/c;->b:Lih/e;

    iput-wide p3, p0, Lih/e;->d:J

    return-void
.end method

.method public final b(Lorg/json/JSONObject;)V
    .locals 5

    instance-of v0, p1, Lfm/l;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    check-cast p1, Lfm/l;

    new-instance p1, Lsh/d;

    invoke-direct {p1, v1}, Lsh/d;-><init>(I)V

    iput-boolean v1, p1, Lsh/d;->b:Z

    goto :goto_0

    :cond_0
    new-instance v0, Lsh/d;

    invoke-direct {v0, v1}, Lsh/d;-><init>(I)V

    const-string v2, "disabled"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    invoke-virtual {p1, v2, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    move v4, v1

    :cond_1
    xor-int/lit8 p1, v4, 0x1

    iput-boolean p1, v0, Lsh/d;->b:Z

    move-object p1, v0

    :goto_0
    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Lfm/p;

    invoke-interface {p0, p1}, Lfm/p;->a(Lsh/d;)V

    return-void
.end method

.method public final c(Landroid/graphics/Typeface;)V
    .locals 0

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Lr6/d;

    invoke-virtual {p0, p1}, Lr6/d;->o(Landroid/graphics/Typeface;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lr6/d;->i(Z)V

    :cond_0
    return-void
.end method

.method public final d(Z)V
    .locals 3

    sget v0, Lih/e;->g:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v1, Lih/d;

    iget-object v1, v1, Lih/d;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] restore: complete: isSuccess: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "e"

    invoke-static {v1, v0}, Lch/c;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lr6/c;->h:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lih/d;

    iget-object v1, v1, Lih/d;->m:Lhh/b;

    check-cast v1, Lih/c;

    iget-object v1, v1, Lih/c;->b:Lih/e;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lih/e;->e:Z

    move-object v1, v0

    check-cast v1, Lih/d;

    iget-object v1, v1, Lih/d;->m:Lhh/b;

    check-cast v1, Lih/c;

    iget-object v1, v1, Lih/c;->b:Lih/e;

    iput-boolean p1, v1, Lih/e;->f:Z

    check-cast v0, Lih/d;

    iget-object p1, v0, Lih/d;->l:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p1

    iget-object v0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v0, Lih/d;

    iget-object v0, v0, Lih/d;->m:Lhh/b;

    check-cast v0, Lih/c;

    iget-object v0, v0, Lih/c;->b:Lih/e;

    iget-boolean v0, v0, Lih/e;->f:Z

    if-eqz v0, :cond_0

    const-string v0, "1"

    goto :goto_0

    :cond_0
    const-string v0, "0"

    :goto_0
    const-string v1, "is_success"

    invoke-virtual {p1, v1, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    iget-object v0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v0, Lih/d;

    iget-object v0, v0, Lih/d;->i:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Lih/d;

    iget-object p1, p1, Lih/d;->j:Landroid/os/ParcelFileDescriptor;

    if-eqz p1, :cond_1

    :try_start_0
    check-cast p0, Lih/d;

    iget-object p0, p0, Lih/d;->j:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_1
    return-void
.end method

.method public final e()Ljava/lang/Object;
    .locals 5

    iget v0, p0, Lr6/c;->e:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/reflect/Type;

    instance-of v2, v0, Ljava/lang/reflect/ParameterizedType;

    const-string v3, "Invalid EnumSet type: "

    if-eqz v2, :cond_1

    check-cast v0, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {v0}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object v0

    aget-object v0, v0, v1

    instance-of v1, v0, Ljava/lang/Class;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Class;

    invoke-static {v0}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/google/gson/n;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/reflect/Type;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/google/gson/n;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Lcom/google/gson/n;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/reflect/Type;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/google/gson/n;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_0
    const-string v0, "\' with no args"

    const-string v2, "Failed to invoke constructor \'"

    :try_start_0
    iget-object v3, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v3, Ljava/lang/reflect/Constructor;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    sget-object v0, Lb8/c;->a:Lg/b;

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unexpected IllegalAccessException occurred (Gson 2.10). Certain ReflectionAccessFilter features require Java >= 9 to work correctly. If you are not using ReflectionAccessFilter, report this to the Gson maintainers."

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception v1

    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/reflect/Constructor;

    invoke-static {p0}, Lb8/c;->b(Ljava/lang/reflect/Constructor;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-direct {v3, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :catch_2
    move-exception v1

    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/reflect/Constructor;

    invoke-static {p0}, Lb8/c;->b(Ljava/lang/reflect/Constructor;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method public final f(Landroid/view/View;Ly0/y1;)Ly0/y1;
    .locals 1

    iget-object p1, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p1, Lx6/m;

    invoke-virtual {p2}, Ly0/y1;->a()I

    move-result v0

    iput v0, p1, Lx6/m;->h:I

    iget-object p1, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p1, Lx6/m;

    invoke-virtual {p2}, Ly0/y1;->b()I

    move-result v0

    iput v0, p1, Lx6/m;->i:I

    iget-object p1, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p1, Lx6/m;

    invoke-virtual {p2}, Ly0/y1;->c()I

    move-result v0

    iput v0, p1, Lx6/m;->j:I

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Lx6/m;

    invoke-virtual {p0}, Lx6/m;->f()V

    return-object p2
.end method

.method public final g(Lq7/x0;Lq7/x0;)V
    .locals 1

    iget-object v0, p0, Lr6/c;->h:Ljava/lang/Object;

    if-ne v0, p1, :cond_0

    iput-object p2, p0, Lr6/c;->h:Ljava/lang/Object;

    return-void

    :cond_0
    new-instance p0, Ljava/util/ConcurrentModificationException;

    invoke-direct {p0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw p0
.end method

.method public final get()Ljava/lang/Object;
    .locals 11

    iget v0, p0, Lr6/c;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    return-object p0

    :goto_0
    new-instance v0, Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Lgl/c0;

    invoke-direct {v0, p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Ldagger/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    const-class p0, Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1, p0}, Ldagger/internal/Preconditions;->checkBuilderRequirement(Ljava/lang/Object;Ljava/lang/Class;)V

    new-instance v2, Lcom/honeyspace/common/di/ApplicationScopeModule;

    invoke-direct {v2}, Lcom/honeyspace/common/di/ApplicationScopeModule;-><init>()V

    new-instance v3, Lcom/honeyspace/common/di/ConcurrencyModule;

    invoke-direct {v3}, Lcom/honeyspace/common/di/ConcurrencyModule;-><init>()V

    new-instance v4, Lcom/honeyspace/common/di/CoroutineModule;

    invoke-direct {v4}, Lcom/honeyspace/common/di/CoroutineModule;-><init>()V

    new-instance v5, Lvi/b;

    invoke-direct {v5}, Lvi/b;-><init>()V

    new-instance v6, Lqh/a;

    invoke-direct {v6}, Lqh/a;-><init>()V

    new-instance v7, Loc/a;

    invoke-direct {v7}, Loc/a;-><init>()V

    new-instance v8, Loc/a;

    invoke-direct {v8}, Loc/a;-><init>()V

    new-instance v9, Loc/a;

    invoke-direct {v9}, Loc/a;-><init>()V

    new-instance v10, Lqh/a;

    invoke-direct {v10}, Lqh/a;-><init>()V

    new-instance p0, Lgl/t;

    move-object v0, p0

    invoke-direct/range {v0 .. v10}, Lgl/t;-><init>(Ldagger/hilt/android/internal/modules/ApplicationContextModule;Lcom/honeyspace/common/di/ApplicationScopeModule;Lcom/honeyspace/common/di/ConcurrencyModule;Lcom/honeyspace/common/di/CoroutineModule;Lvi/b;Lqh/a;Loc/a;Loc/a;Loc/a;Lqh/a;)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public final getClickedBtn(Z)V
    .locals 5

    if-eqz p1, :cond_0

    iget-object p1, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;

    iget-object p1, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->m:Ltk/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "confirmed"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object p1, p1, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v1, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v3, "setNetworkConnConfirmed"

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v3, v4, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "Edge.AboutEdgeScreenFragment"

    const-string v0, "checkUpdateAvailable"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput v2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->n:I

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->m:Ltk/c;

    new-instance v0, Lw6/f;

    const/16 v1, 0x9

    invoke-direct {v0, v1, p0}, Lw6/f;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Ltk/c;->l(Ltk/b;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;

    iget-object p1, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->l:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->o()V

    :goto_0
    return-void
.end method

.method public final declared-synchronized h(Lnn/d0;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v0, Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final i(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    if-eqz p1, :cond_0

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Landroid/util/LruCache;

    invoke-virtual {p0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final j(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0, p2}, Lr6/c;->i(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Landroid/util/LruCache;

    invoke-virtual {p0, p2, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final onCancelCheck()V
    .locals 0

    return-void
.end method

.method public final onDismiss()V
    .locals 2

    iget v0, p0, Lr6/c;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->l:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/AboutEdgeScreenFragment;->o()V

    return-void

    :goto_0
    iget-object v0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast v0, Lbl/c;

    iget-boolean v0, v0, Lbl/c;->j:Z

    if-eqz v0, :cond_0

    sget-object v0, Lbl/c;->q:Lf/l;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    sget-object v0, Lbl/c;->q:Lf/l;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Lbl/c;

    iput-boolean v1, p0, Lbl/c;->j:Z

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public final onFinishCheck(Ljava/lang/Integer;Z)V
    .locals 1

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;

    const/4 v0, 0x0

    if-nez p2, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    sget p2, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->S:I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/fragment/EdgeScreenSettingsMainFragment;->C:Landroidx/preference/Preference;

    if-eqz p0, :cond_2

    if-eqz p1, :cond_1

    const p1, 0x7f0d01c1

    iput p1, p0, Landroidx/preference/Preference;->N:I

    goto :goto_1

    :cond_1
    iput v0, p0, Landroidx/preference/Preference;->N:I

    :cond_2
    :goto_1
    return-void
.end method
