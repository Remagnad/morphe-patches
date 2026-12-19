.class public abstract Lkf/e;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroid/widget/TextView;

.field public final h:Landroid/widget/TextView;

.field public final i:Landroid/view/View;

.field public final j:Landroidx/appcompat/widget/AppCompatRadioButton;

.field public final k:Landroid/widget/Button;

.field public l:Lcom/honeyspace/ui/common/minusonepage/ResourceData;

.field public m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Landroidx/appcompat/widget/AppCompatRadioButton;Landroid/widget/Button;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lkf/e;->e:Landroid/widget/TextView;

    iput-object p4, p0, Lkf/e;->h:Landroid/widget/TextView;

    iput-object p5, p0, Lkf/e;->i:Landroid/view/View;

    iput-object p6, p0, Lkf/e;->j:Landroidx/appcompat/widget/AppCompatRadioButton;

    iput-object p7, p0, Lkf/e;->k:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
.end method
