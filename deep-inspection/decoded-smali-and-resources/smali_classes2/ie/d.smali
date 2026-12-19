.class public final Lie/d;
.super Landroidx/recyclerview/widget/c2;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lie/f;

.field public final synthetic b:Lum/a;


# direct methods
.method public constructor <init>(Lie/f;Lum/a;)V
    .locals 0

    iput-object p1, p0, Lie/d;->a:Lie/f;

    iput-object p2, p0, Lie/d;->b:Lum/a;

    invoke-direct {p0}, Landroidx/recyclerview/widget/c2;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 1

    const-string v0, "recyclerView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    iget-object p1, p0, Lie/d;->a:Lie/f;

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->removeOnScrollListener(Landroidx/recyclerview/widget/c2;)V

    iget-object p0, p0, Lie/d;->b:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method
