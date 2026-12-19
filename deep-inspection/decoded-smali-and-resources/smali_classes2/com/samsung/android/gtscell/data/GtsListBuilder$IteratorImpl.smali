.class Lcom/samsung/android/gtscell/data/GtsListBuilder$IteratorImpl;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;
.implements Lvm/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/gtscell/data/GtsListBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "IteratorImpl"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TB;>;",
        "Lvm/a;"
    }
.end annotation


# instance fields
.field private index:I

.field final synthetic this$0:Lcom/samsung/android/gtscell/data/GtsListBuilder;


# direct methods
.method public constructor <init>(Lcom/samsung/android/gtscell/data/GtsListBuilder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsListBuilder$IteratorImpl;->this$0:Lcom/samsung/android/gtscell/data/GtsListBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getIndex()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/gtscell/data/GtsListBuilder$IteratorImpl;->index:I

    return p0
.end method

.method public hasNext()Z
    .locals 1

    iget v0, p0, Lcom/samsung/android/gtscell/data/GtsListBuilder$IteratorImpl;->index:I

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/GtsListBuilder$IteratorImpl;->this$0:Lcom/samsung/android/gtscell/data/GtsListBuilder;

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/data/GtsListBuilder;->size()I

    move-result p0

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TB;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/data/GtsListBuilder$IteratorImpl;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/samsung/android/gtscell/data/GtsListBuilder$IteratorImpl;->this$0:Lcom/samsung/android/gtscell/data/GtsListBuilder;

    iget v1, p0, Lcom/samsung/android/gtscell/data/GtsListBuilder$IteratorImpl;->index:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/samsung/android/gtscell/data/GtsListBuilder$IteratorImpl;->index:I

    invoke-virtual {v0, v1}, Lcom/samsung/android/gtscell/data/GtsListBuilder;->getAt(I)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    invoke-static {}, Lgi/k;->X()V

    const/4 p0, 0x0

    throw p0

    :cond_1
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public remove()V
    .locals 1

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Operation is not supported for read-only collection"

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final setIndex(I)V
    .locals 0

    iput p1, p0, Lcom/samsung/android/gtscell/data/GtsListBuilder$IteratorImpl;->index:I

    return-void
.end method
