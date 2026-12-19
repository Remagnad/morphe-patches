.class public final Lu4/d0;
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

    iput-object p1, p0, Lu4/d0;->s:Lu4/q;

    iput-object p2, p0, Lu4/d0;->t:Ljava/lang/String;

    const-string p1, "get_home_mode"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final c()Landroid/os/Bundle;
    .locals 3

    invoke-super {p0}, Lu4/p;->c()Landroid/os/Bundle;

    move-result-object v0

    iget v1, p0, Lu4/p;->l:I

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    iget-object v1, p0, Lu4/d0;->s:Lu4/q;

    check-cast v1, Lu4/n;

    invoke-virtual {v1}, Lu4/n;->g()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result v2

    iget-object p0, p0, Lu4/d0;->t:Ljava/lang/String;

    if-eqz v2, :cond_1

    const-string v1, "easy_mode"

    invoke-virtual {v0, p0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "home_only_mode"

    invoke-virtual {v0, p0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string v1, "home_apps_mode"

    invoke-virtual {v0, p0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-object v0
.end method

.method public final bridge synthetic get()Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lu4/d0;->c()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method
