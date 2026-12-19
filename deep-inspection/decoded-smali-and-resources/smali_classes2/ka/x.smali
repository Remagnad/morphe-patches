.class public final Lka/x;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

.field public final synthetic h:I

.field public final synthetic i:Ljava/util/List;

.field public final synthetic j:Ljava/util/List;

.field public final synthetic k:Lcom/honeyspace/ui/common/iconview/IconView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;ILjava/util/ArrayList;Ljava/util/ArrayList;Lcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 0

    iput-object p1, p0, Lka/x;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    iput p2, p0, Lka/x;->h:I

    iput-object p3, p0, Lka/x;->i:Ljava/util/List;

    iput-object p4, p0, Lka/x;->j:Ljava/util/List;

    iput-object p5, p0, Lka/x;->k:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;Z)V
    .locals 7

    const-string p2, "animation"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lka/x;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    const-string p2, "dropToExistFolder onAnimationEnd"

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p2, p1, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p2, :cond_1

    new-instance v6, Lr9/p;

    iget-object v2, p0, Lka/x;->i:Ljava/util/List;

    iget-object v3, p0, Lka/x;->j:Ljava/util/List;

    iget-object v4, p0, Lka/x;->k:Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 v5, 0x4

    move-object v0, v6

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lr9/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget v0, p0, Lka/x;->h:I

    invoke-virtual {p2, v0, v6}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->c0(ILr9/p;)Z

    move-result p2

    if-nez p2, :cond_0

    const-string p2, "dropToExistFolder no folder in items"

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p2, p0, Lka/x;->i:Ljava/util/List;

    iget-object p0, p0, Lka/x;->j:Ljava/util/List;

    invoke-static {p1, p2, p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->c(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;Ljava/util/List;Ljava/util/List;)V

    :cond_0
    return-void

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
