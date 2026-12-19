.class public abstract Lmj/a;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroid/widget/RelativeLayout;

.field public final h:Landroid/widget/FrameLayout;

.field public final i:Landroidx/recyclerview/widget/RecyclerView;

.field public final j:Landroid/widget/TextView;

.field public final k:Landroid/widget/ProgressBar;

.field public l:Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/RelativeLayout;Landroid/widget/FrameLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/ProgressBar;)V
    .locals 1

    const/4 v0, 0x3

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lmj/a;->e:Landroid/widget/RelativeLayout;

    iput-object p4, p0, Lmj/a;->h:Landroid/widget/FrameLayout;

    iput-object p5, p0, Lmj/a;->i:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p6, p0, Lmj/a;->j:Landroid/widget/TextView;

    iput-object p7, p0, Lmj/a;->k:Landroid/widget/ProgressBar;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;)V
.end method
