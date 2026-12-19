.class public abstract Ly0/s1;
.super Ly0/r1;
.source "SourceFile"


# instance fields
.field public e:Lr0/c;


# direct methods
.method public constructor <init>(Ly0/y1;Landroid/view/WindowInsets;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ly0/r1;-><init>(Ly0/y1;Landroid/view/WindowInsets;)V

    const/4 p1, 0x0

    iput-object p1, p0, Ly0/s1;->e:Lr0/c;

    return-void
.end method


# virtual methods
.method public b()Ly0/y1;
    .locals 1

    iget-object p0, p0, Ly0/r1;->c:Landroid/view/WindowInsets;

    invoke-virtual {p0}, Landroid/view/WindowInsets;->consumeStableInsets()Landroid/view/WindowInsets;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ly0/y1;->f(Landroid/view/View;Landroid/view/WindowInsets;)Ly0/y1;

    move-result-object p0

    return-object p0
.end method

.method public c()Ly0/y1;
    .locals 1

    iget-object p0, p0, Ly0/r1;->c:Landroid/view/WindowInsets;

    invoke-virtual {p0}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ly0/y1;->f(Landroid/view/View;Landroid/view/WindowInsets;)Ly0/y1;

    move-result-object p0

    return-object p0
.end method

.method public final g()Lr0/c;
    .locals 4

    iget-object v0, p0, Ly0/s1;->e:Lr0/c;

    if-nez v0, :cond_0

    iget-object v0, p0, Ly0/r1;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetLeft()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetTop()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetRight()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetBottom()I

    move-result v0

    invoke-static {v1, v2, v3, v0}, Lr0/c;->a(IIII)Lr0/c;

    move-result-object v0

    iput-object v0, p0, Ly0/s1;->e:Lr0/c;

    :cond_0
    iget-object p0, p0, Ly0/s1;->e:Lr0/c;

    return-object p0
.end method

.method public j()Z
    .locals 0

    iget-object p0, p0, Ly0/r1;->c:Landroid/view/WindowInsets;

    invoke-virtual {p0}, Landroid/view/WindowInsets;->isConsumed()Z

    move-result p0

    return p0
.end method
