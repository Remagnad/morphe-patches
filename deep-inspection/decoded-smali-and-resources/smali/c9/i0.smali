.class public abstract Lc9/i0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public final d:Ljava/util/ArrayList;

.field public e:I

.field public f:Ljava/lang/String;

.field public g:Landroid/net/Uri;

.field public final h:I

.field public i:Landroid/content/Intent;

.field public j:Ljava/lang/String;

.field public k:Ljava/util/List;

.field public l:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lc9/i0;->a:Ljava/lang/String;

    iput-object v0, p0, Lc9/i0;->b:Ljava/lang/String;

    iput-object v0, p0, Lc9/i0;->c:Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lc9/i0;->d:Ljava/util/ArrayList;

    const/4 v1, -0x1

    iput v1, p0, Lc9/i0;->e:I

    iput-object v0, p0, Lc9/i0;->f:Ljava/lang/String;

    const/16 v1, 0xc

    iput v1, p0, Lc9/i0;->h:I

    iput-object v0, p0, Lc9/i0;->j:Ljava/lang/String;

    sget-object v0, Lnm/o;->e:Lnm/o;

    iput-object v0, p0, Lc9/i0;->k:Ljava/util/List;

    iput-object v0, p0, Lc9/i0;->l:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lc9/i0;->d:Ljava/util/ArrayList;

    return-object p0
.end method

.method public final b()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lc9/i0;->f:Ljava/lang/String;

    return-object p0
.end method

.method public c()I
    .locals 0

    iget p0, p0, Lc9/i0;->h:I

    return p0
.end method

.method public d()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lc9/i0;->a:Ljava/lang/String;

    return-object p0
.end method

.method public final e()Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lc9/i0;->i:Landroid/content/Intent;

    return-object p0
.end method

.method public final f()Z
    .locals 3

    invoke-virtual {p0}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, p0, Lc9/i0;->g:Landroid/net/Uri;

    if-nez v0, :cond_1

    iget-object p0, p0, Lc9/i0;->d:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    return v1
.end method

.method public g()Ljava/lang/String;
    .locals 8

    invoke-virtual {p0}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lc9/i0;->e:I

    iget-object v2, p0, Lc9/i0;->d:Ljava/util/ArrayList;

    const-string v3, ","

    const/4 v4, 0x0

    const/4 v5, 0x0

    sget-object v6, Lj8/j0;->p:Lj8/j0;

    const/16 v7, 0x1e

    invoke-static/range {v2 .. v7}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object p0

    const-string v2, "[content="

    const-string v3, " "

    invoke-static {v2, v0, v3, v1, v3}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-static {v0, p0, v1}, Lcom/honeyspace/ui/common/parser/a;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final h(I)V
    .locals 0

    iput p1, p0, Lc9/i0;->e:I

    return-void
.end method

.method public i(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lc9/i0;->a:Ljava/lang/String;

    return-void
.end method

.method public final j(Landroid/content/Intent;)V
    .locals 0

    iput-object p1, p0, Lc9/i0;->i:Landroid/content/Intent;

    return-void
.end method
