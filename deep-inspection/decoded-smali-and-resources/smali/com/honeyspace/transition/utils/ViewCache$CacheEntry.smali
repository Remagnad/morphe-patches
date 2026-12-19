.class final Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/utils/ViewCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CacheEntry"
.end annotation


# instance fields
.field private currentSize:I

.field private final maxSize:I

.field private final views:[Landroid/view/View;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->maxSize:I

    new-array p1, p1, [Landroid/view/View;

    iput-object p1, p0, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->views:[Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final getCurrentSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->currentSize:I

    return p0
.end method

.method public final getMaxSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->maxSize:I

    return p0
.end method

.method public final getViews()[Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->views:[Landroid/view/View;

    return-object p0
.end method

.method public final setCurrentSize(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/utils/ViewCache$CacheEntry;->currentSize:I

    return-void
.end method
