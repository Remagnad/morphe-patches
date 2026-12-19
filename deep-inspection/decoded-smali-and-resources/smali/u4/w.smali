.class public final Lu4/w;
.super Lu4/p;
.source "SourceFile"


# instance fields
.field public final s:Lu4/q;


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    iput-object p1, p0, Lu4/w;->s:Lu4/q;

    const-string p1, "get_database_status"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final c()Landroid/os/Bundle;
    .locals 2

    invoke-super {p0}, Lu4/p;->c()Landroid/os/Bundle;

    move-result-object v0

    iget v1, p0, Lu4/p;->l:I

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    iget-object p0, p0, Lu4/w;->s:Lu4/q;

    check-cast p0, Lu4/n;

    invoke-virtual {p0}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getAllHoneyGroupData()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result p0

    const-string v1, "itemcount"

    invoke-virtual {v0, v1, p0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method public final bridge synthetic get()Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lu4/w;->c()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method
