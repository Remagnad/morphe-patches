.class public final Lcom/honeyspace/transition/utils/ViewCache;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;
    }
.end annotation


# instance fields
.field private final cache:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/transition/utils/ViewCache;->cache:Landroid/util/SparseArray;

    return-void
.end method

.method public static synthetic getView$default(Lcom/honeyspace/transition/utils/ViewCache;ILandroid/content/Context;Landroid/view/ViewGroup;ZILjava/lang/Object;)Landroid/view/View;
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/utils/ViewCache;->getView(ILandroid/content/Context;Landroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final clear()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/utils/ViewCache;->cache:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method public final getView(ILandroid/content/Context;Landroid/view/ViewGroup;Z)Landroid/view/View;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(I",
            "Landroid/content/Context;",
            "Landroid/view/ViewGroup;",
            "Z)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    move-object p4, v0

    goto :goto_0

    :cond_0
    iget-object p4, p0, Lcom/honeyspace/transition/utils/ViewCache;->cache:Landroid/util/SparseArray;

    invoke-virtual {p4, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;

    :goto_0
    if-nez p4, :cond_1

    new-instance p4, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;

    const/4 v1, 0x1

    invoke-direct {p4, v1}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;-><init>(I)V

    iget-object p0, p0, Lcom/honeyspace/transition/utils/ViewCache;->cache:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, p4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1
    invoke-virtual {p4}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->getCurrentSize()I

    move-result p0

    if-lez p0, :cond_2

    invoke-virtual {p4}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->getCurrentSize()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {p4, p0}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->setCurrentSize(I)V

    invoke-virtual {p4}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->getViews()[Landroid/view/View;

    move-result-object p0

    invoke-virtual {p4}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->getCurrentSize()I

    move-result p1

    aget-object p0, p0, p1

    invoke-virtual {p4}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->getViews()[Landroid/view/View;

    move-result-object p1

    invoke-virtual {p4}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->getCurrentSize()I

    move-result p2

    aput-object v0, p1, p2

    goto :goto_1

    :cond_2
    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p3, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    sget p1, Lcom/honeyspace/transition/R$id;->cache_entry_tag_id:I

    invoke-virtual {p0, p1, p4}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :goto_1
    return-object p0
.end method

.method public final recycleView(ILandroid/view/View;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/transition/utils/ViewCache;->cache:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;

    sget p1, Lcom/honeyspace/transition/R$id;->cache_entry_tag_id:I

    invoke-virtual {p2, p1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p1

    if-eq p0, p1, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->getCurrentSize()I

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->getMaxSize()I

    move-result v0

    if-ge p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->getViews()[Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->getCurrentSize()I

    move-result v0

    aput-object p2, p1, v0

    invoke-virtual {p0}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->getCurrentSize()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->setCurrentSize(I)V

    :cond_1
    return-void
.end method

.method public final setCacheSize(II)V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/transition/utils/ViewCache;->cache:Landroid/util/SparseArray;

    new-instance v0, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;

    invoke-direct {v0, p2}, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;-><init>(I)V

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
