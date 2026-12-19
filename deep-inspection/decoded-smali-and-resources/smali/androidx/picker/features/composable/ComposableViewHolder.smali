.class public abstract Landroidx/picker/features/composable/ComposableViewHolder;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final frameView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    const-string v0, "frameView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/picker/features/composable/ComposableViewHolder;->frameView:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public bindAdapter(Lt1/c;)V
    .locals 0

    const-string p0, "adapter"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public abstract bindData(Lp2/h;)V
.end method

.method public final getFrameView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Landroidx/picker/features/composable/ComposableViewHolder;->frameView:Landroid/view/View;

    return-object p0
.end method

.method public onBind(Landroid/view/View;)V
    .locals 0

    const-string p0, "itemView"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onViewRecycled(Landroid/view/View;)V
    .locals 0

    const-string p0, "itemView"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
