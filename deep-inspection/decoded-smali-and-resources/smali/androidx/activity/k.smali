.class public abstract Landroidx/activity/k;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Z

.field public final b:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public c:Lx0/a;


# direct methods
.method public constructor <init>(Z)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Landroidx/activity/k;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    iput-boolean p1, p0, Landroidx/activity/k;->a:Z

    return-void
.end method


# virtual methods
.method public abstract a()V
.end method

.method public final b(Z)V
    .locals 0

    iput-boolean p1, p0, Landroidx/activity/k;->a:Z

    iget-object p0, p0, Landroidx/activity/k;->c:Lx0/a;

    if-eqz p0, :cond_0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lx0/a;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
