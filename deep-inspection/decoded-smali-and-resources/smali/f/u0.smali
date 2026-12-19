.class public final Lf/u0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lk/j;
.implements Landroidx/appcompat/widget/z1;
.implements Lk/y;
.implements Landroidx/recyclerview/widget/x0;
.implements Landroidx/appcompat/widget/u3;
.implements Lz0/u;
.implements Lg4/e;
.implements Ly0/x;
.implements Lk6/a;
.implements Lr6/h;


# instance fields
.field public final synthetic e:I

.field public final h:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    iput p1, p0, Lf/u0;->e:I

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    const/16 v0, 0x14

    if-eq p1, v0, :cond_0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Lf/u0;->h:Ljava/lang/Object;

    return-void

    .line 9
    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lf/u0;->h:Ljava/lang/Object;

    return-void

    .line 11
    :cond_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x2

    new-array p1, p1, [I

    .line 12
    fill-array-data p1, :array_0

    iput-object p1, p0, Lf/u0;->h:Ljava/lang/Object;

    return-void

    nop

    :array_0
    .array-data 4
        0x7f080065
        0x7f080068
    .end array-data
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lf/u0;->e:I

    iput-object p2, p0, Lf/u0;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/recyclerview/widget/m0;)V
    .locals 1

    const/16 v0, 0xc

    iput v0, p0, Lf/u0;->e:I

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lj4/c;

    invoke-direct {v0, p1, p2}, Lj4/c;-><init>(Landroid/content/Context;Landroidx/recyclerview/widget/m0;)V

    iput-object v0, p0, Lf/u0;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/recyclerview/widget/m0;I)V
    .locals 0

    const/16 p3, 0xc

    iput p3, p0, Lf/u0;->e:I

    .line 16
    invoke-direct {p0, p1, p2}, Lf/u0;-><init>(Landroid/content/Context;Landroidx/recyclerview/widget/m0;)V

    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;)V
    .locals 1

    const/16 v0, 0x11

    iput v0, p0, Lf/u0;->e:I

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 14
    new-instance v0, Ll1/i;

    invoke-direct {v0, p1}, Ll1/i;-><init>(Landroid/widget/TextView;)V

    iput-object v0, p0, Lf/u0;->h:Ljava/lang/Object;

    return-void

    .line 15
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "textView cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public synthetic constructor <init>(Lcom/google/android/material/button/MaterialButtonToggleGroup;)V
    .locals 1

    const/16 v0, 0x1b

    iput v0, p0, Lf/u0;->e:I

    .line 19
    invoke-direct {p0, v0, p1}, Lf/u0;-><init>(ILjava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Lgi/k;)V
    .locals 1

    const/16 v0, 0x8

    iput v0, p0, Lf/u0;->e:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lf/u0;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/ClassLoader;)V
    .locals 1

    const/16 v0, 0x17

    iput v0, p0, Lf/u0;->e:I

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-object p1, p0, Lf/u0;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lt1/c;)V
    .locals 1

    const/16 v0, 0x12

    iput v0, p0, Lf/u0;->e:I

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf/u0;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)Z
    .locals 4

    iget v0, p0, Lf/u0;->e:I

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroidx/viewpager2/widget/ViewPager2;

    check-cast p0, Lw3/l;

    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result p1

    add-int/2addr p1, v1

    iget-object p0, p0, Lw3/l;->l:Landroidx/viewpager2/widget/ViewPager2;

    iget-boolean v0, p0, Landroidx/viewpager2/widget/ViewPager2;->x:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, v1}, Landroidx/viewpager2/widget/ViewPager2;->c(IZ)V

    :cond_0
    return v1

    :goto_0
    check-cast p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;

    invoke-virtual {p0, p1}, Lcom/google/android/material/behavior/SwipeDismissBehavior;->t(Landroid/view/View;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_6

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ly0/l0;->d(Landroid/view/View;)I

    move-result v0

    if-ne v0, v1, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    iget v3, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->d:I

    if-nez v3, :cond_2

    if-nez v0, :cond_3

    :cond_2
    if-ne v3, v1, :cond_4

    if-nez v0, :cond_4

    :cond_3
    move v2, v1

    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-eqz v2, :cond_5

    neg-int v0, v0

    :cond_5
    invoke-virtual {p1, v0}, Landroid/view/View;->offsetLeftAndRight(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    iget-object p0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->b:Lw6/f;

    if-eqz p0, :cond_7

    invoke-virtual {p0, p1}, Lw6/f;->f(Landroid/view/View;)V

    goto :goto_2

    :cond_6
    move v1, v2

    :cond_7
    :goto_2
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x16
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Lk/l;Z)V
    .locals 2

    instance-of v0, p1, Lk/f0;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lk/l;->k()Lk/l;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lk/l;->c(Z)V

    :cond_0
    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/appcompat/widget/n;

    iget-object p0, p0, Landroidx/appcompat/widget/n;->k:Lk/y;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1, p2}, Lk/y;->b(Lk/l;Z)V

    :cond_1
    return-void
.end method

.method public final c(II)V
    .locals 0

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/recyclerview/widget/k1;

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->notifyItemMoved(II)V

    return-void
.end method

.method public final d()V
    .locals 1

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/preference/SeekBarPreference;

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/preference/SeekBarPreference;->h0:Z

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final e(Landroidx/appcompat/widget/SeslSeekBar;)V
    .locals 2

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/preference/SeekBarPreference;

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/preference/SeekBarPreference;->h0:Z

    invoke-virtual {p1}, Landroidx/appcompat/widget/j3;->getProgress()I

    move-result v0

    iget v1, p0, Landroidx/preference/SeekBarPreference;->e0:I

    add-int/2addr v0, v1

    iget v1, p0, Landroidx/preference/SeekBarPreference;->d0:I

    if-eq v0, v1, :cond_0

    invoke-static {p0, p1}, Landroidx/preference/SeekBarPreference;->X(Landroidx/preference/SeekBarPreference;Landroidx/appcompat/widget/SeslSeekBar;)V

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final f(Landroid/view/View;Ly0/y1;)Ly0/y1;
    .locals 3

    sget p1, Lcom/google/android/material/appbar/AppBarLayout;->U:I

    iget-object p1, p2, Ly0/y1;->a:Ly0/w1;

    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Ly0/w1;->f(I)Lr0/c;

    move-result-object v0

    const/16 v1, 0x40

    invoke-virtual {p1, v1}, Ly0/w1;->f(I)Lr0/c;

    move-result-object p1

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    check-cast p0, Lcom/google/android/material/appbar/AppBarLayout;

    iget-object v1, p0, Lcom/google/android/material/appbar/AppBarLayout;->S:Lr0/c;

    invoke-virtual {p1, v1}, Lr0/c;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/google/android/material/appbar/AppBarLayout;->T:Lr0/c;

    invoke-virtual {v0, v1}, Lr0/c;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[onApplyWindowInsets] sysInsets : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", tappableInsets : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AppBarLayout"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lcom/google/android/material/appbar/AppBarLayout;->a(Lcom/google/android/material/appbar/AppBarLayout;)Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lcom/google/android/material/appbar/AppBarLayout;->a(Lcom/google/android/material/appbar/AppBarLayout;)Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;

    move-result-object v1

    iget-object v2, v1, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->D:Lcom/google/android/material/appbar/AppBarLayout;

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->N()V

    invoke-virtual {v1}, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->Z()V

    iget-object v2, v1, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->D:Lcom/google/android/material/appbar/AppBarLayout;

    invoke-virtual {v1}, Lf6/m;->t()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/google/android/material/appbar/AppBarLayout;->f(I)V

    :cond_1
    iput-object v0, p0, Lcom/google/android/material/appbar/AppBarLayout;->T:Lr0/c;

    iput-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout;->S:Lr0/c;

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p0}, Ly0/k0;->b(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_3

    move-object p1, p2

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Lcom/google/android/material/appbar/AppBarLayout;->m:Ly0/y1;

    invoke-static {v0, p1}, Lx0/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    iput-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout;->m:Ly0/y1;

    iget-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout;->x:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/google/android/material/appbar/AppBarLayout;->getTopInset()I

    move-result p1

    if-lez p1, :cond_4

    move p1, v0

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    :goto_1
    xor-int/2addr p1, v0

    invoke-virtual {p0, p1}, Landroid/view/View;->setWillNotDraw(Z)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_5
    return-object p2
.end method

.method public final g(Lk/l;)Z
    .locals 3

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroidx/appcompat/widget/n;

    iget-object v0, v0, Landroidx/appcompat/widget/n;->i:Lk/l;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    return v1

    :cond_0
    move-object v0, p0

    check-cast v0, Landroidx/appcompat/widget/n;

    move-object v2, p1

    check-cast v2, Lk/f0;

    iget-object v2, v2, Lk/f0;->A:Lk/n;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p0, Landroidx/appcompat/widget/n;

    iget-object p0, p0, Landroidx/appcompat/widget/n;->k:Lk/y;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1}, Lk/y;->g(Lk/l;)Z

    move-result v1

    :cond_1
    return v1
.end method

.method public final h(Lk/l;Landroid/view/MenuItem;)Z
    .locals 2

    iget v0, p0, Lf/u0;->e:I

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    const/4 v1, 0x0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    check-cast p0, Landroidx/appcompat/widget/f2;

    iget-object p0, p0, Landroidx/appcompat/widget/f2;->d:Landroidx/appcompat/widget/e2;

    if-eqz p0, :cond_0

    invoke-interface {p0, p2}, Landroidx/appcompat/widget/e2;->onMenuItemClick(Landroid/view/MenuItem;)Z

    move-result v1

    :cond_0
    :sswitch_1
    return v1

    :goto_0
    check-cast p0, Landroidx/appcompat/widget/Toolbar;

    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->U:Lk/j;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1, p2}, Lk/j;->h(Lk/l;Landroid/view/MenuItem;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0x6 -> :sswitch_0
    .end sparse-switch
.end method

.method public final i(II)V
    .locals 1

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/recyclerview/widget/k1;

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->notifyItemRangeInserted(II)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result p2

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    if-eq p2, p1, :cond_0

    return-void

    :cond_0
    sub-int/2addr p2, v0

    if-ltz p2, :cond_1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Landroidx/recyclerview/widget/k1;->notifyItemChanged(ILjava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public final j(Landroidx/appcompat/widget/SeslSeekBar;IZ)V
    .locals 0

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    if-eqz p3, :cond_1

    move-object p2, p0

    check-cast p2, Landroidx/preference/SeekBarPreference;

    iget-boolean p3, p2, Landroidx/preference/SeekBarPreference;->k0:Z

    if-nez p3, :cond_0

    iget-boolean p3, p2, Landroidx/preference/SeekBarPreference;->h0:Z

    if-nez p3, :cond_1

    :cond_0
    invoke-static {p2, p1}, Landroidx/preference/SeekBarPreference;->X(Landroidx/preference/SeekBarPreference;Landroidx/appcompat/widget/SeslSeekBar;)V

    :cond_1
    check-cast p0, Landroidx/preference/SeekBarPreference;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final k(Lk/l;)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget v2, p0, Lf/u0;->e:I

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    sparse-switch v2, :sswitch_data_0

    goto :goto_3

    :sswitch_0
    return-void

    :sswitch_1
    check-cast p0, Lf/x0;

    iget-object v2, p0, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    iget-object v2, v2, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v2, v2, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v2, :cond_1

    iget-object v2, v2, Landroidx/appcompat/widget/ActionMenuView;->z:Landroidx/appcompat/widget/n;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroidx/appcompat/widget/n;->j()Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    iget-object p0, p0, Lf/x0;->b:Landroid/view/Window$Callback;

    const/16 v2, 0x6c

    if-eqz v0, :cond_2

    invoke-interface {p0, v2, p1}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    invoke-interface {p0, v1, v0, p1}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0, v2, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    :cond_3
    :goto_2
    return-void

    :goto_3
    check-cast p0, Landroidx/appcompat/widget/Toolbar;

    iget-object v2, p0, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    iget-object v2, v2, Landroidx/appcompat/widget/ActionMenuView;->z:Landroidx/appcompat/widget/n;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroidx/appcompat/widget/n;->j()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_4

    :cond_4
    move v0, v1

    :goto_4
    if-nez v0, :cond_5

    iget-object v0, p0, Landroidx/appcompat/widget/Toolbar;->M:Ly0/o;

    invoke-virtual {v0, p1}, Ly0/o;->b(Landroid/view/Menu;)V

    :cond_5
    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->U:Lk/j;

    if-eqz p0, :cond_6

    invoke-interface {p0, p1}, Lk/j;->k(Lk/l;)V

    :cond_6
    return-void

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0x6 -> :sswitch_0
    .end sparse-switch
.end method

.method public final l(Lk/l;Lk/n;)V
    .locals 0

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final m(Lk/l;Landroid/view/MenuItem;)V
    .locals 0

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final n(II)V
    .locals 1

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/recyclerview/widget/k1;

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->notifyItemRangeRemoved(II)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->getItemCount()I

    move-result p2

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    if-eq p2, p1, :cond_0

    return-void

    :cond_0
    sub-int/2addr p2, v0

    if-ltz p2, :cond_1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Landroidx/recyclerview/widget/k1;->notifyItemChanged(ILjava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public final o()Ld4/e;
    .locals 2

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ln4/a;

    invoke-virtual {v0}, Ln4/a;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ld4/j;

    check-cast p0, Ljava/util/List;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Ld4/j;-><init>(Ljava/util/List;I)V

    return-object v0

    :cond_0
    new-instance v0, Ld4/n;

    check-cast p0, Ljava/util/List;

    invoke-direct {v0, p0}, Ld4/n;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public final p(IILjava/lang/Object;)V
    .locals 0

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/recyclerview/widget/k1;

    invoke-virtual {p0, p1, p2, p3}, Landroidx/recyclerview/widget/k1;->notifyItemRangeChanged(IILjava/lang/Object;)V

    return-void
.end method

.method public final q()Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public final r()Z
    .locals 3

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ln4/a;

    invoke-virtual {p0}, Ln4/a;->c()Z

    move-result p0

    if-eqz p0, :cond_0

    move v1, v2

    :cond_0
    return v1
.end method

.method public final s(Ljava/lang/Object;Lkotlin/jvm/internal/e;Ly3/h;)V
    .locals 7

    const-string v0, "obj"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    move-object v3, p0

    check-cast v3, Ljava/lang/ClassLoader;

    const-string v4, "java.util.function.Consumer"

    invoke-virtual {v3, v4}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v5, "loader.loadClass(\"java.util.function.Consumer\")"

    invoke-static {v3, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x0

    aput-object v3, v2, v6

    const-string v3, "setSplitInfoCallback"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    new-instance v3, Lx3/a;

    invoke-direct {v3, p2, p3}, Lx3/a;-><init>(Lkotlin/jvm/internal/e;Ly3/h;)V

    move-object p2, p0

    check-cast p2, Ljava/lang/ClassLoader;

    new-array p3, v1, [Ljava/lang/Class;

    check-cast p0, Ljava/lang/ClassLoader;

    invoke-virtual {p0, v4}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    aput-object p0, p3, v6

    invoke-static {p2, p3, v3}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    const-string p2, "newProxyInstance(loader,\u2026onsumerClass()), handler)"

    invoke-static {p0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    aput-object p0, v2, v6

    invoke-virtual {v0, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final varargs t([Lvi/a;)V
    .locals 7

    const-string v0, "migrations"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Lf/u0;->h:Ljava/lang/Object;

    check-cast v3, Ljava/util/Map;

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_0

    new-instance v5, Ljava/util/TreeMap;

    invoke-direct {v5}, Ljava/util/TreeMap;-><init>()V

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    check-cast v5, Ljava/util/TreeMap;

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Overriding migration "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " with "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "ROOM"

    invoke-static {v6, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v5, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    iget v0, p0, Lf/u0;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ContentInfoCompat{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lf/u0;->h:Ljava/lang/Object;

    check-cast p0, Landroid/view/ContentInfo;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_0
    .end packed-switch
.end method
