.class public abstract Landroidx/compose/ui/platform/i;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    sget-object v0, Lq/a;->m:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->n:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->o:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->p:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->q:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->r:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->s:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->t:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->u:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->v:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->w:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->x:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->y:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->z:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    return-void
.end method

.method public static final a(Ljava/lang/String;)V
    .locals 2

    const-string v0, "CompositionLocal "

    const-string v1, " not present"

    invoke-static {v0, p0, v1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
