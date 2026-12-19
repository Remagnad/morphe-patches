.class public abstract Lhk/y;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Landroid/util/SparseIntArray;

.field public static final b:Landroid/util/SparseIntArray;

.field public static final c:Landroid/util/SparseIntArray;

.field public static final d:Landroid/util/SparseIntArray;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lhk/y;->a:Landroid/util/SparseIntArray;

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lhk/y;->b:Landroid/util/SparseIntArray;

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lhk/y;->c:Landroid/util/SparseIntArray;

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lhk/y;->d:Landroid/util/SparseIntArray;

    return-void
.end method

.method public static a(Landroid/content/Context;)I
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f070714

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method

.method public static b(Landroid/content/Context;Z)I
    .locals 14

    invoke-static {p0}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->densityDpi:I

    sget-object v2, Lhk/y;->d:Landroid/util/SparseIntArray;

    sget-object v3, Lhk/y;->b:Landroid/util/SparseIntArray;

    sget-object v4, Lhk/y;->c:Landroid/util/SparseIntArray;

    sget-object v5, Lhk/y;->a:Landroid/util/SparseIntArray;

    if-eqz p1, :cond_1

    if-eqz v0, :cond_0

    move-object v6, v2

    goto :goto_0

    :cond_0
    move-object v6, v3

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    move-object v6, v4

    goto :goto_0

    :cond_2
    move-object v6, v5

    :goto_0
    invoke-virtual {v6, v1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v6

    if-nez v6, :cond_a

    sget-object v6, Lzn/a;->t:Lzh/a;

    const/4 v7, 0x2

    if-nez v6, :cond_3

    new-instance v6, Lzh/a;

    invoke-direct {v6, v7}, Lzh/a;-><init>(I)V

    sput-object v6, Lzn/a;->t:Lzh/a;

    :cond_3
    sget-object v6, Lzn/a;->t:Lzh/a;

    sget-object v8, Lgi/k;->e:Lbk/a;

    if-nez v8, :cond_4

    new-instance v8, Lbk/a;

    const/16 v9, 0xa

    invoke-direct {v8, v9}, Lbk/a;-><init>(I)V

    sput-object v8, Lgi/k;->e:Lbk/a;

    :cond_4
    sget-object v8, Lgi/k;->e:Lbk/a;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v9, 0x1

    new-array v10, v9, [Ljava/lang/Class;

    const-class v11, Ljava/lang/String;

    const/4 v12, 0x0

    aput-object v11, v10, v12

    new-array v11, v9, [Ljava/lang/Object;

    const-string v13, "window"

    aput-object v13, v11, v12

    const-string v13, "checkService"

    invoke-virtual {v8, v13, v10, v11}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeStaticMethod(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_5

    const/4 v8, 0x0

    goto :goto_1

    :cond_5
    check-cast v8, Landroid/os/IBinder;

    :goto_1
    new-instance v10, Lbk/b;

    invoke-virtual {v6, v8}, Lzh/a;->c(Landroid/os/IBinder;)Ljava/lang/Object;

    move-result-object v6

    invoke-direct {v10, v6}, Lbk/b;-><init>(Ljava/lang/Object;)V

    new-instance v6, Landroid/graphics/Point;

    invoke-direct {v6}, Landroid/graphics/Point;-><init>()V

    new-array v8, v7, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v8, v12

    const-class v11, Landroid/graphics/Point;

    aput-object v11, v8, v9

    iget-object v11, v10, Lbk/b;->h:Ljava/lang/Object;

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v7, v12

    aput-object v6, v7, v9

    const-string v9, "getBaseDisplaySize"

    invoke-virtual {v10, v11, v9, v8, v7}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p1, :cond_6

    iget v6, v6, Landroid/graphics/Point;->x:I

    goto :goto_2

    :cond_6
    iget v6, v6, Landroid/graphics/Point;->y:I

    :goto_2
    if-eqz p1, :cond_8

    if-eqz v0, :cond_7

    goto :goto_3

    :cond_7
    move-object v2, v3

    goto :goto_3

    :cond_8
    if-eqz v0, :cond_9

    move-object v2, v4

    goto :goto_3

    :cond_9
    move-object v2, v5

    :goto_3
    invoke-virtual {v2, v1, v6}, Landroid/util/SparseIntArray;->put(II)V

    :cond_a
    invoke-static {p0}, Lhk/y;->e(Landroid/content/Context;)I

    move-result p1

    if-gtz p1, :cond_b

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070971

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    :cond_b
    sub-int/2addr v6, p1

    invoke-static {p0}, Lhk/y;->a(Landroid/content/Context;)I

    move-result p1

    invoke-static {p0}, Lhk/y;->f(Landroid/content/Context;)I

    move-result v0

    add-int/2addr v0, p1

    sub-int/2addr v6, v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f0709a8

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    sub-int/2addr v6, p0

    return v6
.end method

.method public static c(Landroid/content/Context;)I
    .locals 2

    sget-boolean v0, Lxj/a;->i:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {p0, v0}, Lhk/y;->b(Landroid/content/Context;Z)I

    move-result p0

    return p0
.end method

.method public static d(Landroid/content/Context;I)I
    .locals 1

    sget-boolean v0, Lxj/a;->i:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p0, p1}, Lhk/y;->b(Landroid/content/Context;Z)I

    move-result p0

    return p0
.end method

.method public static e(Landroid/content/Context;)I
    .locals 4

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v1, "bool"

    const-string v2, "config_showNavigationBar"

    const-string v3, "android"

    invoke-virtual {p0, v2, v1, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    if-gtz v1, :cond_0

    move p0, v2

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    :goto_0
    if-nez p0, :cond_1

    return v2

    :cond_1
    const-string p0, "navigation_bar_height"

    const-string v1, "dimen"

    invoke-virtual {v0, p0, v1, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-gtz p0, :cond_2

    return v2

    :cond_2
    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method

.method public static f(Landroid/content/Context;)I
    .locals 4

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static g(Landroid/content/Context;)I
    .locals 4

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "task_bar"

    const/4 v2, -0x1

    invoke-static {p0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-nez v2, :cond_1

    return v1

    :cond_1
    const-string p0, "android"

    const-string v2, "task_bar_height"

    const-string v3, "dimen"

    invoke-virtual {v0, v2, v3, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-gtz p0, :cond_2

    return v1

    :cond_2
    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method

.method public static h(Landroid/content/res/Resources;)Z
    .locals 3

    const-string v0, "bool"

    const-string v1, "android"

    const-string v2, "config_showNavigationBar"

    invoke-virtual {p0, v2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static i(Landroid/content/Context;)Z
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->semDesktopModeEnabled:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-static {p0}, Lzn/a;->L(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static j(Landroid/content/Context;)Z
    .locals 0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-static {p0}, Lhk/y;->k(Landroid/content/res/Configuration;)Z

    move-result p0

    return p0
.end method

.method public static k(Landroid/content/res/Configuration;)Z
    .locals 1

    invoke-static {p0}, Lhi/a;->D0(Landroid/content/res/Configuration;)I

    move-result p0

    const/4 v0, 0x5

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static l(Landroid/content/Context;)Z
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v0, 0x20

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static m(Landroid/content/Context;)Z
    .locals 1

    invoke-static {p0}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static n(Landroid/content/Context;F)I
    .locals 0

    invoke-static {p0}, Lhk/y;->c(Landroid/content/Context;)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p1, p0

    const/high16 p0, 0x42c80000    # 100.0f

    div-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static o(Landroid/content/Context;I)F
    .locals 1

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr p1, v0

    invoke-static {p0}, Lhk/y;->c(Landroid/content/Context;)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p1, p0

    return p1
.end method
