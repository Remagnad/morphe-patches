.class public abstract Lta/k;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/honeyspace/common/utils/SupportedGridStyle;

.field public final c:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/utils/SupportedGridStyle;)V
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "supportedGridStyle"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lta/k;->a:Landroid/content/Context;

    iput-object p2, p0, Lta/k;->b:Lcom/honeyspace/common/utils/SupportedGridStyle;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/SupportedGridStyle;->getCurrentAppsSupportedGridList()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Point;

    iget-object v1, p0, Lta/k;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v1

    iget-object v2, p0, Lta/k;->b:Lcom/honeyspace/common/utils/SupportedGridStyle;

    invoke-virtual {v2, v1}, Lcom/honeyspace/common/utils/SupportedGridStyle;->isNeedArabicDigits(Ljava/util/Locale;)Z

    move-result v2

    const-string v3, "x"

    if-eqz v2, :cond_0

    iget-object v2, p0, Lta/k;->b:Lcom/honeyspace/common/utils/SupportedGridStyle;

    iget v4, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {v2, v4, v1}, Lcom/honeyspace/common/utils/SupportedGridStyle;->toLocaleDigits(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lta/k;->b:Lcom/honeyspace/common/utils/SupportedGridStyle;

    iget v0, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {v4, v0, v1}, Lcom/honeyspace/common/utils/SupportedGridStyle;->toLocaleDigits(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lta/k;->b:Lcom/honeyspace/common/utils/SupportedGridStyle;

    iget v4, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {v2, v4, v1}, Lcom/honeyspace/common/utils/SupportedGridStyle;->toLocaleDigits(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lta/k;->b:Lcom/honeyspace/common/utils/SupportedGridStyle;

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {v4, v0, v1}, Lcom/honeyspace/common/utils/SupportedGridStyle;->toLocaleDigits(ILjava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iput-object p1, p0, Lta/k;->c:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public abstract a()I
.end method

.method public abstract b()I
.end method

.method public abstract c()I
.end method

.method public abstract d()I
.end method

.method public abstract e()I
.end method

.method public abstract f()I
.end method

.method public abstract g()I
.end method

.method public abstract h()I
.end method

.method public abstract i()I
.end method

.method public abstract j()I
.end method

.method public abstract k()I
.end method

.method public final l(II)I
    .locals 1

    iget-object p0, p0, Lta/k;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method
