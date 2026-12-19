.class public final synthetic Lof/z0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

.field public final synthetic h:I

.field public final synthetic i:I


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lof/z0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    iput p2, p0, Lof/z0;->h:I

    iput p3, p0, Lof/z0;->i:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    sget v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->r:I

    const-string v0, "this$0"

    iget-object v1, p0, Lof/z0;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->getViewModel()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v0

    iget v2, p0, Lof/z0;->h:I

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Z(I)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->j(I)Lof/n1;

    move-result-object v0

    if-eqz v0, :cond_0

    instance-of v1, v0, Lof/r1;

    if-eqz v1, :cond_0

    check-cast v0, Lof/r1;

    iget-object v0, v0, Lof/r1;->h:Lkf/k;

    iget-object v0, v0, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iget p0, p0, Lof/z0;->i:I

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->J(I)V

    :cond_0
    return-void
.end method
