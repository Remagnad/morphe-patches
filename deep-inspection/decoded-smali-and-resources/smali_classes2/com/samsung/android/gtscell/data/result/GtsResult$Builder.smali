.class public final Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/gtscell/data/result/GtsResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final itemResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/samsung/android/gtscell/data/result/GtsItemResult;",
            ">;"
        }
    .end annotation
.end field

.field private state:Lcom/samsung/android/gtscell/data/result/GtsResult$State;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;->itemResults:Ljava/util/List;

    sget-object v0, Lcom/samsung/android/gtscell/data/result/GtsResult$State;->READY:Lcom/samsung/android/gtscell/data/result/GtsResult$State;

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;->state:Lcom/samsung/android/gtscell/data/result/GtsResult$State;

    return-void
.end method


# virtual methods
.method public final build()Lcom/samsung/android/gtscell/data/result/GtsResult;
    .locals 2

    iget-object v0, p0, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;->state:Lcom/samsung/android/gtscell/data/result/GtsResult$State;

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;->itemResults:Ljava/util/List;

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/samsung/android/gtscell/data/result/GtsItemResult;

    invoke-interface {p0, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, [Lcom/samsung/android/gtscell/data/result/GtsItemResult;

    new-instance v1, Lcom/samsung/android/gtscell/data/result/GtsResult;

    invoke-direct {v1, v0, p0}, Lcom/samsung/android/gtscell/data/result/GtsResult;-><init>(Lcom/samsung/android/gtscell/data/result/GtsResult$State;[Lcom/samsung/android/gtscell/data/result/GtsItemResult;)V

    return-object v1

    :cond_0
    new-instance p0, Lmm/l;

    const-string v0, "null cannot be cast to non-null type kotlin.Array<T>"

    invoke-direct {p0, v0}, Lmm/l;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final getItemResults()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/samsung/android/gtscell/data/result/GtsItemResult;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;->itemResults:Ljava/util/List;

    return-object p0
.end method

.method public final getState()Lcom/samsung/android/gtscell/data/result/GtsResult$State;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;->state:Lcom/samsung/android/gtscell/data/result/GtsResult$State;

    return-object p0
.end method

.method public final setState(Lcom/samsung/android/gtscell/data/result/GtsResult$State;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/result/GtsResult$Builder;->state:Lcom/samsung/android/gtscell/data/result/GtsResult$State;

    return-void
.end method
