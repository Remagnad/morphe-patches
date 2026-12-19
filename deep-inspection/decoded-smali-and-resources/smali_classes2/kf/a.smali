.class public abstract Lkf/a;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

.field public final h:Landroid/view/View;

.field public final i:Landroid/view/View;

.field public j:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public k:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

.field public l:Lcom/honeyspace/sdk/HoneySharedData;

.field public m:Lcom/honeyspace/ui/common/util/VibratorUtil;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;Landroid/view/View;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lkf/a;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    iput-object p4, p0, Lkf/a;->h:Landroid/view/View;

    iput-object p5, p0, Lkf/a;->i:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
.end method
