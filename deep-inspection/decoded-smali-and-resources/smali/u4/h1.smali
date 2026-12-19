.class public final Lu4/h1;
.super Lu4/p;
.source "SourceFile"


# instance fields
.field public final s:Lu4/q;

.field public final t:Landroid/os/Bundle;

.field public u:Z


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    iput-object p1, p0, Lu4/h1;->s:Lu4/q;

    iput-object p2, p0, Lu4/h1;->t:Landroid/os/Bundle;

    const-string p1, "switch_home_mode"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x1

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 5

    const/4 v0, -0x4

    iget-object v1, p0, Lu4/h1;->t:Landroid/os/Bundle;

    if-nez v1, :cond_0

    return v0

    :cond_0
    iget-object v2, p0, Lu4/h1;->s:Lu4/q;

    check-cast v2, Lu4/n;

    invoke-virtual {v2}, Lu4/n;->g()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isDexSpace()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "home_mode"

    invoke-virtual {v1, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v1, ""

    :cond_2
    const-string v3, "home_only_mode"

    invoke-static {v3, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v3

    if-nez v3, :cond_3

    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const-string v3, "home_apps_mode"

    invoke-static {v3, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v2}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v1

    if-eqz v1, :cond_4

    move v0, v4

    :goto_0
    iput-boolean v0, p0, Lu4/h1;->u:Z

    return v4

    :cond_4
    return v0

    :cond_5
    :goto_1
    const/4 p0, -0x2

    return p0
.end method

.method public final l()V
    .locals 3

    iget-object v0, p0, Lu4/h1;->s:Lu4/q;

    check-cast v0, Lu4/n;

    iget-object v0, v0, Lu4/n;->e:Landroid/content/Context;

    const-string v1, "com.honeyspace.data.prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean p0, p0, Lu4/h1;->u:Z

    if-eqz p0, :cond_0

    const-string p0, "HomeOnly"

    goto :goto_0

    :cond_0
    const-string p0, "OneUI"

    :goto_0
    const-string v1, "pref_current_space_name"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
