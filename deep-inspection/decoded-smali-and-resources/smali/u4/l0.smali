.class public final Lu4/l0;
.super Lu4/x;
.source "SourceFile"


# instance fields
.field public t:[Ljava/io/File;


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/x;-><init>(Lu4/n;Landroid/os/Bundle;)V

    const-string p1, "get_SRM_restore_file"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 1

    const-string v0, "SmartSwitchBnr"

    invoke-virtual {p0, v0}, Lu4/x;->o(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lu4/l0;->t:[Ljava/io/File;

    invoke-static {v0}, Lu4/x;->m([Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, -0x3

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final c()Landroid/os/Bundle;
    .locals 6

    invoke-super {p0}, Lu4/p;->c()Landroid/os/Bundle;

    move-result-object v0

    iget v1, p0, Lu4/p;->l:I

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    iget-object v1, p0, Lu4/l0;->t:[Ljava/io/File;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v4}, Lu4/x;->n(Ljava/io/File;)[B

    move-result-object v4

    invoke-virtual {v0, v5, v4}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public final bridge synthetic get()Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lu4/l0;->c()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method
