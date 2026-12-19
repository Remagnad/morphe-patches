.class public abstract Landroidx/recyclerview/widget/w0;
.super Landroidx/recyclerview/widget/k1;
.source "SourceFile"


# instance fields
.field public final e:Landroidx/recyclerview/widget/g;


# direct methods
.method public constructor <init>(Lnb/a;)V
    .locals 4

    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    new-instance v0, Landroidx/recyclerview/widget/v0;

    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/v0;-><init>(Landroidx/recyclerview/widget/w0;)V

    new-instance v1, Landroidx/recyclerview/widget/g;

    new-instance v2, Landroidx/recyclerview/widget/y0;

    invoke-direct {v2, p0}, Landroidx/recyclerview/widget/y0;-><init>(Ljava/lang/Object;)V

    new-instance v3, Landroidx/recyclerview/widget/c;

    invoke-direct {v3, p1}, Landroidx/recyclerview/widget/c;-><init>(Lnb/a;)V

    invoke-virtual {v3}, Landroidx/recyclerview/widget/c;->a()Lfe/g;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Landroidx/recyclerview/widget/g;-><init>(Landroidx/recyclerview/widget/y0;Lfe/g;)V

    iput-object v1, p0, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object p0, v1, Landroidx/recyclerview/widget/g;->d:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .locals 0

    iget-object p0, p0, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object p0, p0, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    return-object p0
.end method

.method public final b(Ljava/util/List;)V
    .locals 0

    iget-object p0, p0, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/g;->b(Ljava/util/List;)V

    return-void
.end method

.method public getItemCount()I
    .locals 0

    iget-object p0, p0, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object p0, p0, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
