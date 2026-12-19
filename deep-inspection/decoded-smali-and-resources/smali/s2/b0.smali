.class public final Ls2/b0;
.super Landroidx/recyclerview/widget/v2;
.source "SourceFile"


# instance fields
.field public final i:Landroidx/recyclerview/widget/RecyclerView;

.field public final j:Landroidx/recyclerview/widget/u2;

.field public final k:Ls2/a0;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 2

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/v2;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    iget-object v0, p0, Landroidx/recyclerview/widget/v2;->h:Landroidx/recyclerview/widget/u2;

    iput-object v0, p0, Ls2/b0;->j:Landroidx/recyclerview/widget/u2;

    new-instance v0, Ls2/a0;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Ls2/a0;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Ls2/b0;->k:Ls2/a0;

    iput-object p1, p0, Ls2/b0;->i:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method


# virtual methods
.method public final a()Ly0/c;
    .locals 0

    iget-object p0, p0, Ls2/b0;->k:Ls2/a0;

    return-object p0
.end method
