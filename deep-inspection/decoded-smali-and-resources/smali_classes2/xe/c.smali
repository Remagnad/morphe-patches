.class public abstract Lxe/c;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic m:I


# instance fields
.field public final e:Landroid/widget/LinearLayout;

.field public final h:Landroid/widget/LinearLayout;

.field public final i:Landroidx/recyclerview/widget/RecyclerView;

.field public final j:Landroid/widget/FrameLayout;

.field public k:Laf/a;

.field public l:Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/FrameLayout;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lxe/c;->e:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lxe/c;->h:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lxe/c;->i:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p6, p0, Lxe/c;->j:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Laf/a;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;)V
.end method
