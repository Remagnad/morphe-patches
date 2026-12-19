.class public final Ll3/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lk3/f;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Ljava/lang/String;

.field public final i:Lf3/i0;

.field public final j:Z

.field public final k:Z

.field public final l:Lmm/j;

.field public m:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lf3/i0;ZZ)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll3/g;->e:Landroid/content/Context;

    iput-object p2, p0, Ll3/g;->h:Ljava/lang/String;

    iput-object p3, p0, Ll3/g;->i:Lf3/i0;

    iput-boolean p4, p0, Ll3/g;->j:Z

    iput-boolean p5, p0, Ll3/g;->k:Z

    new-instance p1, Lg1/y;

    const/4 p2, 0x5

    invoke-direct {p1, p2, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Ll3/g;->l:Lmm/j;

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 2

    iget-object v0, p0, Ll3/g;->l:Lmm/j;

    iget-object v0, v0, Lmm/j;->h:Ljava/lang/Object;

    sget-object v1, Lqh/a;->k:Lqh/a;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object p0, p0, Ll3/g;->l:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ll3/f;

    invoke-virtual {p0}, Ll3/f;->close()V

    :cond_1
    return-void
.end method

.method public final getReadableDatabase()Lk3/b;
    .locals 1

    iget-object p0, p0, Ll3/g;->l:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ll3/f;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ll3/f;->N(Z)Lk3/b;

    move-result-object p0

    return-object p0
.end method

.method public final getWritableDatabase()Lk3/b;
    .locals 1

    iget-object p0, p0, Ll3/g;->l:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ll3/f;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ll3/f;->N(Z)Lk3/b;

    move-result-object p0

    return-object p0
.end method

.method public final setWriteAheadLoggingEnabled(Z)V
    .locals 2

    iget-object v0, p0, Ll3/g;->l:Lmm/j;

    iget-object v0, v0, Lmm/j;->h:Ljava/lang/Object;

    sget-object v1, Lqh/a;->k:Lqh/a;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, p0, Ll3/g;->l:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll3/f;

    const-string v1, "sQLiteOpenHelper"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/database/sqlite/SQLiteOpenHelper;->setWriteAheadLoggingEnabled(Z)V

    :cond_1
    iput-boolean p1, p0, Ll3/g;->m:Z

    return-void
.end method
