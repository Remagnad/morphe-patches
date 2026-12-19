.class public final Lcom/samsung/android/gtscell/data/GtsSupplierKt$gtsSupplier$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/gtscell/data/GtsSupplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/gtscell/data/GtsSupplierKt;->gtsSupplier(Lum/c;)Lcom/samsung/android/gtscell/data/GtsSupplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/samsung/android/gtscell/data/GtsSupplier<",
        "TT;TR;>;"
    }
.end annotation


# instance fields
.field final synthetic $action:Lum/c;


# direct methods
.method public constructor <init>(Lum/c;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsSupplierKt$gtsSupplier$1;->$action:Lum/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TR;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/GtsSupplierKt$gtsSupplier$1;->$action:Lum/c;

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
