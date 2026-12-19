.class public abstract Landroidx/compose/ui/platform/f;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    sget v0, Lq/l;->a:I

    new-instance v0, Lq/e;

    invoke-direct {v0}, Lq/e;-><init>()V

    sget-object v0, Lq/a;->i:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->j:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->k:Lq/a;

    new-instance v1, Lq/e;

    invoke-direct {v1, v0}, Lq/e;-><init>(Lq/a;)V

    sget-object v0, Lq/a;->l:Lq/a;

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
