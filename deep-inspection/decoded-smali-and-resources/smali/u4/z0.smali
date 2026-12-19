.class public final Lu4/z0;
.super Lu4/y0;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/y0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    const-string p1, "put_SRM_restore_file"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x1

    iput p1, p0, Lu4/p;->n:I

    const-string p0, "SmartSwitchBnr/"

    sput-object p0, Lu4/y0;->v:Ljava/lang/String;

    return-void
.end method
