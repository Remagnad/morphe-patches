.class public final Lf3/b;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lc9/i0;Lc9/a;Ls9/i0;Lc9/w0;I)V
    .locals 0

    iput-object p1, p0, Lf3/b;->h:Ljava/lang/Object;

    iput-object p2, p0, Lf3/b;->i:Ljava/lang/Object;

    iput-object p3, p0, Lf3/b;->j:Ljava/lang/Object;

    iput-object p4, p0, Lf3/b;->k:Ljava/lang/Object;

    iput p5, p0, Lf3/b;->e:I

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, Landroid/view/View;

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lf3/b;->h:Ljava/lang/Object;

    check-cast v0, Lc9/i0;

    iget-object v1, p0, Lf3/b;->i:Ljava/lang/Object;

    check-cast v1, Lc9/a;

    iget-object v1, v1, Lc9/a;->d:Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v2, "v.context"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lf3/b;->j:Ljava/lang/Object;

    check-cast v2, Ls9/i0;

    iget-object v2, v2, Ls9/i0;->i:Ls9/e;

    invoke-static {v0, v1, p1, v2}, Luh/a;->N(Lc9/i0;Landroid/content/Intent;Landroid/content/Context;Ls9/e;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iget-object v0, p0, Lf3/b;->k:Ljava/lang/Object;

    check-cast v0, Lc9/w0;

    iget-object v0, v0, Lc9/w0;->a:Ljava/lang/String;

    const-string v1, "det"

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget p0, p0, Lf3/b;->e:I

    if-nez p0, :cond_0

    const-string p0, "call"

    goto :goto_0

    :cond_0
    const-string p0, "message"

    :goto_0
    const-string v0, "contact"

    invoke-virtual {p1, v0, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Li9/c;->e:Li9/c;

    const-string v0, "302"

    invoke-virtual {p0, v0, p1}, Li9/c;->b(Ljava/lang/String;Ljava/util/HashMap;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
