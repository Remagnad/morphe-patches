.class public final Lcom/honeyspace/search/ui/honeypot/presentation/content/card/FlexCardViewHolder$MaxLineFlexboxLayoutManager;
.super Lcom/google/android/flexbox/FlexboxLayoutManager;
.source "SourceFile"


# instance fields
.field public final V:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/google/android/flexbox/FlexboxLayoutManager;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/card/FlexCardViewHolder$MaxLineFlexboxLayoutManager;->V:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 0

    iget p0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->z:I

    return p0
.end method

.method public final c()Ljava/util/List;
    .locals 2

    iget-object v0, p0, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    iget p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/content/card/FlexCardViewHolder$MaxLineFlexboxLayoutManager;->V:I

    if-lez p0, :cond_0

    if-le v1, p0, :cond_0

    invoke-interface {v0, p0, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->clear()V

    :cond_0
    return-object v0
.end method
