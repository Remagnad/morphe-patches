.class public abstract Lkf/m;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroid/widget/ImageView;

.field public final h:Landroid/widget/FrameLayout;

.field public final i:Landroid/view/View;

.field public final j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

.field public final k:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

.field public final l:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;

.field public m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

.field public o:Lcom/honeyspace/ui/common/pagereorder/PageReorder;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/FrameLayout;Landroid/view/View;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;)V
    .locals 1

    const/16 v0, 0xd

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lkf/m;->e:Landroid/widget/ImageView;

    iput-object p4, p0, Lkf/m;->h:Landroid/widget/FrameLayout;

    iput-object p5, p0, Lkf/m;->i:Landroid/view/View;

    iput-object p6, p0, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    iput-object p7, p0, Lkf/m;->k:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    iput-object p8, p0, Lkf/m;->l:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;)V
.end method
