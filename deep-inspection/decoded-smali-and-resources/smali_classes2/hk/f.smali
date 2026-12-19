.class public final Lhk/f;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile d:Lhk/f;


# instance fields
.field public a:Landroid/content/Context;

.field public b:Landroid/content/Context;

.field public c:F


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lhk/f;->c:F

    return-void
.end method

.method public static b()Lhk/f;
    .locals 2

    sget-object v0, Lhk/f;->d:Lhk/f;

    if-nez v0, :cond_1

    const-class v0, Lhk/f;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lhk/f;->d:Lhk/f;

    if-nez v1, :cond_0

    new-instance v1, Lhk/f;

    invoke-direct {v1}, Lhk/f;-><init>()V

    sput-object v1, Lhk/f;->d:Lhk/f;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lhk/f;->d:Lhk/f;

    return-object v0
.end method


# virtual methods
.method public final a()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lhk/f;->b:Landroid/content/Context;

    if-nez v0, :cond_0

    iget-object p0, p0, Lhk/f;->a:Landroid/content/Context;

    return-object p0

    :cond_0
    return-object v0
.end method

.method public final c(Landroid/content/Context;)V
    .locals 6

    iput-object p1, p0, Lhk/f;->a:Landroid/content/Context;

    sget-boolean v0, Lxj/a;->j:Z

    const-string v1, "edge_panel_width"

    const-string v2, "edge_panel_height"

    const v3, 0x7f140233

    if-eqz v0, :cond_3

    new-instance v0, Landroid/content/res/Configuration;

    iget-object v4, p0, Lhk/f;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    invoke-static {p1}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-static {}, Ll1/b;->a()Ll1/b;

    move-result-object v4

    iget v4, v4, Ll1/b;->b:I

    iput v4, v0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    iget-object v4, p0, Lhk/f;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    int-to-float v4, v4

    invoke-static {}, Ll1/b;->a()Ll1/b;

    move-result-object v5

    iget v5, v5, Ll1/b;->b:I

    int-to-float v5, v5

    div-float/2addr v4, v5

    iput v4, p0, Lhk/f;->c:F

    goto :goto_0

    :cond_0
    invoke-static {}, Ll1/b;->a()Ll1/b;

    move-result-object v4

    iget v4, v4, Ll1/b;->a:I

    iput v4, v0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    iget-object v4, p0, Lhk/f;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    int-to-float v4, v4

    invoke-static {}, Ll1/b;->a()Ll1/b;

    move-result-object v5

    iget v5, v5, Ll1/b;->a:I

    int-to-float v5, v5

    div-float/2addr v4, v5

    iput v4, p0, Lhk/f;->c:F

    sget v5, Lxj/a;->r:F

    mul-float/2addr v4, v5

    iput v4, p0, Lhk/f;->c:F

    :goto_0
    iget-object v4, p0, Lhk/f;->a:Landroid/content/Context;

    invoke-virtual {v4, v0}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lhk/f;->b:Landroid/content/Context;

    invoke-virtual {v0, v3}, Landroid/content/Context;->setTheme(I)V

    iget-object v0, p0, Lhk/f;->b:Landroid/content/Context;

    invoke-static {v0}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v0

    iget-object v3, p0, Lhk/f;->b:Landroid/content/Context;

    invoke-static {v3}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v3

    sub-int/2addr v0, v3

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->orientation:I

    const/4 v4, 0x1

    if-eq v3, v4, :cond_2

    invoke-static {p1}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lhk/f;->b:Landroid/content/Context;

    invoke-static {v3}, Lhk/j;->e(Landroid/content/Context;)I

    move-result v3

    goto :goto_2

    :cond_2
    :goto_1
    iget-object v3, p0, Lhk/f;->b:Landroid/content/Context;

    invoke-static {v3}, Lhk/j;->b(Landroid/content/Context;)I

    move-result v3

    :goto_2
    iget-object v4, p0, Lhk/f;->b:Landroid/content/Context;

    invoke-static {v4}, Lhk/j;->f(Landroid/content/Context;)I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v2, v3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    int-to-float v2, v3

    iget v3, p0, Lhk/f;->c:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "edge_panel_scaled_height"

    invoke-static {v3, v4, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v1, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    int-to-float v0, v0

    iget v1, p0, Lhk/f;->c:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "edge_panel_scaled_width"

    invoke-static {p1, v1, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_3

    :cond_3
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f070140

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v2, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    iget-object v0, p0, Lhk/f;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f070144

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, v1, v0}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    iget-object p1, p0, Lhk/f;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lhk/f;->b:Landroid/content/Context;

    invoke-virtual {p1, v3}, Landroid/content/Context;->setTheme(I)V

    :goto_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Device SW - "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lhk/f;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", Cover SW - "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ll1/b;->a()Ll1/b;

    move-result-object p0

    iget p0, p0, Ll1/b;->b:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", SW - "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ll1/b;->a()Ll1/b;

    move-result-object p0

    iget p0, p0, Ll1/b;->a:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Edge.CocktailContextUtils"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
