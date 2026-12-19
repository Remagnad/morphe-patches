.class public final Lka/w;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

.field public final synthetic h:Lcom/honeyspace/ui/common/iconview/FolderIconView;

.field public final synthetic i:Lcom/honeyspace/ui/common/iconview/IconView;

.field public final synthetic j:Ljava/util/List;

.field public final synthetic k:Ljava/util/List;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Lcom/honeyspace/ui/common/iconview/FolderIconView;Lcom/honeyspace/ui/common/iconview/IconView;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 0

    iput-object p1, p0, Lka/w;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    iput-object p2, p0, Lka/w;->h:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    iput-object p3, p0, Lka/w;->i:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p4, p0, Lka/w;->j:Ljava/util/List;

    iput-object p5, p0, Lka/w;->k:Ljava/util/List;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;Z)V
    .locals 8

    const-string p2, "animation"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lka/w;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    const-string p2, "dropToCreateFolder onAnimationEnd"

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p2, p0, Lka/w;->h:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    iget-object v0, p1, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const/4 v1, 0x0

    const-string v2, "viewModel"

    if-eqz v0, :cond_6

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n1:Lma/d;

    if-eqz v0, :cond_1

    iget-object v3, p0, Lka/w;->i:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v3

    check-cast v0, Lka/y1;

    invoke-virtual {v0, v3}, Lka/y1;->m(I)V

    :cond_1
    instance-of v0, p2, Lcom/honeyspace/sdk/transition/SearchableView;

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move-object p2, v1

    :goto_1
    if-eqz p2, :cond_3

    invoke-interface {p2}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result p2

    goto :goto_2

    :cond_3
    const/4 p2, -0x1

    :goto_2
    iget-object v6, p1, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v6, :cond_5

    new-instance v7, Lr9/p;

    iget-object v2, p0, Lka/w;->j:Ljava/util/List;

    iget-object v3, p0, Lka/w;->k:Ljava/util/List;

    iget-object v4, p0, Lka/w;->h:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    const/4 v5, 0x3

    move-object v0, v7

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lr9/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v6, p2, v7}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->c0(ILr9/p;)Z

    move-result p2

    if-nez p2, :cond_4

    const-string p2, "dropToCreateFolder no folder in items"

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p2, p0, Lka/w;->j:Ljava/util/List;

    iget-object p0, p0, Lka/w;->k:Ljava/util/List;

    invoke-static {p1, p2, p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->c(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Ljava/util/List;Ljava/util/List;)V

    :cond_4
    return-void

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
