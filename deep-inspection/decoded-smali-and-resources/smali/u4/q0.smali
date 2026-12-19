.class public final Lu4/q0;
.super Lu4/x;
.source "SourceFile"


# instance fields
.field public final t:Landroid/os/Bundle;

.field public u:Ljava/lang/String;

.field public final v:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/x;-><init>(Lu4/n;Landroid/os/Bundle;)V

    iput-object p2, p0, Lu4/q0;->t:Landroid/os/Bundle;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lu4/q0;->v:Ljava/util/ArrayList;

    const-string p1, "get_vcf_file"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 4

    const/4 v0, -0x4

    iget-object v1, p0, Lu4/q0;->t:Landroid/os/Bundle;

    if-nez v1, :cond_0

    return v0

    :cond_0
    const-string v2, "filename"

    invoke-virtual {v1, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lu4/q0;->u:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lu4/q0;->u:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error file name is empty : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    return v0

    :cond_1
    const-string v0, "TempVcfForContact"

    invoke-virtual {p0, v0}, Lu4/x;->o(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lu4/x;->m([Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v0, "Error vcf files not exist in dir."

    invoke-virtual {p0, v0}, Lu4/p;->k(Ljava/lang/String;)V

    const/4 p0, -0x3

    return p0

    :cond_2
    iget-object p0, p0, Lu4/q0;->v:Ljava/util/ArrayList;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    const/4 p0, 0x0

    return p0
.end method

.method public final c()Landroid/os/Bundle;
    .locals 5

    invoke-super {p0}, Lu4/p;->c()Landroid/os/Bundle;

    move-result-object v0

    iget v1, p0, Lu4/p;->l:I

    if-nez v1, :cond_0

    iget-object v1, p0, Lu4/q0;->v:Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroidx/compose/ui/platform/e;

    const/16 v3, 0x10

    invoke-direct {v2, v3, p0}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    new-instance v3, Lu4/o0;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v2}, Lu4/o0;-><init>(ILum/c;)V

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, La2/c;

    const/16 v3, 0xc

    invoke-direct {v2, v3, v0, p0}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lu4/p0;

    invoke-direct {v3, v4, v2}, Lu4/p0;-><init>(ILum/c;)V

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    iget-object v1, p0, Lu4/q0;->u:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Successful set vcf data to bundle. fileName : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lu4/q0;->u:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed set vcf data to bundle. fileName : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    :goto_0
    return-object v0
.end method

.method public final bridge synthetic get()Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lu4/q0;->c()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method
