.class public final Lxb/f;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

.field public final synthetic h:Z

.field public final synthetic i:I

.field public final synthetic j:I

.field public final synthetic k:I

.field public final synthetic l:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;ZIIII)V
    .locals 0

    iput-object p1, p0, Lxb/f;->e:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    iput-boolean p2, p0, Lxb/f;->h:Z

    iput p3, p0, Lxb/f;->i:I

    iput p4, p0, Lxb/f;->j:I

    iput p5, p0, Lxb/f;->k:I

    iput p6, p0, Lxb/f;->l:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 6

    iget-object v0, p0, Lxb/f;->e:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    iget-boolean v1, p0, Lxb/f;->h:Z

    iget v2, p0, Lxb/f;->i:I

    iget v3, p0, Lxb/f;->j:I

    iget v4, p0, Lxb/f;->k:I

    iget v5, p0, Lxb/f;->l:I

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->c(Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;ZIIII)V

    iget-object v0, p0, Lxb/f;->e:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->p:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->p:Ljava/util/ArrayList;

    new-instance v2, Landroid/graphics/Rect;

    iget v3, p0, Lxb/f;->k:I

    iget v4, p0, Lxb/f;->l:I

    iget v5, p0, Lxb/f;->i:I

    iget p0, p0, Lxb/f;->j:I

    invoke-direct {v2, v5, p0, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-boolean p0, v0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->q:Z

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v1, Lnm/o;->e:Lnm/o;

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemGestureExclusionRects(Ljava/util/List;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
