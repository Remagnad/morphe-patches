.class public final Lg9/v1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lg9/w1;

.field public final synthetic b:Lkotlin/jvm/internal/z;

.field public final synthetic c:Lg9/v;


# direct methods
.method public constructor <init>(Lg9/w1;Lkotlin/jvm/internal/z;Lg9/v;)V
    .locals 0

    iput-object p1, p0, Lg9/v1;->a:Lg9/w1;

    iput-object p2, p0, Lg9/v1;->b:Lkotlin/jvm/internal/z;

    iput-object p3, p0, Lg9/v1;->c:Lg9/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lfm/l;)V
    .locals 4

    const-string v0, "error"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lg9/v1;->a:Lg9/w1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "BranchSearch Error : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lfm/l;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", Code from server: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Lfm/l;->a:I

    invoke-static {p1}, Lcom/honeyspace/ui/common/parser/a;->y(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SearchEngineBranch"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v1, 0xa

    if-ne v1, p1, :cond_0

    new-instance p1, Lf9/k2;

    iget-object p0, p0, Lg9/v1;->c:Lg9/v;

    iget-object p0, p0, Lg9/v;->a:Landroid/content/Context;

    invoke-direct {p1, p0}, Lf9/k2;-><init>(Landroid/content/Context;)V

    iget-object p0, p1, Lf9/k2;->a:Landroid/content/Context;

    const-string v1, "pref_default"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "branch_key_feature_disabled_state"

    const/4 v3, 0x1

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-virtual {p1, v2}, Lf9/k2;->b(Z)V

    :cond_0
    iget-object p0, v0, Lg9/w1;->l:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
