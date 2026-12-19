.class public final Lu4/i1;
.super Lu4/p;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    const-string p1, "undefined"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lu4/p;->l:I

    const-string p1, "undefined method requested"

    iput-object p1, p0, Lu4/p;->m:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method
