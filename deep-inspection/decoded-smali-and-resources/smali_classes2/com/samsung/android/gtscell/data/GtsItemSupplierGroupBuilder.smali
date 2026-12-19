.class public final Lcom/samsung/android/gtscell/data/GtsItemSupplierGroupBuilder;
.super Lcom/samsung/android/gtscell/data/GtsListBuilder;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/samsung/android/gtscell/data/GtsListBuilder<",
        "Lcom/samsung/android/gtscell/data/GtsItemSupplier;",
        "Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;",
        ">;"
    }
.end annotation


# instance fields
.field private final groupName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "groupName"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/samsung/android/gtscell/data/GtsListBuilder;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroupBuilder;->groupName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public build()Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;
    .locals 2

    .line 2
    new-instance v0, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;

    .line 3
    iget-object v1, p0, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroupBuilder;->groupName:Ljava/lang/String;

    .line 4
    invoke-static {p0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    .line 5
    invoke-direct {v0, v1, p0}, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v0
.end method

.method public bridge synthetic build()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/samsung/android/gtscell/data/GtsItemSupplierGroupBuilder;->build()Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;

    move-result-object p0

    return-object p0
.end method
