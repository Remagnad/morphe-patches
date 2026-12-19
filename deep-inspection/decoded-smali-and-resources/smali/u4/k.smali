.class public final Lu4/k;
.super Lu4/p;
.source "SourceFile"


# instance fields
.field public final s:Lu4/q;

.field public final t:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lu4/n;Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p3}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    iput-object p1, p0, Lu4/k;->s:Lu4/q;

    iput-object p2, p0, Lu4/k;->t:Ljava/lang/String;

    const-string p1, "appWidgetReset"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x1

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final c()Landroid/os/Bundle;
    .locals 4

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    iget-object v1, p0, Lu4/k;->s:Lu4/q;

    move-object v2, v1

    check-cast v2, Lu4/n;

    iget-object v2, v2, Lu4/n;->e:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.tmobile.dm.cm"

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    iget-object v3, p0, Lu4/p;->p:Landroid/os/Bundle;

    if-nez v2, :cond_0

    check-cast v1, Lu4/n;

    iget-object v1, v1, Lu4/n;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sprint.w.installer"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string v0, "LauncherFacade Calling uid either content manager or MCM"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lu4/k;->t:Ljava/lang/String;

    const-string v0, "SUCCESS"

    invoke-virtual {v3, p0, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object v3
.end method

.method public final bridge synthetic get()Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lu4/k;->c()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public final l()V
    .locals 0

    iget-object p0, p0, Lu4/k;->s:Lu4/q;

    check-cast p0, Lu4/n;

    iget-object p0, p0, Lu4/n;->k:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lu4/v0;

    check-cast p0, Lgl/q;

    invoke-virtual {p0}, Lgl/q;->getHoneyAppWidgetHostHolder()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->getCurrentHost()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->startListening()V

    return-void
.end method
