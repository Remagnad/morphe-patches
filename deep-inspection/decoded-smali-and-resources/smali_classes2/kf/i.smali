.class public abstract Lkf/i;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic l:I


# instance fields
.field public final e:Landroid/widget/ImageView;

.field public h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

.field public j:Lof/a;

.field public k:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/ImageView;)V
    .locals 1

    const/4 v0, 0x6

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lkf/i;->e:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public abstract c(Lof/a;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;)V
.end method

.method public abstract e(Landroid/view/View$OnClickListener;)V
.end method

.method public abstract f(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
.end method
