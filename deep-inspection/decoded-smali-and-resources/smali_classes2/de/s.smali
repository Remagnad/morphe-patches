.class public abstract Lde/s;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic p:I


# instance fields
.field public final e:Lde/c;

.field public final h:Landroid/view/View;

.field public final i:Landroid/widget/TextView;

.field public final j:Landroidx/databinding/ViewStubProxy;

.field public final k:Landroid/view/View;

.field public final l:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

.field public m:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

.field public n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public o:Lee/b;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lde/c;Landroid/view/View;Landroid/widget/TextView;Landroidx/databinding/ViewStubProxy;Landroid/view/View;Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lde/s;->e:Lde/c;

    iput-object p4, p0, Lde/s;->h:Landroid/view/View;

    iput-object p5, p0, Lde/s;->i:Landroid/widget/TextView;

    iput-object p6, p0, Lde/s;->j:Landroidx/databinding/ViewStubProxy;

    iput-object p7, p0, Lde/s;->k:Landroid/view/View;

    iput-object p8, p0, Lde/s;->l:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    return-void
.end method


# virtual methods
.method public abstract c(Lee/b;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V
.end method

.method public abstract e(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;)V
.end method
