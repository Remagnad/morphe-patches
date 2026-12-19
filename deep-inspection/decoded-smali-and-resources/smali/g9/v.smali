.class public final Lg9/v;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/os/CancellationSignal;

.field public final c:Lkotlinx/coroutines/CoroutineScope;

.field public final d:Lg9/a;

.field public final e:Lmm/j;

.field public final f:Lmm/j;

.field public final g:Lmm/j;

.field public final h:Lmm/j;

.field public final i:Lmm/j;

.field public final j:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/CancellationSignal;Lkotlinx/coroutines/CoroutineScope;Lg9/a;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cancellationSignal"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "searchScope"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg9/v;->a:Landroid/content/Context;

    iput-object p2, p0, Lg9/v;->b:Landroid/os/CancellationSignal;

    iput-object p3, p0, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lg9/v;->d:Lg9/a;

    new-instance p1, Lg9/u;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lg9/u;-><init>(Lg9/v;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lg9/v;->e:Lmm/j;

    new-instance p1, Lg9/u;

    const/4 p2, 0x5

    invoke-direct {p1, p0, p2}, Lg9/u;-><init>(Lg9/v;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lg9/v;->f:Lmm/j;

    new-instance p1, Lg9/u;

    const/4 p2, 0x4

    invoke-direct {p1, p0, p2}, Lg9/u;-><init>(Lg9/v;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lg9/v;->g:Lmm/j;

    new-instance p1, Lg9/u;

    const/4 p2, 0x3

    invoke-direct {p1, p0, p2}, Lg9/u;-><init>(Lg9/v;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lg9/v;->h:Lmm/j;

    new-instance p1, Lg9/u;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lg9/u;-><init>(Lg9/v;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lg9/v;->i:Lmm/j;

    new-instance p1, Lg9/u;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Lg9/u;-><init>(Lg9/v;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lg9/v;->j:Lmm/j;

    return-void
.end method

.method public static final a(Lg9/v;)Z
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p0, "ro.build.characteristics"

    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "get(\"ro.build.characteristics\")"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tablet"

    invoke-static {p0, v0}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final b()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lg9/v;->a:Landroid/content/Context;

    return-object p0
.end method

.method public final c()Landroid/content/res/Resources;
    .locals 1

    iget-object p0, p0, Lg9/v;->f:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-resources>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/content/res/Resources;

    return-object p0
.end method

.method public final d()Z
    .locals 0

    iget-object p0, p0, Lg9/v;->e:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final e()Z
    .locals 0

    iget-object p0, p0, Lg9/v;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
