.class public abstract Lok/c;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic k:I


# instance fields
.field public final e:Landroid/widget/LinearLayout;

.field public final h:Landroid/widget/FrameLayout;

.field public final i:Landroidx/recyclerview/widget/RecyclerView;

.field public j:Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lok/c;->e:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lok/c;->h:Landroid/widget/FrameLayout;

    iput-object p5, p0, Lok/c;->i:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;)V
.end method
