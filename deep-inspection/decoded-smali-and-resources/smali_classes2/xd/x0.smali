.class public final Lxd/x0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/honeyspace/ui/common/util/TaskbarUtil;

.field public c:F

.field public final d:Z

.field public final e:Ljava/util/PriorityQueue;

.field public final f:Ljava/util/PriorityQueue;

.field public g:Landroid/widget/FrameLayout;

.field public h:Landroid/widget/FrameLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxd/x0;->a:Landroid/content/Context;

    iput-object p2, p0, Lxd/x0;->b:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    new-instance p1, Lv0/a;

    const/4 p2, 0x2

    invoke-direct {p1, p2}, Lv0/a;-><init>(I)V

    sget p2, Landroid/os/Build$VERSION;->SEM_PLATFORM_INT:I

    const v0, 0x24a54

    if-lt p2, v0, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p0, Lxd/x0;->d:Z

    new-instance p2, Ljava/util/PriorityQueue;

    invoke-direct {p2, p1}, Ljava/util/PriorityQueue;-><init>(Ljava/util/Comparator;)V

    iput-object p2, p0, Lxd/x0;->e:Ljava/util/PriorityQueue;

    new-instance p2, Ljava/util/PriorityQueue;

    invoke-direct {p2, p1}, Ljava/util/PriorityQueue;-><init>(Ljava/util/Comparator;)V

    iput-object p2, p0, Lxd/x0;->f:Ljava/util/PriorityQueue;

    invoke-virtual {p0}, Lxd/x0;->b()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)V
    .locals 4

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lxd/x0;->a:Landroid/content/Context;

    const v1, 0x7f06032a

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v1

    const v2, 0x7f060329

    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v0

    sget-object v2, Ls3/c;->a:Ls3/c;

    iget v3, p0, Lxd/x0;->c:F

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v3, v1, v0}, Ls3/c;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move-object v1, p1

    check-cast v1, Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setColorFilter(I)V

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;

    if-eqz v0, :cond_0

    iget p0, p0, Lxd/x0;->c:F

    invoke-virtual {v0, p0}, Lcom/android/systemui/navigationbar/buttons/KeyButtonRipple;->setDarkIntensity(F)V

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    :cond_1
    return-void
.end method

.method public final b()V
    .locals 1

    iget-object v0, p0, Lxd/x0;->e:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->clear()V

    iget-object p0, p0, Lxd/x0;->f:Ljava/util/PriorityQueue;

    invoke-virtual {p0}, Ljava/util/PriorityQueue;->clear()V

    return-void
.end method

.method public final c(I)Ltd/f;
    .locals 1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lxd/x0;->f:Ljava/util/PriorityQueue;

    invoke-virtual {p0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ltd/f;

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lxd/x0;->e:Ljava/util/PriorityQueue;

    invoke-virtual {p0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ltd/f;

    :goto_0
    return-object p0
.end method

.method public final d()Z
    .locals 4

    iget-object v0, p0, Lxd/x0;->e:Ljava/util/PriorityQueue;

    invoke-virtual {v0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltd/f;

    const-string v1, "honeyboard"

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    iget-object v0, v0, Ltd/f;->b:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-static {v0, v1, v3}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_1

    :cond_1
    move v0, v3

    :goto_1
    if-nez v0, :cond_4

    iget-object p0, p0, Lxd/x0;->f:Ljava/util/PriorityQueue;

    invoke-virtual {p0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ltd/f;

    if-eqz p0, :cond_3

    iget-object p0, p0, Ltd/f;->b:Ljava/lang/String;

    if-eqz p0, :cond_2

    invoke-static {p0, v1, v3}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_2

    :cond_3
    move p0, v3

    :goto_2
    if-eqz p0, :cond_5

    :cond_4
    const/4 v3, 0x1

    :cond_5
    return v3
.end method

.method public final e(ILjava/lang/String;)V
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    const-string v2, "honeyboard"

    invoke-static {p2, v2, v1}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-ne v2, v0, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    iget-object v3, p0, Lxd/x0;->f:Ljava/util/PriorityQueue;

    iget-object p0, p0, Lxd/x0;->e:Ljava/util/PriorityQueue;

    const/4 v4, 0x0

    if-eqz v2, :cond_5

    invoke-virtual {p0}, Ljava/util/PriorityQueue;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ltd/f;

    iget-object v6, v6, Ltd/f;->b:Ljava/lang/String;

    invoke-static {p2, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    :cond_2
    move-object v5, v4

    :goto_1
    invoke-virtual {p0, v5}, Ljava/util/PriorityQueue;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Ljava/util/PriorityQueue;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ltd/f;

    iget-object v6, v6, Ltd/f;->b:Ljava/lang/String;

    invoke-static {p2, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_2

    :cond_4
    move-object v5, v4

    :goto_2
    invoke-virtual {v3, v5}, Ljava/util/PriorityQueue;->remove(Ljava/lang/Object;)Z

    :cond_5
    if-eqz p1, :cond_9

    if-eq p1, v0, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {v3}, Ljava/util/PriorityQueue;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Ltd/f;

    iget-object v0, v0, Ltd/f;->b:Ljava/lang/String;

    invoke-static {p2, v0, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7

    move-object v4, p1

    :cond_8
    invoke-virtual {v3, v4}, Ljava/util/PriorityQueue;->remove(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_9
    invoke-virtual {p0}, Ljava/util/PriorityQueue;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ltd/f;

    iget-object v2, v2, Ltd/f;->b:Ljava/lang/String;

    invoke-static {p2, v2, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_a

    move-object v4, v0

    :cond_b
    invoke-virtual {p0, v4}, Ljava/util/PriorityQueue;->remove(Ljava/lang/Object;)Z

    :goto_3
    return-void
.end method
