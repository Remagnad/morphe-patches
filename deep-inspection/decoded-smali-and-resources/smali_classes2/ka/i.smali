.class public final Lka/i;
.super Lka/e;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lka/q;


# direct methods
.method public constructor <init>(Lka/q;)V
    .locals 0

    iput-object p1, p0, Lka/i;->a:Lka/q;

    invoke-direct {p0}, Lka/e;-><init>()V

    return-void
.end method


# virtual methods
.method public final onItemRangeInserted(Landroidx/databinding/ObservableList;II)V
    .locals 3

    if-eqz p1, :cond_4

    invoke-static {p1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lha/e;

    iget-object p3, p0, Lka/i;->a:Lka/q;

    iget-object p3, p3, Lka/q;->q:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lha/e;

    invoke-virtual {v1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    invoke-virtual {p2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    if-ne v1, v2, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_1

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    check-cast v0, Lha/e;

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lha/e;->e()I

    move-result p3

    invoke-virtual {v0, p3}, Lha/e;->h(I)V

    invoke-virtual {p2}, Lha/e;->d()I

    move-result p2

    invoke-virtual {v0, p2}, Lha/e;->g(I)V

    goto :goto_0

    :cond_4
    return-void
.end method
