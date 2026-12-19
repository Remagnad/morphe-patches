.class public final Lkn/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Z

.field public b:Z

.field public final c:Z

.field public final d:Z

.field public final e:Z

.field public final f:Ljava/lang/String;

.field public final g:Z

.field public final h:Z

.field public final i:Ljava/lang/String;

.field public final j:Z

.field public final k:Lmn/a;


# direct methods
.method public constructor <init>(Lln/c;)V
    .locals 1

    const-string v0, "conf"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-boolean v0, p1, Lln/c;->a:Z

    iput-boolean v0, p0, Lkn/g;->a:Z

    iget-boolean v0, p1, Lln/c;->b:Z

    iput-boolean v0, p0, Lkn/g;->b:Z

    iget-boolean v0, p1, Lln/c;->c:Z

    iput-boolean v0, p0, Lkn/g;->c:Z

    iget-boolean v0, p1, Lln/c;->d:Z

    iput-boolean v0, p0, Lkn/g;->d:Z

    iget-boolean v0, p1, Lln/c;->e:Z

    iput-boolean v0, p0, Lkn/g;->e:Z

    iget-object v0, p1, Lln/c;->f:Ljava/lang/String;

    iput-object v0, p0, Lkn/g;->f:Ljava/lang/String;

    iget-boolean v0, p1, Lln/c;->g:Z

    iput-boolean v0, p0, Lkn/g;->g:Z

    iget-boolean v0, p1, Lln/c;->h:Z

    iput-boolean v0, p0, Lkn/g;->h:Z

    iget-object v0, p1, Lln/c;->i:Ljava/lang/String;

    iput-object v0, p0, Lkn/g;->i:Ljava/lang/String;

    iget-boolean v0, p1, Lln/c;->j:Z

    iput-boolean v0, p0, Lkn/g;->j:Z

    iget-object p1, p1, Lln/c;->k:Lmn/a;

    iput-object p1, p0, Lkn/g;->k:Lmn/a;

    return-void
.end method
