.class public final Ly0/v1;
.super Ly0/u1;
.source "SourceFile"


# static fields
.field public static final f:Ly0/y1;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    sget-object v0, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ly0/y1;->f(Landroid/view/View;Landroid/view/WindowInsets;)Ly0/y1;

    move-result-object v0

    sput-object v0, Ly0/v1;->f:Ly0/y1;

    return-void
.end method

.method public constructor <init>(Ly0/y1;Landroid/view/WindowInsets;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ly0/u1;-><init>(Ly0/y1;Landroid/view/WindowInsets;)V

    return-void
.end method


# virtual methods
.method public final d(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public f(I)Lr0/c;
    .locals 0

    iget-object p0, p0, Ly0/r1;->c:Landroid/view/WindowInsets;

    invoke-static {p1}, Ly0/x1;->a(I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    invoke-static {p0}, Lr0/c;->b(Landroid/graphics/Insets;)Lr0/c;

    move-result-object p0

    return-object p0
.end method
