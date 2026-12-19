.class public final Lcom/honeyspace/common/utils/BooleanExtensionKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final else(ZLum/a;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lum/a;",
            ")Z"
        }
    .end annotation

    const-string v0, "block"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p0, :cond_0

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return p0
.end method

.method public static final then(ZLum/a;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lum/a;",
            ")Z"
        }
    .end annotation

    const-string v0, "block"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return p0
.end method
