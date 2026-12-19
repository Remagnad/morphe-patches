.class public final Lie/b;
.super Landroidx/recyclerview/widget/c2;
.source "SourceFile"


# instance fields
.field public final a:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Landroidx/recyclerview/widget/c2;-><init>()V

    iput p1, p0, Lie/b;->a:I

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 1

    const-string v0, "recyclerView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->removeOnScrollListener(Landroidx/recyclerview/widget/c2;)V

    check-cast p1, Lie/f;

    iget p0, p0, Lie/b;->a:I

    invoke-virtual {p1, p0}, Lie/f;->l(I)Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p1, p0}, Lie/f;->p(Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    :cond_0
    return-void
.end method
