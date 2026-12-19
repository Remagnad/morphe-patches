.class public final Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/accessibility/DragAnnouncer$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer$Companion;

.field public static final EMPTY_CELL:I = 0x0

.field public static final FOLDERING:I = 0x1


# instance fields
.field private final accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

.field private final announceResources:Lcom/honeyspace/ui/common/AnnounceResources;

.field private final announcingView:Landroid/view/View;

.field private final cellLayout:Lcom/honeyspace/ui/common/CellLayout;

.field private folderingChecked:Z

.field private iconCell:Z

.field private isFolder:Z

.field private label:Ljava/lang/String;

.field private newCell:Z

.field private final tag:Ljava/lang/String;

.field private targetCell:Landroid/graphics/Point;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->Companion:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/common/utils/AccessibilityUtils;)V
    .locals 1

    const-string v0, "announcingView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cellLayout"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessibilityUtils"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announcingView:Landroid/view/View;

    iput-object p2, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->cellLayout:Lcom/honeyspace/ui/common/CellLayout;

    iput-object p3, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    const-string p2, "DragAnnouncer"

    iput-object p2, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->tag:Ljava/lang/String;

    new-instance p2, Lcom/honeyspace/ui/common/AnnounceResources;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p3, "announcingView.context"

    invoke-static {p1, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/AnnounceResources;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announceResources:Lcom/honeyspace/ui/common/AnnounceResources;

    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->targetCell:Landroid/graphics/Point;

    return-void
.end method

.method public static synthetic announce$default(Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;IZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announce(IZ)V

    return-void
.end method


# virtual methods
.method public final announce(IZ)V
    .locals 2

    if-nez p2, :cond_0

    iget-boolean p2, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->newCell:Z

    if-eqz p2, :cond_4

    iget-boolean p2, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->iconCell:Z

    if-eqz p2, :cond_0

    iget-boolean p2, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->folderingChecked:Z

    if-eqz p2, :cond_4

    :cond_0
    if-eqz p1, :cond_3

    const/4 p2, 0x1

    if-eq p1, p2, :cond_1

    goto :goto_0

    :cond_1
    iget-boolean p1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->isFolder:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    iget-object p2, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announcingView:Landroid/view/View;

    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announceResources:Lcom/honeyspace/ui/common/AnnounceResources;

    iget-object v1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/AnnounceResources;->getAddToFolder(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->forceAnnounce(Landroid/view/View;Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    iget-object p2, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announcingView:Landroid/view/View;

    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announceResources:Lcom/honeyspace/ui/common/AnnounceResources;

    iget-object v1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/AnnounceResources;->getCreateFolder(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->forceAnnounce(Landroid/view/View;Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    iget-object p2, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announcingView:Landroid/view/View;

    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announceResources:Lcom/honeyspace/ui/common/AnnounceResources;

    iget-object v1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->targetCell:Landroid/graphics/Point;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/AnnounceResources;->getMoveToEmptyCell(Landroid/graphics/Point;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/honeyspace/common/utils/AccessibilityUtils;->forceAnnounce(Landroid/view/View;Ljava/lang/CharSequence;)V

    :goto_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->newCell:Z

    :cond_4
    return-void
.end method

.method public final enterNewCell(Landroid/graphics/Point;)V
    .locals 4

    const-string v0, "point"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->targetCell:Landroid/graphics/Point;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->newCell:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->folderingChecked:Z

    iput-boolean v1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->isFolder:Z

    iget-object v2, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->cellLayout:Lcom/honeyspace/ui/common/CellLayout;

    iget v3, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {v2, v3, p1}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->iconCell:Z

    instance-of v0, p1, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getLabel()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->label:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getUniversalSwitchInfo()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isFolderItem()Z

    move-result p1

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    iput-boolean p1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->isFolder:Z

    :cond_1
    sget-object p1, Lmm/n;->a:Lmm/n;

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    if-nez p1, :cond_3

    iput-boolean v1, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->iconCell:Z

    :cond_3
    return-void
.end method

.method public final foderingChecked()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->newCell:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->folderingChecked:Z

    :cond_0
    return-void
.end method

.method public final getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-object p0
.end method

.method public final getAnnouncingView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announcingView:Landroid/view/View;

    return-object p0
.end method

.method public final getCellLayout()Lcom/honeyspace/ui/common/CellLayout;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->cellLayout:Lcom/honeyspace/ui/common/CellLayout;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final resetDescription()V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announcingView:Landroid/view/View;

    const-string v0, ""

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method
