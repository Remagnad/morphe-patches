.class public final Landroidx/recyclerview/widget/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Ljava/util/List;

.field public final synthetic h:Ljava/util/List;

.field public final synthetic i:I

.field public final synthetic j:Ljava/lang/Runnable;

.field public final synthetic k:Landroidx/recyclerview/widget/g;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/g;Ljava/util/List;Ljava/util/List;I)V
    .locals 0

    iput-object p1, p0, Landroidx/recyclerview/widget/e;->k:Landroidx/recyclerview/widget/g;

    iput-object p2, p0, Landroidx/recyclerview/widget/e;->e:Ljava/util/List;

    iput-object p3, p0, Landroidx/recyclerview/widget/e;->h:Ljava/util/List;

    iput p4, p0, Landroidx/recyclerview/widget/e;->i:I

    const/4 p1, 0x0

    iput-object p1, p0, Landroidx/recyclerview/widget/e;->j:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    new-instance v0, Landroidx/recyclerview/widget/d;

    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/d;-><init>(Landroidx/recyclerview/widget/e;)V

    invoke-static {v0}, Lk9/a;->g(Lzn/a;)Landroidx/recyclerview/widget/t;

    move-result-object v0

    iget-object v1, p0, Landroidx/recyclerview/widget/e;->k:Landroidx/recyclerview/widget/g;

    iget-object v1, v1, Landroidx/recyclerview/widget/g;->c:Ljava/util/concurrent/Executor;

    new-instance v2, Landroid/support/v4/media/j;

    const/4 v3, 0x5

    invoke-direct {v2, v3, p0, v0}, Landroid/support/v4/media/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
