.class public final Lu4/l;
.super Lu4/p;
.source "SourceFile"


# instance fields
.field public final s:Lu4/q;

.field public final t:Landroid/os/Bundle;

.field public u:Landroid/content/ComponentName;

.field public v:Z

.field public w:I


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    iput-object p1, p0, Lu4/l;->s:Lu4/q;

    iput-object p2, p0, Lu4/l;->t:Landroid/os/Bundle;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lu4/l;->v:Z

    const/4 p2, -0x1

    iput p2, p0, Lu4/l;->w:I

    const-string p2, "delete_post_position_item"

    iput-object p2, p0, Lu4/p;->j:Ljava/lang/String;

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 4

    const/4 v0, -0x4

    iget-object v1, p0, Lu4/l;->t:Landroid/os/Bundle;

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lu4/p;->j()Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    :cond_1
    const-string v2, "component"

    const-class v3, Landroid/content/ComponentName;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ComponentName;

    iput-object v2, p0, Lu4/l;->u:Landroid/content/ComponentName;

    if-nez v2, :cond_2

    const-string v1, "component name is null"

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    return v0

    :cond_2
    const-string v2, "screenType"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lu4/l;->w:I

    if-ne v2, v3, :cond_3

    return v0

    :cond_3
    const-string v0, "target_apps_screen"

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lu4/l;->v:Z

    const/4 p0, 0x0

    return p0
.end method

.method public final l()V
    .locals 4

    iget-object v0, p0, Lu4/l;->s:Lu4/q;

    check-cast v0, Lu4/n;

    iget-object v0, v0, Lu4/n;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lu4/l;->u:Landroid/content/ComponentName;

    if-eqz v1, :cond_2

    iget-boolean v2, p0, Lu4/l;->v:Z

    const-string v3, "it.flattenToShortString()"

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, p0}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->deleteFromApps(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget p0, p0, Lu4/l;->w:I

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v2

    if-ne p0, v2, :cond_1

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, p0}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->deleteFromHome(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, p0}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->deleteFromFrontHome(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void

    :cond_3
    const-string p0, "postPositionDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
