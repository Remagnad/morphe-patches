.class public final Lf/a1;
.super Ly0/l1;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lf/c1;


# direct methods
.method public synthetic constructor <init>(Lf/c1;I)V
    .locals 0

    iput p2, p0, Lf/a1;->a:I

    iput-object p1, p0, Lf/a1;->b:Lf/c1;

    invoke-direct {p0}, Ly0/l1;-><init>()V

    return-void
.end method


# virtual methods
.method public final c()V
    .locals 3

    iget v0, p0, Lf/a1;->a:I

    const/4 v1, 0x0

    iget-object p0, p0, Lf/a1;->b:Lf/c1;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-boolean v0, p0, Lf/c1;->o:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lf/c1;->g:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V

    iget-object v0, p0, Lf/c1;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V

    :cond_0
    iget-object v0, p0, Lf/c1;->d:Landroidx/appcompat/widget/ActionBarContainer;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/ActionBarContainer;->setVisibility(I)V

    iget-object v0, p0, Lf/c1;->d:Landroidx/appcompat/widget/ActionBarContainer;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/ActionBarContainer;->setTransitioning(Z)V

    iput-object v1, p0, Lf/c1;->s:Lj/m;

    iget-object v0, p0, Lf/c1;->k:Lj/b;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lf/c1;->j:Lf/b1;

    invoke-interface {v0, v2}, Lj/b;->a(Lj/c;)V

    iput-object v1, p0, Lf/c1;->j:Lf/b1;

    iput-object v1, p0, Lf/c1;->k:Lj/b;

    :cond_1
    iget-object p0, p0, Lf/c1;->c:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    if-eqz p0, :cond_2

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p0}, Ly0/o0;->c(Landroid/view/View;)V

    :cond_2
    return-void

    :goto_0
    iput-object v1, p0, Lf/c1;->s:Lj/m;

    iget-object p0, p0, Lf/c1;->d:Landroidx/appcompat/widget/ActionBarContainer;

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
