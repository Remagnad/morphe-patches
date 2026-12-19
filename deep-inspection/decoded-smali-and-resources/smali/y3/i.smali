.class public final Ly3/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ly3/j;


# instance fields
.field public final a:Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;

.field public final b:Ly3/e;

.field public final c:Lf/u0;


# direct methods
.method public constructor <init>(Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;Ly3/e;Lf/u0;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly3/i;->a:Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;

    iput-object p2, p0, Ly3/i;->b:Ly3/e;

    iput-object p3, p0, Ly3/i;->c:Lf/u0;

    return-void
.end method

.method public static final synthetic a(Ly3/i;)Ly3/e;
    .locals 0

    iget-object p0, p0, Ly3/i;->b:Ly3/e;

    return-object p0
.end method


# virtual methods
.method public final b(Landroid/app/Activity;)Z
    .locals 1

    const-string v0, "activity"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ly3/i;->a:Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;

    invoke-interface {p0, p1}, Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;->isActivityEmbedded(Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method public final c(Ly3/l;)V
    .locals 3

    invoke-static {}, Lx3/b;->a()I

    move-result v0

    iget-object v1, p0, Ly3/i;->a:Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;

    const/4 v2, 0x2

    if-ge v0, v2, :cond_0

    const-class v0, Ljava/util/List;

    invoke-static {v0}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v0

    new-instance v2, Ly3/h;

    invoke-direct {v2, p1, p0}, Ly3/h;-><init>(Ly3/l;Ly3/i;)V

    iget-object p0, p0, Ly3/i;->c:Lf/u0;

    invoke-virtual {p0, v1, v0, v2}, Lf/u0;->s(Ljava/lang/Object;Lkotlin/jvm/internal/e;Ly3/h;)V

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/picker/widget/g;

    invoke-direct {v0, v2, p1, p0}, Landroidx/picker/widget/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v0}, Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;->setSplitInfoCallback(Landroidx/window/extensions/core/util/function/Consumer;)V

    :goto_0
    return-void
.end method
