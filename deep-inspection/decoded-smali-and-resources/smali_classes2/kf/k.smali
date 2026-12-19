.class public abstract Lkf/k;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic o:I


# instance fields
.field public final e:Lkf/a;

.field public final h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

.field public i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public j:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

.field public k:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

.field public l:Lof/a;

.field public m:Ljava/lang/Integer;

.field public n:Lcom/honeyspace/ui/common/entity/HoneyPot;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lkf/a;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)V
    .locals 1

    const/16 v0, 0x9

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lkf/k;->e:Lkf/a;

    iput-object p4, p0, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Lof/a;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;)V
.end method

.method public abstract e(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
.end method
