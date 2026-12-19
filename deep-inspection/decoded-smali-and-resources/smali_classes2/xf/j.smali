.class public final synthetic Lxf/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Ljava/util/List;

.field public final synthetic h:Landroid/content/res/Configuration;

.field public final synthetic i:I

.field public final synthetic j:Z


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Landroid/content/res/Configuration;IZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxf/j;->e:Ljava/util/List;

    iput-object p2, p0, Lxf/j;->h:Landroid/content/res/Configuration;

    iput p3, p0, Lxf/j;->i:I

    iput-boolean p4, p0, Lxf/j;->j:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    const-string v0, "$postLoadingScreen"

    iget-object v1, p0, Lxf/j;->e:Ljava/util/List;

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$newConfig"

    iget-object v2, p0, Lxf/j;->h:Landroid/content/res/Configuration;

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreen;

    iget v3, p0, Lxf/j;->i:I

    iget-boolean v4, p0, Lxf/j;->j:Z

    invoke-interface {v1, v2, v3, v4}, Lcom/honeyspace/sdk/ConfigurationHandler;->configurationChanged(Landroid/content/res/Configuration;IZ)V

    goto :goto_0

    :cond_0
    return-void
.end method
