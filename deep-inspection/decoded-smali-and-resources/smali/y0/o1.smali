.class public abstract Ly0/o1;
.super Ly0/q1;
.source "SourceFile"


# instance fields
.field public final a:Landroid/view/WindowInsets$Builder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ly0/q1;-><init>()V

    .line 2
    new-instance v0, Landroid/view/WindowInsets$Builder;

    invoke-direct {v0}, Landroid/view/WindowInsets$Builder;-><init>()V

    iput-object v0, p0, Ly0/o1;->a:Landroid/view/WindowInsets$Builder;

    return-void
.end method

.method public constructor <init>(Ly0/y1;)V
    .locals 1

    .line 3
    invoke-direct {p0, p1}, Ly0/q1;-><init>(Ly0/y1;)V

    .line 4
    invoke-virtual {p1}, Ly0/y1;->e()Landroid/view/WindowInsets;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 5
    new-instance v0, Landroid/view/WindowInsets$Builder;

    invoke-direct {v0, p1}, Landroid/view/WindowInsets$Builder;-><init>(Landroid/view/WindowInsets;)V

    goto :goto_0

    .line 6
    :cond_0
    new-instance v0, Landroid/view/WindowInsets$Builder;

    invoke-direct {v0}, Landroid/view/WindowInsets$Builder;-><init>()V

    :goto_0
    iput-object v0, p0, Ly0/o1;->a:Landroid/view/WindowInsets$Builder;

    return-void
.end method


# virtual methods
.method public b()Ly0/y1;
    .locals 2

    invoke-virtual {p0}, Ly0/q1;->a()V

    iget-object p0, p0, Ly0/o1;->a:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p0}, Landroid/view/WindowInsets$Builder;->build()Landroid/view/WindowInsets;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ly0/y1;->f(Landroid/view/View;Landroid/view/WindowInsets;)Ly0/y1;

    move-result-object p0

    iget-object v1, p0, Ly0/y1;->a:Ly0/w1;

    invoke-virtual {v1, v0}, Ly0/w1;->l([Lr0/c;)V

    return-object p0
.end method

.method public c(Lr0/c;)V
    .locals 0

    iget-object p0, p0, Ly0/o1;->a:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, Lr0/c;->c()Landroid/graphics/Insets;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/WindowInsets$Builder;->setStableInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

    return-void
.end method

.method public d(Lr0/c;)V
    .locals 0

    iget-object p0, p0, Ly0/o1;->a:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, Lr0/c;->c()Landroid/graphics/Insets;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/WindowInsets$Builder;->setSystemWindowInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

    return-void
.end method
