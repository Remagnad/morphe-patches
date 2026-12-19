.class public abstract Lec/e;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# instance fields
.field public final e:Landroid/widget/LinearLayout;

.field public final h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/MoreTaskRecyclerView;

.field public i:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/LinearLayout;Lcom/honeyspace/ui/honeypots/hotseat/presentation/MoreTaskRecyclerView;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Lec/e;->e:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lec/e;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/MoreTaskRecyclerView;

    return-void
.end method
