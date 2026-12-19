.class public final Lqe/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lqe/m;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroidx/recyclerview/widget/RecyclerView;

.field public final h:Lum/a;

.field public final i:Ljava/lang/String;

.field public final j:Landroid/graphics/Point;

.field public final k:Landroid/graphics/Point;

.field public final l:Landroid/graphics/Point;

.field public final m:Landroid/graphics/Point;

.field public n:Z

.field public o:Landroid/view/View;

.field public final p:I

.field public final q:Lqe/k;

.field public r:I

.field public s:I

.field public final t:Lsf/g;


# direct methods
.method public constructor <init>(Lie/f;Lie/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqe/p;->e:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lqe/p;->h:Lum/a;

    const-string p2, "TouchControllerImpl"

    iput-object p2, p0, Lqe/p;->i:Ljava/lang/String;

    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lqe/p;->j:Landroid/graphics/Point;

    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lqe/p;->k:Landroid/graphics/Point;

    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lqe/p;->l:Landroid/graphics/Point;

    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lqe/p;->m:Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lqe/p;->p:I

    new-instance p2, Lqe/k;

    invoke-direct {p2, p1, p0}, Lqe/k;-><init>(Lie/f;Lqe/m;)V

    iput-object p2, p0, Lqe/p;->q:Lqe/k;

    const/4 p2, 0x1

    iput p2, p0, Lqe/p;->r:I

    const/4 p2, -0x1

    iput p2, p0, Lqe/p;->s:I

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-class p2, Lre/c;

    invoke-static {p1, p2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "get(\n            recycle\u2026int::class.java\n        )"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lre/c;

    check-cast p1, Lgl/t;

    iget-object p1, p1, Lgl/t;->S0:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lsf/g;

    iput-object p1, p0, Lqe/p;->t:Lsf/g;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lqe/p;->i:Ljava/lang/String;

    return-object p0
.end method
