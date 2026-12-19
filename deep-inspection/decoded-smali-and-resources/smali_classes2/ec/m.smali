.class public abstract Lec/m;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroid/widget/ImageView;

.field public final h:Lcom/honeyspace/ui/common/NoScrollRecyclerView;

.field public final i:Landroid/widget/LinearLayout;

.field public j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/ImageView;Lcom/honeyspace/ui/common/NoScrollRecyclerView;Landroid/widget/LinearLayout;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lec/m;->e:Landroid/widget/ImageView;

    iput-object p4, p0, Lec/m;->h:Lcom/honeyspace/ui/common/NoScrollRecyclerView;

    iput-object p5, p0, Lec/m;->i:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public abstract c(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;)V
.end method
