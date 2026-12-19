.class public final Lic/g;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

.field public final synthetic h:Lcom/honeyspace/ui/common/iconview/FolderIconView;

.field public final synthetic i:Ljava/util/List;

.field public final synthetic j:Lcom/honeyspace/ui/common/iconview/IconView;

.field public final synthetic k:Lfc/i;

.field public final synthetic l:I

.field public final synthetic m:Lic/o;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lcom/honeyspace/ui/common/iconview/FolderIconView;Ljava/util/List;Lcom/honeyspace/ui/common/iconview/IconView;Lfc/i;ILic/o;)V
    .locals 0

    iput-object p1, p0, Lic/g;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    iput-object p2, p0, Lic/g;->h:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    iput-object p3, p0, Lic/g;->i:Ljava/util/List;

    iput-object p4, p0, Lic/g;->j:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p5, p0, Lic/g;->k:Lfc/i;

    iput p6, p0, Lic/g;->l:I

    iput-object p7, p0, Lic/g;->m:Lic/o;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;Z)V
    .locals 6

    const-string p2, "animation"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "dropToCreateFolder onAnimationEnd"

    iget-object p2, p0, Lic/g;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-static {p2, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lic/g;->h:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lic/g;->i:Ljava/util/List;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lic/g;->j:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->x(Landroid/view/View;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v0

    iget-object p1, p0, Lic/g;->k:Lfc/i;

    invoke-virtual {p1}, Lfc/i;->c()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    new-instance p1, Ls9/z;

    iget v0, p0, Lic/g;->l:I

    iget-object p0, p0, Lic/g;->m:Lic/o;

    invoke-direct {p1, p2, v0, p0}, Ls9/z;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;ILic/o;)V

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->B(Lum/a;)V

    return-void
.end method
