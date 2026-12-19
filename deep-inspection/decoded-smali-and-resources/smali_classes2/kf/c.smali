.class public abstract Lkf/c;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic l:I


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;

.field public final h:Lkf/g;

.field public i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public j:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

.field public k:Lof/a;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;Lkf/g;)V
    .locals 1

    const/16 v0, 0x8

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lkf/c;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;

    iput-object p4, p0, Lkf/c;->h:Lkf/g;

    return-void
.end method


# virtual methods
.method public abstract c(Lof/a;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;)V
.end method

.method public abstract e(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
.end method
