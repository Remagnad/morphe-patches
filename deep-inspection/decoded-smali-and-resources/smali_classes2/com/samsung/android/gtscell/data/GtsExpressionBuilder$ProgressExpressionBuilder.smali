.class public final Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$SubExpressionBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/gtscell/data/GtsExpressionBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ProgressExpressionBuilder"
.end annotation


# instance fields
.field private max:I

.field private min:I

.field private name:Ljava/lang/String;

.field private progress:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    iput v0, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->max:I

    const-string v0, ""

    iput-object v0, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public build()Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$GtsExpressionData;
    .locals 4

    iget v0, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->max:I

    iget v1, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->progress:I

    if-ge v0, v1, :cond_0

    move v0, v1

    :cond_0
    iput v0, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->max:I

    iget v0, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->min:I

    if-le v0, v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    iput v1, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->min:I

    new-instance v0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$GtsExpressionData;

    invoke-direct {v0}, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$GtsExpressionData;-><init>()V

    sget-object v1, Lcom/samsung/android/gtscell/data/GtsExpressionType;->TYPE_PROGRESS:Lcom/samsung/android/gtscell/data/GtsExpressionType;

    invoke-virtual {v0, v1}, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$GtsExpressionData;->setExpressionType(Lcom/samsung/android/gtscell/data/GtsExpressionType;)V

    invoke-virtual {v0}, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$GtsExpressionData;->getExpression()Ljava/util/Map;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->progress:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "exp_value"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$GtsExpressionData;->getExpression()Ljava/util/Map;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->min:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "exp_min"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$GtsExpressionData;->getExpression()Ljava/util/Map;

    move-result-object v1

    iget v2, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->max:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "exp_max"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$GtsExpressionData;->getExpression()Ljava/util/Map;

    move-result-object v1

    const-string v2, "exp_name"

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public final setMax(I)Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;
    .locals 0

    iput p1, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->max:I

    return-object p0
.end method

.method public final setMin(I)Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;
    .locals 0

    iput p1, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->min:I

    return-object p0
.end method

.method public final setName(Ljava/lang/String;)Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;
    .locals 1

    const-string v0, "name"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final setProgress(I)Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;
    .locals 0

    iput p1, p0, Lcom/samsung/android/gtscell/data/GtsExpressionBuilder$ProgressExpressionBuilder;->progress:I

    return-object p0
.end method
