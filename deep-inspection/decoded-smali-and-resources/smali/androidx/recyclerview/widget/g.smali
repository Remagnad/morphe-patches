.class public final Landroidx/recyclerview/widget/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final h:Landroidx/recyclerview/widget/f;


# instance fields
.field public final a:Landroidx/recyclerview/widget/x0;

.field public final b:Lfe/g;

.field public final c:Ljava/util/concurrent/Executor;

.field public final d:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public e:Ljava/util/List;

.field public f:Ljava/util/List;

.field public g:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/recyclerview/widget/f;

    invoke-direct {v0}, Landroidx/recyclerview/widget/f;-><init>()V

    sput-object v0, Landroidx/recyclerview/widget/g;->h:Landroidx/recyclerview/widget/f;

    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/k1;Lnb/a;)V
    .locals 1

    .line 1
    new-instance v0, Landroidx/recyclerview/widget/y0;

    invoke-direct {v0, p1}, Landroidx/recyclerview/widget/y0;-><init>(Ljava/lang/Object;)V

    new-instance p1, Landroidx/recyclerview/widget/c;

    invoke-direct {p1, p2}, Landroidx/recyclerview/widget/c;-><init>(Lnb/a;)V

    .line 2
    invoke-virtual {p1}, Landroidx/recyclerview/widget/c;->a()Lfe/g;

    move-result-object p1

    .line 3
    invoke-direct {p0, v0, p1}, Landroidx/recyclerview/widget/g;-><init>(Landroidx/recyclerview/widget/y0;Lfe/g;)V

    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/y0;Lfe/g;)V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/g;->d:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 6
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    .line 7
    iput-object p1, p0, Landroidx/recyclerview/widget/g;->a:Landroidx/recyclerview/widget/x0;

    .line 8
    iput-object p2, p0, Landroidx/recyclerview/widget/g;->b:Lfe/g;

    .line 9
    iget-object p1, p2, Lfe/g;->h:Ljava/lang/Object;

    .line 10
    check-cast p1, Ljava/util/concurrent/Executor;

    if-eqz p1, :cond_0

    .line 11
    iput-object p1, p0, Landroidx/recyclerview/widget/g;->c:Ljava/util/concurrent/Executor;

    goto :goto_0

    .line 12
    :cond_0
    sget-object p1, Landroidx/recyclerview/widget/g;->h:Landroidx/recyclerview/widget/f;

    iput-object p1, p0, Landroidx/recyclerview/widget/g;->c:Ljava/util/concurrent/Executor;

    :goto_0
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Runnable;)V
    .locals 1

    iget-object p0, p0, Landroidx/recyclerview/widget/g;->d:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/v0;

    iget-object v0, v0, Landroidx/recyclerview/widget/v0;->a:Landroidx/recyclerview/widget/w0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method

.method public final b(Ljava/util/List;)V
    .locals 5

    iget v0, p0, Landroidx/recyclerview/widget/g;->g:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroidx/recyclerview/widget/g;->g:I

    iget-object v1, p0, Landroidx/recyclerview/widget/g;->e:Ljava/util/List;

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v4, p0, Landroidx/recyclerview/widget/g;->a:Landroidx/recyclerview/widget/x0;

    if-nez p1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    iput-object v2, p0, Landroidx/recyclerview/widget/g;->e:Ljava/util/List;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    invoke-interface {v4, v3, p1}, Landroidx/recyclerview/widget/x0;->n(II)V

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/g;->a(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    if-nez v1, :cond_2

    iput-object p1, p0, Landroidx/recyclerview/widget/g;->e:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {v4, v3, p1}, Landroidx/recyclerview/widget/x0;->i(II)V

    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/g;->a(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_2
    iget-object v2, p0, Landroidx/recyclerview/widget/g;->b:Lfe/g;

    iget-object v2, v2, Lfe/g;->i:Ljava/lang/Object;

    check-cast v2, Ljava/util/concurrent/Executor;

    new-instance v3, Landroidx/recyclerview/widget/e;

    invoke-direct {v3, p0, v1, p1, v0}, Landroidx/recyclerview/widget/e;-><init>(Landroidx/recyclerview/widget/g;Ljava/util/List;Ljava/util/List;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method
