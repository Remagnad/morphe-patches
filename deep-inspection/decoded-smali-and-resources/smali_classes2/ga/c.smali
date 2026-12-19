.class public abstract Lga/c;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic n:I


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;

.field public final h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

.field public final i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

.field public final j:Lga/e;

.field public final k:Landroid/widget/FrameLayout;

.field public l:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public m:Lcom/honeyspace/ui/common/FastRecyclerViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;Lga/e;Landroid/widget/FrameLayout;)V
    .locals 1

    const/16 v0, 0xc

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lga/c;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;

    iput-object p4, p0, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    iput-object p5, p0, Lga/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    iput-object p6, p0, Lga/c;->j:Lga/e;

    iput-object p7, p0, Lga/c;->k:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V
.end method
