.class public final Lqe/j;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lqe/k;


# direct methods
.method public synthetic constructor <init>(Lqe/k;I)V
    .locals 0

    iput p2, p0, Lqe/j;->e:I

    iput-object p1, p0, Lqe/j;->h:Lqe/k;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lqe/j;->e:I

    iget-object p0, p0, Lqe/j;->h:Lqe/k;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "rv.context"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;->getRecentStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    :goto_0
    new-instance v0, Lf/o;

    iget v1, p0, Lqe/k;->D:I

    invoke-direct {v0, v1, p0}, Lf/o;-><init>(ILqe/k;)V

    const-string v1, "rv"

    iget-object v2, p0, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "touchController"

    iget-object p0, p0, Lqe/k;->h:Lqe/m;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v1, v0, Lf/o;->e:I

    if-eqz v1, :cond_2

    const/4 v3, 0x1

    if-eq v1, v3, :cond_1

    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    new-instance v0, Lie/q0;

    invoke-direct {v0, p0}, Lie/q0;-><init>(Lqe/m;)V

    goto :goto_2

    :cond_0
    new-instance v1, Lie/o0;

    invoke-direct {v1, v0, p0, v2}, Lie/o0;-><init>(Lf/o;Lqe/m;Landroidx/recyclerview/widget/RecyclerView;)V

    goto :goto_1

    :cond_1
    new-instance v1, Lie/p0;

    invoke-direct {v1, v0, p0}, Lie/p0;-><init>(Lf/o;Lqe/m;)V

    :goto_1
    move-object v0, v1

    goto :goto_2

    :cond_2
    new-instance v1, Lie/o0;

    invoke-direct {v1, p0, v0, v2}, Lie/o0;-><init>(Lqe/m;Lf/o;Landroidx/recyclerview/widget/RecyclerView;)V

    goto :goto_1

    :goto_2
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
