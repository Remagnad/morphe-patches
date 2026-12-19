.class public final Lcom/honeyspace/ui/common/SyncOnGuide;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/SyncOnGuide$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/SyncOnGuide$Companion;

.field public static final GUIDE_NEEDED_SCREEN_COUNT:I = 0x1


# instance fields
.field private fullSyncDragGuideView:Landroid/view/View;

.field private prefKey:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/SyncOnGuide$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/SyncOnGuide$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/SyncOnGuide;->Companion:Lcom/honeyspace/ui/common/SyncOnGuide$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final addView(Landroid/view/ViewGroup;)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/SyncOnGuide;->fullSyncDragGuideView:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private final createAndAddView(Landroid/view/ViewGroup;)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/SyncOnGuide;->fullSyncDragGuideView:Landroid/view/View;

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$layout;->sync_on_guide_layout:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/SyncOnGuide;->fullSyncDragGuideView:Landroid/view/View;

    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/SyncOnGuide;->addView(Landroid/view/ViewGroup;)V

    return-void
.end method

.method private final setViewMargin(IIII)Landroid/widget/FrameLayout$LayoutParams;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/SyncOnGuide;->fullSyncDragGuideView:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/FrameLayout$LayoutParams;

    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput p2, p0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iput p3, p0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {p0, p4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public final changeSyncOnGuideVisibility(I)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/SyncOnGuide;->fullSyncDragGuideView:Landroid/view/View;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public final createView(Landroid/view/ViewGroup;Ljava/lang/String;)V
    .locals 1

    const-string v0, "key"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    iput-object p2, p0, Lcom/honeyspace/ui/common/SyncOnGuide;->prefKey:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/SyncOnGuide;->createAndAddView(Landroid/view/ViewGroup;)V

    :cond_0
    return-void
.end method

.method public final onNewPageAdded(Landroid/content/Context;Lcom/honeyspace/common/utils/CoverSyncHelper;I)Z
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/SyncOnGuide;->fullSyncDragGuideView:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    if-ne p3, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p3, p0, Lcom/honeyspace/ui/common/SyncOnGuide;->prefKey:Ljava/lang/String;

    if-eqz p3, :cond_1

    const/4 v1, 0x3

    invoke-virtual {p2, p1, p3, v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;->setSyncOnGuideCount(Landroid/content/Context;Ljava/lang/String;I)V

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/SyncOnGuide;->changeSyncOnGuideVisibility(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/SyncOnGuide;->removeViewFromParent()V

    return v0

    :cond_1
    :goto_0
    return v1
.end method

.method public final removeViewFromParent()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/SyncOnGuide;->fullSyncDragGuideView:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/SyncOnGuide;->fullSyncDragGuideView:Landroid/view/View;

    return-void
.end method

.method public final updateView(IILandroid/graphics/Rect;II)V
    .locals 1

    const-string v0, "padding"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p3, Landroid/graphics/Rect;->left:I

    sub-int/2addr p1, v0

    iget v0, p3, Landroid/graphics/Rect;->right:I

    sub-int/2addr p1, v0

    sub-int/2addr p1, p4

    div-int/lit8 p1, p1, 0x2

    iget p4, p3, Landroid/graphics/Rect;->top:I

    sub-int/2addr p2, p4

    iget p3, p3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p2, p3

    invoke-direct {p0, p1, p2, p5, v0}, Lcom/honeyspace/ui/common/SyncOnGuide;->setViewMargin(IIII)Landroid/widget/FrameLayout$LayoutParams;

    return-void
.end method
