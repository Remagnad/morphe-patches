.class public final synthetic Lca/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lfm/p;


# instance fields
.field public final synthetic e:Lca/m;

.field public final synthetic h:Z


# direct methods
.method public synthetic constructor <init>(Lca/m;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lca/l;->e:Lca/m;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lca/l;->h:Z

    return-void
.end method


# virtual methods
.method public final a(Lsh/d;)V
    .locals 4

    iget-object v0, p0, Lca/l;->e:Lca/m;

    const-string v1, "this$0"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v1, p1, Lsh/d;->b:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "is branch key enabled : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", updatePref: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lca/l;->h:Z

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean p1, p1, Lsh/d;->b:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    new-instance p0, Lf9/k2;

    iget-object p1, v0, Lca/m;->e:Landroid/content/Context;

    invoke-direct {p0, p1}, Lf9/k2;-><init>(Landroid/content/Context;)V

    iget-object p1, p0, Lf9/k2;->a:Landroid/content/Context;

    const-string v0, "pref_default"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "branch_key_feature_disabled_state"

    const/4 v2, 0x1

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-virtual {p0, v1}, Lf9/k2;->b(Z)V

    :cond_1
    :goto_0
    return-void
.end method
