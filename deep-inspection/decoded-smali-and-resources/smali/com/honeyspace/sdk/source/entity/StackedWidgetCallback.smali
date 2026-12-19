.class public final Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private removeCallback:Lum/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/e;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;-><init>(Lum/e;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Lum/e;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            ")V"
        }
    .end annotation

    const-string v0, "removeCallback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;->removeCallback:Lum/e;

    return-void
.end method

.method public synthetic constructor <init>(Lum/e;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 4
    sget-object p1, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback$1;->INSTANCE:Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback$1;

    .line 5
    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;-><init>(Lum/e;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;Lum/e;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;->removeCallback:Lum/e;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;->copy(Lum/e;)Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lum/e;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/e;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;->removeCallback:Lum/e;

    return-object p0
.end method

.method public final copy(Lum/e;)Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            ")",
            "Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;"
        }
    .end annotation

    const-string p0, "removeCallback"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;

    invoke-direct {p0, p1}, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;-><init>(Lum/e;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;->removeCallback:Lum/e;

    iget-object p1, p1, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;->removeCallback:Lum/e;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final getRemoveCallback()Lum/e;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/e;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;->removeCallback:Lum/e;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;->removeCallback:Lum/e;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public final setRemoveCallback(Lum/e;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;->removeCallback:Lum/e;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;->removeCallback:Lum/e;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StackedWidgetCallback(removeCallback="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
