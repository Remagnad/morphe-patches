.class public final Lzk/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static k:I = 0x22

.field public static l:I = 0x3c

.field public static m:I = 0x1a

.field public static n:I = 0x28


# instance fields
.field public a:I

.field public b:I

.field public c:Lw0/h;

.field public final d:Landroid/content/Context;

.field public final e:Landroid/view/GestureDetector;

.field public final f:Lzk/f;

.field public g:Lzk/c;

.field public h:Z

.field public i:Z

.field public j:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lzk/f;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x226

    iput v0, p0, Lzk/g;->a:I

    const/4 v0, 0x0

    iput v0, p0, Lzk/g;->b:I

    new-instance v1, Lzk/d;

    invoke-direct {v1, p0}, Lzk/d;-><init>(Lzk/g;)V

    iput-object v1, p0, Lzk/g;->c:Lw0/h;

    new-instance v1, Lzk/c;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lzk/c;-><init>(Lzk/g;Ljava/lang/Object;)V

    iput-object v1, p0, Lzk/g;->g:Lzk/c;

    new-instance v1, Lzk/a;

    invoke-direct {v1, p0}, Lzk/a;-><init>(Lzk/g;)V

    iput-boolean v0, p0, Lzk/g;->i:Z

    iput-object p2, p0, Lzk/g;->f:Lzk/f;

    iput-object p1, p0, Lzk/g;->d:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-static {p1}, Lhk/j;->c(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lzk/g;->a:I

    const v0, 0x7f070210

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    const v0, 0x7f070212

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lzk/g;->k:I

    const v0, 0x7f070214

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lzk/g;->m:I

    const v0, 0x7f070213

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lzk/g;->l:I

    const v0, 0x7f070215

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    sput p2, Lzk/g;->n:I

    new-instance p2, Landroid/view/GestureDetector;

    invoke-direct {p2, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p2, p0, Lzk/g;->e:Landroid/view/GestureDetector;

    return-void
.end method

.method public static bridge synthetic a(Lzk/g;)Z
    .locals 0

    iget-boolean p0, p0, Lzk/g;->h:Z

    return p0
.end method

.method public static bridge synthetic b(Lzk/g;)I
    .locals 0

    iget p0, p0, Lzk/g;->b:I

    return p0
.end method

.method public static bridge synthetic c(Lzk/g;)Lzk/f;
    .locals 0

    iget-object p0, p0, Lzk/g;->f:Lzk/f;

    return-object p0
.end method

.method public static bridge synthetic d(Lzk/g;)Lzk/b;
    .locals 0

    iget-object p0, p0, Lzk/g;->g:Lzk/c;

    return-object p0
.end method

.method public static bridge synthetic e(Lzk/g;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lzk/g;->b:I

    return-void
.end method

.method public static f(Lzk/g;ZF)Z
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    cmpg-float p0, p2, p0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    xor-int/2addr p0, p1

    return p0
.end method

.method public static g(Lzk/g;F)Z
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    cmpl-float p0, p1, p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
