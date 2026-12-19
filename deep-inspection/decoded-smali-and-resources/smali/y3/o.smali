.class public final Ly3/o;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/ClassLoader;

.field public final b:Lf/u0;

.field public final c:Landroidx/window/extensions/WindowExtensions;


# direct methods
.method public constructor <init>(Ljava/lang/ClassLoader;Lf/u0;Landroidx/window/extensions/WindowExtensions;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly3/o;->a:Ljava/lang/ClassLoader;

    iput-object p2, p0, Ly3/o;->b:Lf/u0;

    iput-object p3, p0, Ly3/o;->c:Landroidx/window/extensions/WindowExtensions;

    return-void
.end method

.method public static final a(Ly3/o;)Ljava/lang/Class;
    .locals 1

    iget-object p0, p0, Ly3/o;->a:Ljava/lang/ClassLoader;

    const-string v0, "androidx.window.extensions.embedding.ActivityEmbeddingComponent"

    invoke-virtual {p0, v0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v0, "loader.loadClass(ACTIVIT\u2026MBEDDING_COMPONENT_CLASS)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public final b()Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;
    .locals 4

    new-instance v0, Ly3/n;

    const/4 v1, 0x7

    invoke-direct {v0, p0, v1}, Ly3/n;-><init>(Ly3/o;I)V

    const-string v1, "WindowExtensionsProvider#getWindowExtensions is not valid"

    invoke-static {v1, v0}, Lk9/a;->w0(Ljava/lang/String;Ly3/n;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    new-instance v0, Ly3/n;

    invoke-direct {v0, p0, v1}, Ly3/n;-><init>(Ly3/o;I)V

    const-string v2, "WindowExtensions#getActivityEmbeddingComponent is not valid"

    invoke-static {v2, v0}, Lk9/a;->w0(Ljava/lang/String;Ly3/n;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Lx3/b;->a()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    invoke-virtual {p0}, Ly3/o;->c()Z

    move-result v1

    goto :goto_1

    :cond_1
    const/4 v3, 0x2

    if-gt v3, v0, :cond_2

    const v3, 0x7fffffff

    if-gt v0, v3, :cond_2

    move v0, v2

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    if-eqz v0, :cond_3

    invoke-virtual {p0}, Ly3/o;->c()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ly3/n;

    const/4 v3, 0x5

    invoke-direct {v0, p0, v3}, Ly3/n;-><init>(Ly3/o;I)V

    const-string v3, "ActivityEmbeddingComponent#setSplitInfoCallback is not valid"

    invoke-static {v3, v0}, Lk9/a;->w0(Ljava/lang/String;Ly3/n;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ly3/n;

    invoke-direct {v0, p0, v2}, Ly3/n;-><init>(Ly3/o;I)V

    const-string v3, "ActivityEmbeddingComponent#clearSplitInfoCallback is not valid"

    invoke-static {v3, v0}, Lk9/a;->w0(Ljava/lang/String;Ly3/n;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ly3/n;

    const/4 v3, 0x6

    invoke-direct {v0, p0, v3}, Ly3/n;-><init>(Ly3/o;I)V

    const-string v3, "ActivityEmbeddingComponent#setSplitAttributesCalculator is not valid"

    invoke-static {v3, v0}, Lk9/a;->w0(Ljava/lang/String;Ly3/n;)Z

    move-result v0

    if-eqz v0, :cond_3

    move v1, v2

    :cond_3
    :goto_1
    if-eqz v1, :cond_4

    :try_start_0
    iget-object p0, p0, Ly3/o;->c:Landroidx/window/extensions/WindowExtensions;

    invoke-interface {p0}, Landroidx/window/extensions/WindowExtensions;->getActivityEmbeddingComponent()Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    :cond_4
    const/4 p0, 0x0

    :goto_2
    return-object p0
.end method

.method public final c()Z
    .locals 2

    new-instance v0, Ly3/n;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Ly3/n;-><init>(Ly3/o;I)V

    const-string v1, "ActivityEmbeddingComponent#setEmbeddingRules is not valid"

    invoke-static {v1, v0}, Lk9/a;->w0(Ljava/lang/String;Ly3/n;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ly3/n;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Ly3/n;-><init>(Ly3/o;I)V

    const-string v1, "ActivityEmbeddingComponent#isActivityEmbedded is not valid"

    invoke-static {v1, v0}, Lk9/a;->w0(Ljava/lang/String;Ly3/n;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ly3/n;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Ly3/n;-><init>(Ly3/o;I)V

    const-string p0, "ActivityEmbeddingComponent#setSplitInfoCallback is not valid"

    invoke-static {p0, v0}, Lk9/a;->w0(Ljava/lang/String;Ly3/n;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
