.class public final Ld0/i;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ld0/l;

.field public c:Ld0/m;

.field public d:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld0/m;

    invoke-direct {v0}, Ld0/m;-><init>()V

    iput-object v0, p0, Ld0/i;->c:Ld0/m;

    return-void
.end method


# virtual methods
.method public final finalize()V
    .locals 5

    iget-object v0, p0, Ld0/i;->b:Ld0/l;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ld0/l;->isDone()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Ld0/b;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "The completer object was garbage collected - this future would otherwise never complete. The tag was: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Ld0/i;->a:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Ld0/b;-><init>(Ljava/lang/String;I)V

    iget-object v0, v0, Ld0/l;->h:Ld0/k;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ld0/c;

    invoke-direct {v3, v2}, Ld0/c;-><init>(Ljava/lang/Throwable;)V

    sget-object v2, Ld0/h;->l:Lg/b;

    invoke-virtual {v2, v0, v1, v3}, Lg/b;->b(Ld0/h;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v0}, Ld0/h;->b(Ld0/h;)V

    :cond_0
    iget-boolean v0, p0, Ld0/i;->d:Z

    if-nez v0, :cond_1

    iget-object p0, p0, Ld0/i;->c:Ld0/m;

    if-eqz p0, :cond_1

    invoke-virtual {p0, v1}, Ld0/m;->f(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method
