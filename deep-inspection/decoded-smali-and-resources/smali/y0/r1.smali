.class public abstract Ly0/r1;
.super Ly0/w1;
.source "SourceFile"


# instance fields
.field public final c:Landroid/view/WindowInsets;

.field public d:Lr0/c;


# direct methods
.method public constructor <init>(Ly0/y1;Landroid/view/WindowInsets;)V
    .locals 0

    invoke-direct {p0, p1}, Ly0/w1;-><init>(Ly0/y1;)V

    const/4 p1, 0x0

    iput-object p1, p0, Ly0/r1;->d:Lr0/c;

    iput-object p2, p0, Ly0/r1;->c:Landroid/view/WindowInsets;

    return-void
.end method


# virtual methods
.method public final h()Lr0/c;
    .locals 4

    iget-object v0, p0, Ly0/r1;->d:Lr0/c;

    if-nez v0, :cond_0

    iget-object v0, p0, Ly0/r1;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    invoke-static {v1, v2, v3, v0}, Lr0/c;->a(IIII)Lr0/c;

    move-result-object v0

    iput-object v0, p0, Ly0/r1;->d:Lr0/c;

    :cond_0
    iget-object p0, p0, Ly0/r1;->d:Lr0/c;

    return-object p0
.end method

.method public k()Z
    .locals 0

    iget-object p0, p0, Ly0/r1;->c:Landroid/view/WindowInsets;

    invoke-virtual {p0}, Landroid/view/WindowInsets;->isRound()Z

    move-result p0

    return p0
.end method

.method public l([Lr0/c;)V
    .locals 0

    return-void
.end method

.method public m(Ly0/y1;)V
    .locals 0

    return-void
.end method
