.class public final Lcom/samsung/android/gtscell/data/GtsSupplierKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final gtsSupplier(Lum/c;)Lcom/samsung/android/gtscell/data/GtsSupplier;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Lum/c;",
            ")",
            "Lcom/samsung/android/gtscell/data/GtsSupplier<",
            "TT;TR;>;"
        }
    .end annotation

    const-string v0, "action"

    invoke-static {p0, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/samsung/android/gtscell/data/GtsSupplierKt$gtsSupplier$1;

    invoke-direct {v0, p0}, Lcom/samsung/android/gtscell/data/GtsSupplierKt$gtsSupplier$1;-><init>(Lum/c;)V

    return-object v0
.end method
