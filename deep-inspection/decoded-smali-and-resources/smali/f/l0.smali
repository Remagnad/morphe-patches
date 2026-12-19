.class public final Lf/l0;
.super Lf/w;
.source "SourceFile"

# interfaces
.implements Lk/j;
.implements Landroid/view/LayoutInflater$Factory2;


# static fields
.field public static final o0:Landroidx/collection/k;

.field public static final p0:[I

.field public static final q0:Z

.field public static final r0:Z


# instance fields
.field public A:Lj/c;

.field public B:Landroidx/appcompat/widget/ActionBarContextView;

.field public C:Landroid/widget/PopupWindow;

.field public D:Lf/x;

.field public E:Ly0/j1;

.field public F:Z

.field public G:Landroid/view/ViewGroup;

.field public H:Landroid/widget/TextView;

.field public I:Landroid/view/View;

.field public J:Z

.field public K:Z

.field public L:Z

.field public M:Z

.field public N:Z

.field public O:Z

.field public P:Z

.field public Q:Z

.field public R:[Lf/k0;

.field public S:Lf/k0;

.field public T:Z

.field public U:Z

.field public V:Z

.field public W:Z

.field public X:Landroid/content/res/Configuration;

.field public final Y:I

.field public Z:I

.field public a0:I

.field public b0:Z

.field public c0:Lf/g0;

.field public d0:Lf/g0;

.field public e0:Z

.field public f0:I

.field public final g0:Lf/x;

.field public h0:Z

.field public i0:Landroid/graphics/Rect;

.field public j0:Landroid/graphics/Rect;

.field public k0:Lf/p0;

.field public l0:Landroid/window/OnBackInvokedDispatcher;

.field public m0:Landroid/window/OnBackInvokedCallback;

.field public n0:Z

.field public final p:Ljava/lang/Object;

.field public final q:Landroid/content/Context;

.field public r:Landroid/view/Window;

.field public s:Lf/f0;

.field public final t:Lf/s;

.field public u:Lf/b;

.field public v:Lj/k;

.field public w:Ljava/lang/CharSequence;

.field public x:Landroidx/appcompat/widget/e1;

.field public y:Lf/y;

.field public z:Lf/z;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Landroidx/collection/k;

    invoke-direct {v0}, Landroidx/collection/k;-><init>()V

    sput-object v0, Lf/l0;->o0:Landroidx/collection/k;

    const/4 v0, 0x1

    new-array v1, v0, [I

    const v2, 0x1010054

    const/4 v3, 0x0

    aput v2, v1, v3

    sput-object v1, Lf/l0;->p0:[I

    const-string v1, "robolectric"

    sget-object v2, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v0

    sput-boolean v1, Lf/l0;->q0:Z

    sput-boolean v0, Lf/l0;->r0:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/Window;Lf/s;Ljava/lang/Object;)V
    .locals 4

    invoke-direct {p0}, Lf/w;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lf/l0;->E:Ly0/j1;

    const/16 v1, -0x64

    iput v1, p0, Lf/l0;->Y:I

    new-instance v2, Lf/x;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lf/x;-><init>(Lf/l0;I)V

    iput-object v2, p0, Lf/l0;->g0:Lf/x;

    iput-boolean v3, p0, Lf/l0;->n0:Z

    iput-object p1, p0, Lf/l0;->q:Landroid/content/Context;

    iput-object p3, p0, Lf/l0;->t:Lf/s;

    iput-object p4, p0, Lf/l0;->p:Ljava/lang/Object;

    instance-of p3, p4, Landroid/app/Dialog;

    if-eqz p3, :cond_2

    :goto_0
    if-eqz p1, :cond_1

    instance-of p3, p1, Landroidx/appcompat/app/a;

    if-eqz p3, :cond_0

    move-object v0, p1

    check-cast v0, Landroidx/appcompat/app/a;

    goto :goto_1

    :cond_0
    instance-of p3, p1, Landroid/content/ContextWrapper;

    if-eqz p3, :cond_1

    check-cast p1, Landroid/content/ContextWrapper;

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p1

    check-cast p1, Lf/l0;

    iget p1, p1, Lf/l0;->Y:I

    iput p1, p0, Lf/l0;->Y:I

    :cond_2
    iget p1, p0, Lf/l0;->Y:I

    if-ne p1, v1, :cond_3

    sget-object p1, Lf/l0;->o0:Landroidx/collection/k;

    iget-object p3, p0, Lf/l0;->p:Ljava/lang/Object;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroidx/collection/k;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    iput p3, p0, Lf/l0;->Y:I

    iget-object p3, p0, Lf/l0;->p:Ljava/lang/Object;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroidx/collection/k;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p0, p2}, Lf/l0;->s(Landroid/view/Window;)V

    :cond_4
    invoke-static {}, Landroidx/appcompat/widget/v;->c()V

    return-void
.end method

.method public static w(Landroid/content/Context;ILandroid/content/res/Configuration;Z)Landroid/content/res/Configuration;
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    if-eqz p3, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    goto :goto_0

    :cond_1
    const/16 p0, 0x20

    goto :goto_0

    :cond_2
    const/16 p0, 0x10

    :goto_0
    new-instance p1, Landroid/content/res/Configuration;

    invoke-direct {p1}, Landroid/content/res/Configuration;-><init>()V

    const/4 p3, 0x0

    iput p3, p1, Landroid/content/res/Configuration;->fontScale:F

    if-eqz p2, :cond_3

    invoke-virtual {p1, p2}, Landroid/content/res/Configuration;->setTo(Landroid/content/res/Configuration;)V

    :cond_3
    iget p2, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p2, p2, -0x31

    or-int/2addr p0, p2

    iput p0, p1, Landroid/content/res/Configuration;->uiMode:I

    return-object p1
.end method


# virtual methods
.method public final A()V
    .locals 2

    iget-object v0, p0, Lf/l0;->r:Landroid/view/Window;

    if-nez v0, :cond_0

    iget-object v0, p0, Lf/l0;->p:Ljava/lang/Object;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {p0, v0}, Lf/l0;->s(Landroid/view/Window;)V

    :cond_0
    iget-object p0, p0, Lf/l0;->r:Landroid/view/Window;

    if-eqz p0, :cond_1

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "We have not been given a Window"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final B(Landroid/content/Context;)Lf/i0;
    .locals 3

    iget-object v0, p0, Lf/l0;->c0:Lf/g0;

    if-nez v0, :cond_1

    new-instance v0, Lf/g0;

    sget-object v1, Lfe/g;->k:Lfe/g;

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance v1, Lfe/g;

    const-string v2, "location"

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/location/LocationManager;

    invoke-direct {v1, p1, v2}, Lfe/g;-><init>(Landroid/content/Context;Landroid/location/LocationManager;)V

    sput-object v1, Lfe/g;->k:Lfe/g;

    :cond_0
    sget-object p1, Lfe/g;->k:Lfe/g;

    invoke-direct {v0, p0, p1}, Lf/g0;-><init>(Lf/l0;Lfe/g;)V

    iput-object v0, p0, Lf/l0;->c0:Lf/g0;

    :cond_1
    iget-object p0, p0, Lf/l0;->c0:Lf/g0;

    return-object p0
.end method

.method public final C(I)Lf/k0;
    .locals 4

    iget-object v0, p0, Lf/l0;->R:[Lf/k0;

    if-eqz v0, :cond_0

    array-length v1, v0

    if-gt v1, p1, :cond_2

    :cond_0
    add-int/lit8 v1, p1, 0x1

    new-array v1, v1, [Lf/k0;

    if-eqz v0, :cond_1

    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1
    iput-object v1, p0, Lf/l0;->R:[Lf/k0;

    move-object v0, v1

    :cond_2
    aget-object p0, v0, p1

    if-nez p0, :cond_3

    new-instance p0, Lf/k0;

    invoke-direct {p0, p1}, Lf/k0;-><init>(I)V

    aput-object p0, v0, p1

    :cond_3
    return-object p0
.end method

.method public final D()Landroid/view/Window$Callback;
    .locals 0

    iget-object p0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {p0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p0

    return-object p0
.end method

.method public final E()V
    .locals 3

    invoke-virtual {p0}, Lf/l0;->z()V

    iget-boolean v0, p0, Lf/l0;->L:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lf/l0;->u:Lf/b;

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lf/l0;->p:Ljava/lang/Object;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_1

    new-instance v1, Lf/c1;

    check-cast v0, Landroid/app/Activity;

    iget-boolean v2, p0, Lf/l0;->M:Z

    invoke-direct {v1, v0, v2}, Lf/c1;-><init>(Landroid/app/Activity;Z)V

    iput-object v1, p0, Lf/l0;->u:Lf/b;

    goto :goto_0

    :cond_1
    instance-of v1, v0, Landroid/app/Dialog;

    if-eqz v1, :cond_2

    new-instance v1, Lf/c1;

    check-cast v0, Landroid/app/Dialog;

    invoke-direct {v1, v0}, Lf/c1;-><init>(Landroid/app/Dialog;)V

    iput-object v1, p0, Lf/l0;->u:Lf/b;

    :cond_2
    :goto_0
    iget-object v0, p0, Lf/l0;->u:Lf/b;

    if-eqz v0, :cond_3

    iget-boolean p0, p0, Lf/l0;->h0:Z

    invoke-virtual {v0, p0}, Lf/b;->m(Z)V

    :cond_3
    :goto_1
    return-void
.end method

.method public final F(Landroid/content/Context;I)I
    .locals 2

    const/16 v0, -0x64

    const/4 v1, -0x1

    if-eq p2, v0, :cond_5

    if-eq p2, v1, :cond_4

    if-eqz p2, :cond_2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_4

    const/4 v0, 0x2

    if-eq p2, v0, :cond_4

    const/4 v0, 0x3

    if-ne p2, v0, :cond_1

    iget-object p2, p0, Lf/l0;->d0:Lf/g0;

    if-nez p2, :cond_0

    new-instance p2, Lf/g0;

    invoke-direct {p2, p0, p1}, Lf/g0;-><init>(Lf/l0;Landroid/content/Context;)V

    iput-object p2, p0, Lf/l0;->d0:Lf/g0;

    :cond_0
    iget-object p0, p0, Lf/l0;->d0:Lf/g0;

    invoke-virtual {p0}, Lf/g0;->f()I

    move-result p0

    return p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Unknown value set for night mode. Please use one of the MODE_NIGHT values from AppCompatDelegate."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "uimode"

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/UiModeManager;

    invoke-virtual {p2}, Landroid/app/UiModeManager;->getNightMode()I

    move-result p2

    if-nez p2, :cond_3

    return v1

    :cond_3
    invoke-virtual {p0, p1}, Lf/l0;->B(Landroid/content/Context;)Lf/i0;

    move-result-object p0

    invoke-virtual {p0}, Lf/i0;->f()I

    move-result p0

    return p0

    :cond_4
    return p2

    :cond_5
    return v1
.end method

.method public final G()Z
    .locals 5

    iget-boolean v0, p0, Lf/l0;->T:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lf/l0;->T:Z

    invoke-virtual {p0, v1}, Lf/l0;->C(I)Lf/k0;

    move-result-object v2

    iget-boolean v3, v2, Lf/k0;->m:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    if-nez v0, :cond_0

    invoke-virtual {p0, v2, v4}, Lf/l0;->v(Lf/k0;Z)V

    :cond_0
    return v4

    :cond_1
    iget-object v0, p0, Lf/l0;->A:Lj/c;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lj/c;->a()V

    return v4

    :cond_2
    invoke-virtual {p0}, Lf/l0;->E()V

    iget-object p0, p0, Lf/l0;->u:Lf/b;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lf/b;->b()Z

    move-result p0

    if-eqz p0, :cond_3

    return v4

    :cond_3
    return v1
.end method

.method public final H(Lf/k0;Landroid/view/KeyEvent;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-boolean v2, v1, Lf/k0;->m:Z

    if-nez v2, :cond_1f

    iget-boolean v2, v0, Lf/l0;->W:Z

    if-eqz v2, :cond_0

    goto/16 :goto_e

    :cond_0
    iget-object v2, v0, Lf/l0;->q:Landroid/content/Context;

    const/4 v3, 0x0

    const/4 v4, 0x1

    iget v5, v1, Lf/k0;->a:I

    if-nez v5, :cond_2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v6, v6, 0xf

    const/4 v7, 0x4

    if-ne v6, v7, :cond_1

    move v6, v4

    goto :goto_0

    :cond_1
    move v6, v3

    :goto_0
    if-eqz v6, :cond_2

    return-void

    :cond_2
    invoke-virtual/range {p0 .. p0}, Lf/l0;->D()Landroid/view/Window$Callback;

    move-result-object v6

    if-eqz v6, :cond_3

    iget-object v7, v1, Lf/k0;->h:Lk/l;

    invoke-interface {v6, v5, v7}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v0, v1, v4}, Lf/l0;->v(Lf/k0;Z)V

    return-void

    :cond_3
    const-string v6, "window"

    invoke-virtual {v2, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/WindowManager;

    if-nez v6, :cond_4

    return-void

    :cond_4
    invoke-virtual/range {p0 .. p2}, Lf/l0;->J(Lf/k0;Landroid/view/KeyEvent;)Z

    move-result v7

    if-nez v7, :cond_5

    return-void

    :cond_5
    iget-object v7, v1, Lf/k0;->e:Lf/j0;

    const/4 v8, -0x2

    if-eqz v7, :cond_7

    iget-boolean v9, v1, Lf/k0;->n:Z

    if-eqz v9, :cond_6

    goto :goto_1

    :cond_6
    iget-object v2, v1, Lf/k0;->g:Landroid/view/View;

    if-eqz v2, :cond_1c

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_1c

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v7, -0x1

    if-ne v2, v7, :cond_1c

    move v10, v7

    goto/16 :goto_c

    :cond_7
    :goto_1
    if-nez v7, :cond_c

    invoke-virtual/range {p0 .. p0}, Lf/l0;->E()V

    iget-object v7, v0, Lf/l0;->u:Lf/b;

    if-eqz v7, :cond_8

    invoke-virtual {v7}, Lf/b;->e()Landroid/content/Context;

    move-result-object v7

    goto :goto_2

    :cond_8
    const/4 v7, 0x0

    :goto_2
    if-nez v7, :cond_9

    goto :goto_3

    :cond_9
    move-object v2, v7

    :goto_3
    new-instance v7, Landroid/util/TypedValue;

    invoke-direct {v7}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v9

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    const v10, 0x7f040005

    invoke-virtual {v9, v10, v7, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v10, v7, Landroid/util/TypedValue;->resourceId:I

    if-eqz v10, :cond_a

    invoke-virtual {v9, v10, v4}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_a
    const v10, 0x7f0403f4

    invoke-virtual {v9, v10, v7, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v7, v7, Landroid/util/TypedValue;->resourceId:I

    if-eqz v7, :cond_b

    invoke-virtual {v9, v7, v4}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    goto :goto_4

    :cond_b
    const v7, 0x7f140388

    invoke-virtual {v9, v7, v4}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :goto_4
    new-instance v7, Lj/f;

    invoke-direct {v7, v2, v3}, Lj/f;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v7}, Lj/f;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    iput-object v7, v1, Lf/k0;->j:Lj/f;

    sget-object v2, Ld/a;->j:[I

    invoke-virtual {v7, v2}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v2

    const/16 v7, 0x66

    invoke-virtual {v2, v7, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v1, Lf/k0;->b:I

    const/16 v7, 0x8

    invoke-virtual {v2, v7, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, v1, Lf/k0;->d:I

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    new-instance v2, Lf/j0;

    iget-object v7, v1, Lf/k0;->j:Lj/f;

    invoke-direct {v2, v0, v7}, Lf/j0;-><init>(Lf/l0;Lj/f;)V

    iput-object v2, v1, Lf/k0;->e:Lf/j0;

    const/16 v2, 0x51

    iput v2, v1, Lf/k0;->c:I

    goto :goto_5

    :cond_c
    iget-boolean v2, v1, Lf/k0;->n:Z

    if-eqz v2, :cond_d

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lez v2, :cond_d

    iget-object v2, v1, Lf/k0;->e:Lf/j0;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->removeAllViews()V

    :cond_d
    :goto_5
    iget-object v2, v1, Lf/k0;->g:Landroid/view/View;

    if-eqz v2, :cond_e

    iput-object v2, v1, Lf/k0;->f:Landroid/view/View;

    goto :goto_6

    :cond_e
    iget-object v2, v1, Lf/k0;->h:Lk/l;

    if-nez v2, :cond_f

    goto :goto_7

    :cond_f
    iget-object v2, v0, Lf/l0;->z:Lf/z;

    if-nez v2, :cond_10

    new-instance v2, Lf/z;

    invoke-direct {v2, v0}, Lf/z;-><init>(Lf/l0;)V

    iput-object v2, v0, Lf/l0;->z:Lf/z;

    :cond_10
    iget-object v2, v0, Lf/l0;->z:Lf/z;

    iget-object v7, v1, Lf/k0;->i:Lk/h;

    if-nez v7, :cond_11

    new-instance v7, Lk/h;

    iget-object v9, v1, Lf/k0;->j:Lj/f;

    invoke-direct {v7, v9}, Lk/h;-><init>(Landroid/content/Context;)V

    iput-object v7, v1, Lf/k0;->i:Lk/h;

    iput-object v2, v7, Lk/h;->k:Lk/y;

    iget-object v2, v1, Lf/k0;->h:Lk/l;

    iget-object v9, v2, Lk/l;->a:Landroid/content/Context;

    invoke-virtual {v2, v7, v9}, Lk/l;->b(Lk/z;Landroid/content/Context;)V

    :cond_11
    iget-object v2, v1, Lf/k0;->i:Lk/h;

    iget-object v7, v1, Lf/k0;->e:Lf/j0;

    iget-object v9, v2, Lk/h;->j:Landroidx/appcompat/view/menu/ExpandedMenuView;

    if-nez v9, :cond_13

    iget-object v9, v2, Lk/h;->h:Landroid/view/LayoutInflater;

    const v10, 0x7f0d0005

    invoke-virtual {v9, v10, v7, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroidx/appcompat/view/menu/ExpandedMenuView;

    iput-object v7, v2, Lk/h;->j:Landroidx/appcompat/view/menu/ExpandedMenuView;

    iget-object v7, v2, Lk/h;->l:Lk/g;

    if-nez v7, :cond_12

    new-instance v7, Lk/g;

    invoke-direct {v7, v2}, Lk/g;-><init>(Lk/h;)V

    iput-object v7, v2, Lk/h;->l:Lk/g;

    :cond_12
    iget-object v7, v2, Lk/h;->j:Landroidx/appcompat/view/menu/ExpandedMenuView;

    iget-object v9, v2, Lk/h;->l:Lk/g;

    invoke-virtual {v7, v9}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v7, v2, Lk/h;->j:Landroidx/appcompat/view/menu/ExpandedMenuView;

    invoke-virtual {v7, v2}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :cond_13
    iget-object v2, v2, Lk/h;->j:Landroidx/appcompat/view/menu/ExpandedMenuView;

    iput-object v2, v1, Lf/k0;->f:Landroid/view/View;

    if-eqz v2, :cond_14

    :goto_6
    move v2, v4

    goto :goto_8

    :cond_14
    :goto_7
    move v2, v3

    :goto_8
    if-eqz v2, :cond_1e

    iget-object v2, v1, Lf/k0;->f:Landroid/view/View;

    if-nez v2, :cond_15

    goto :goto_a

    :cond_15
    iget-object v2, v1, Lf/k0;->g:Landroid/view/View;

    if-eqz v2, :cond_16

    goto :goto_9

    :cond_16
    iget-object v2, v1, Lf/k0;->i:Lk/h;

    iget-object v7, v2, Lk/h;->l:Lk/g;

    if-nez v7, :cond_17

    new-instance v7, Lk/g;

    invoke-direct {v7, v2}, Lk/g;-><init>(Lk/h;)V

    iput-object v7, v2, Lk/h;->l:Lk/g;

    :cond_17
    iget-object v2, v2, Lk/h;->l:Lk/g;

    invoke-virtual {v2}, Lk/g;->getCount()I

    move-result v2

    if-lez v2, :cond_18

    :goto_9
    move v2, v4

    goto :goto_b

    :cond_18
    :goto_a
    move v2, v3

    :goto_b
    if-nez v2, :cond_19

    goto :goto_d

    :cond_19
    iget-object v2, v1, Lf/k0;->f:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-nez v2, :cond_1a

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    :cond_1a
    iget v7, v1, Lf/k0;->b:I

    iget-object v9, v1, Lf/k0;->e:Lf/j0;

    invoke-virtual {v9, v7}, Lf/j0;->setBackgroundResource(I)V

    iget-object v7, v1, Lf/k0;->f:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    instance-of v9, v7, Landroid/view/ViewGroup;

    if-eqz v9, :cond_1b

    check-cast v7, Landroid/view/ViewGroup;

    iget-object v9, v1, Lf/k0;->f:Landroid/view/View;

    invoke-virtual {v7, v9}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1b
    iget-object v7, v1, Lf/k0;->e:Lf/j0;

    iget-object v9, v1, Lf/k0;->f:Landroid/view/View;

    invoke-virtual {v7, v9, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v1, Lf/k0;->f:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->hasFocus()Z

    move-result v2

    if-nez v2, :cond_1c

    iget-object v2, v1, Lf/k0;->f:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    :cond_1c
    move v10, v8

    :goto_c
    iput-boolean v3, v1, Lf/k0;->l:Z

    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    const/4 v11, -0x2

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0x3ea

    const/high16 v15, 0x820000

    const/16 v16, -0x3

    move-object v9, v2

    invoke-direct/range {v9 .. v16}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIIIII)V

    iget v3, v1, Lf/k0;->c:I

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget v3, v1, Lf/k0;->d:I

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    iget-object v3, v1, Lf/k0;->e:Lf/j0;

    invoke-interface {v6, v3, v2}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-boolean v4, v1, Lf/k0;->m:Z

    if-nez v5, :cond_1d

    invoke-virtual/range {p0 .. p0}, Lf/l0;->L()V

    :cond_1d
    return-void

    :cond_1e
    :goto_d
    iput-boolean v4, v1, Lf/k0;->n:Z

    :cond_1f
    :goto_e
    return-void
.end method

.method public final I(Lf/k0;ILandroid/view/KeyEvent;)Z
    .locals 2

    invoke-virtual {p3}, Landroid/view/KeyEvent;->isSystem()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-boolean v0, p1, Lf/k0;->k:Z

    if-nez v0, :cond_1

    invoke-virtual {p0, p1, p3}, Lf/l0;->J(Lf/k0;Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    iget-object p0, p1, Lf/k0;->h:Lk/l;

    if-eqz p0, :cond_2

    const/4 p1, 0x1

    invoke-virtual {p0, p2, p3, p1}, Lk/l;->performShortcut(ILandroid/view/KeyEvent;I)Z

    move-result v1

    :cond_2
    return v1
.end method

.method public final J(Lf/k0;Landroid/view/KeyEvent;)Z
    .locals 12

    iget-boolean v0, p0, Lf/l0;->W:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget-boolean v0, p1, Lf/k0;->k:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    :cond_1
    iget-object v0, p0, Lf/l0;->S:Lf/k0;

    if-eqz v0, :cond_2

    if-eq v0, p1, :cond_2

    invoke-virtual {p0, v0, v1}, Lf/l0;->v(Lf/k0;Z)V

    :cond_2
    invoke-virtual {p0}, Lf/l0;->D()Landroid/view/Window$Callback;

    move-result-object v0

    iget v3, p1, Lf/k0;->a:I

    if-eqz v0, :cond_3

    invoke-interface {v0, v3}, Landroid/view/Window$Callback;->onCreatePanelView(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, p1, Lf/k0;->g:Landroid/view/View;

    :cond_3
    const/16 v4, 0x6c

    if-eqz v3, :cond_5

    if-ne v3, v4, :cond_4

    goto :goto_0

    :cond_4
    move v5, v1

    goto :goto_1

    :cond_5
    :goto_0
    move v5, v2

    :goto_1
    if-eqz v5, :cond_6

    iget-object v6, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    if-eqz v6, :cond_6

    check-cast v6, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {v6}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    iget-object v6, v6, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k:Landroidx/appcompat/widget/f1;

    check-cast v6, Landroidx/appcompat/widget/s4;

    iput-boolean v2, v6, Landroidx/appcompat/widget/s4;->l:Z

    :cond_6
    iget-object v6, p1, Lf/k0;->g:Landroid/view/View;

    if-nez v6, :cond_1e

    if-eqz v5, :cond_7

    iget-object v6, p0, Lf/l0;->u:Lf/b;

    instance-of v6, v6, Lf/x0;

    if-nez v6, :cond_1e

    :cond_7
    iget-object v6, p1, Lf/k0;->h:Lk/l;

    const/4 v7, 0x0

    if-eqz v6, :cond_8

    iget-boolean v8, p1, Lf/k0;->o:Z

    if-eqz v8, :cond_18

    :cond_8
    if-nez v6, :cond_11

    iget-object v6, p0, Lf/l0;->q:Landroid/content/Context;

    if-eqz v3, :cond_9

    if-ne v3, v4, :cond_d

    :cond_9
    iget-object v4, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    if-eqz v4, :cond_d

    new-instance v4, Landroid/util/TypedValue;

    invoke-direct {v4}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v6}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v8

    const v9, 0x7f04000c

    invoke-virtual {v8, v9, v4, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v9, v4, Landroid/util/TypedValue;->resourceId:I

    const v10, 0x7f04000d

    if-eqz v9, :cond_a

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    iget v11, v4, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v9, v11, v2}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    invoke-virtual {v9, v10, v4, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    goto :goto_2

    :cond_a
    invoke-virtual {v8, v10, v4, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-object v9, v7

    :goto_2
    iget v10, v4, Landroid/util/TypedValue;->resourceId:I

    if-eqz v10, :cond_c

    if-nez v9, :cond_b

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    :cond_b
    iget v4, v4, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v9, v4, v2}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_c
    if-eqz v9, :cond_d

    new-instance v4, Lj/f;

    invoke-direct {v4, v6, v1}, Lj/f;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v4}, Lj/f;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    move-object v6, v4

    :cond_d
    new-instance v4, Lk/l;

    invoke-direct {v4, v6}, Lk/l;-><init>(Landroid/content/Context;)V

    iput-object p0, v4, Lk/l;->e:Lk/j;

    iget-object v6, p1, Lf/k0;->h:Lk/l;

    if-ne v4, v6, :cond_e

    goto :goto_3

    :cond_e
    if-eqz v6, :cond_f

    iget-object v8, p1, Lf/k0;->i:Lk/h;

    invoke-virtual {v6, v8}, Lk/l;->r(Lk/z;)V

    :cond_f
    iput-object v4, p1, Lf/k0;->h:Lk/l;

    iget-object v6, p1, Lf/k0;->i:Lk/h;

    if-eqz v6, :cond_10

    iget-object v8, v4, Lk/l;->a:Landroid/content/Context;

    invoke-virtual {v4, v6, v8}, Lk/l;->b(Lk/z;Landroid/content/Context;)V

    :cond_10
    :goto_3
    iget-object v4, p1, Lf/k0;->h:Lk/l;

    if-nez v4, :cond_11

    return v1

    :cond_11
    if-eqz v5, :cond_13

    iget-object v4, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    if-eqz v4, :cond_13

    iget-object v6, p0, Lf/l0;->y:Lf/y;

    if-nez v6, :cond_12

    new-instance v6, Lf/y;

    invoke-direct {v6, p0}, Lf/y;-><init>(Lf/l0;)V

    iput-object v6, p0, Lf/l0;->y:Lf/y;

    :cond_12
    iget-object v6, p1, Lf/k0;->h:Lk/l;

    iget-object v8, p0, Lf/l0;->y:Lf/y;

    check-cast v4, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {v4, v6, v8}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->l(Lk/l;Lf/y;)V

    :cond_13
    iget-object v4, p1, Lf/k0;->h:Lk/l;

    invoke-virtual {v4}, Lk/l;->w()V

    iget-object v4, p1, Lf/k0;->h:Lk/l;

    invoke-interface {v0, v3, v4}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result v3

    if-nez v3, :cond_17

    iget-object p2, p1, Lf/k0;->h:Lk/l;

    if-nez p2, :cond_14

    goto :goto_4

    :cond_14
    if-eqz p2, :cond_15

    iget-object v0, p1, Lf/k0;->i:Lk/h;

    invoke-virtual {p2, v0}, Lk/l;->r(Lk/z;)V

    :cond_15
    iput-object v7, p1, Lf/k0;->h:Lk/l;

    :goto_4
    if-eqz v5, :cond_16

    iget-object p1, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    if-eqz p1, :cond_16

    iget-object p0, p0, Lf/l0;->y:Lf/y;

    check-cast p1, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {p1, v7, p0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->l(Lk/l;Lf/y;)V

    :cond_16
    return v1

    :cond_17
    iput-boolean v1, p1, Lf/k0;->o:Z

    :cond_18
    iget-object v3, p1, Lf/k0;->h:Lk/l;

    invoke-virtual {v3}, Lk/l;->w()V

    iget-object v3, p1, Lf/k0;->p:Landroid/os/Bundle;

    if-eqz v3, :cond_19

    iget-object v4, p1, Lf/k0;->h:Lk/l;

    invoke-virtual {v4, v3}, Lk/l;->s(Landroid/os/Bundle;)V

    iput-object v7, p1, Lf/k0;->p:Landroid/os/Bundle;

    :cond_19
    iget-object v3, p1, Lf/k0;->g:Landroid/view/View;

    iget-object v4, p1, Lf/k0;->h:Lk/l;

    invoke-interface {v0, v1, v3, v4}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result v0

    if-nez v0, :cond_1b

    if-eqz v5, :cond_1a

    iget-object p2, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    if-eqz p2, :cond_1a

    iget-object p0, p0, Lf/l0;->y:Lf/y;

    check-cast p2, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {p2, v7, p0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->l(Lk/l;Lf/y;)V

    :cond_1a
    iget-object p0, p1, Lf/k0;->h:Lk/l;

    invoke-virtual {p0}, Lk/l;->v()V

    return v1

    :cond_1b
    if-eqz p2, :cond_1c

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result p2

    goto :goto_5

    :cond_1c
    const/4 p2, -0x1

    :goto_5
    invoke-static {p2}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/KeyCharacterMap;->getKeyboardType()I

    move-result p2

    if-eq p2, v2, :cond_1d

    move p2, v2

    goto :goto_6

    :cond_1d
    move p2, v1

    :goto_6
    iget-object v0, p1, Lf/k0;->h:Lk/l;

    invoke-virtual {v0, p2}, Lk/l;->setQwertyMode(Z)V

    iget-object p2, p1, Lf/k0;->h:Lk/l;

    invoke-virtual {p2}, Lk/l;->v()V

    :cond_1e
    iput-boolean v2, p1, Lf/k0;->k:Z

    iput-boolean v1, p1, Lf/k0;->l:Z

    iput-object p1, p0, Lf/l0;->S:Lf/k0;

    return v2
.end method

.method public final K()V
    .locals 1

    iget-boolean p0, p0, Lf/l0;->F:Z

    if-nez p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Landroid/util/AndroidRuntimeException;

    const-string v0, "Window feature must be requested before adding content"

    invoke-direct {p0, v0}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final L()V
    .locals 2

    iget-object v0, p0, Lf/l0;->l0:Landroid/window/OnBackInvokedDispatcher;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0, v1}, Lf/l0;->C(I)Lf/k0;

    move-result-object v0

    iget-boolean v0, v0, Lf/k0;->m:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lf/l0;->A:Lj/c;

    if-eqz v0, :cond_2

    :goto_0
    const/4 v1, 0x1

    :cond_2
    :goto_1
    if-eqz v1, :cond_3

    iget-object v0, p0, Lf/l0;->m0:Landroid/window/OnBackInvokedCallback;

    if-nez v0, :cond_3

    iget-object v0, p0, Lf/l0;->l0:Landroid/window/OnBackInvokedDispatcher;

    invoke-static {v0, p0}, Lf/e0;->b(Ljava/lang/Object;Lf/l0;)Landroid/window/OnBackInvokedCallback;

    move-result-object v0

    iput-object v0, p0, Lf/l0;->m0:Landroid/window/OnBackInvokedCallback;

    goto :goto_2

    :cond_3
    if-nez v1, :cond_4

    iget-object v0, p0, Lf/l0;->m0:Landroid/window/OnBackInvokedCallback;

    if-eqz v0, :cond_4

    iget-object p0, p0, Lf/l0;->l0:Landroid/window/OnBackInvokedDispatcher;

    invoke-static {p0, v0}, Lf/e0;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_4
    :goto_2
    return-void
.end method

.method public final M(Ly0/y1;Landroid/graphics/Rect;)I
    .locals 11

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ly0/y1;->d()I

    move-result v1

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    iget v1, p2, Landroid/graphics/Rect;->top:I

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    iget-object v2, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    const/16 v3, 0x8

    if-eqz v2, :cond_16

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v2, :cond_16

    iget-object v2, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    iget-object v4, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v4}, Landroid/view/View;->isShown()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_14

    iget-object v4, p0, Lf/l0;->i0:Landroid/graphics/Rect;

    if-nez v4, :cond_2

    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    iput-object v4, p0, Lf/l0;->i0:Landroid/graphics/Rect;

    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    iput-object v4, p0, Lf/l0;->j0:Landroid/graphics/Rect;

    :cond_2
    iget-object v4, p0, Lf/l0;->i0:Landroid/graphics/Rect;

    iget-object v6, p0, Lf/l0;->j0:Landroid/graphics/Rect;

    if-nez p1, :cond_3

    invoke-virtual {v4, p2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Ly0/y1;->b()I

    move-result p2

    invoke-virtual {p1}, Ly0/y1;->d()I

    move-result v7

    invoke-virtual {p1}, Ly0/y1;->c()I

    move-result v8

    invoke-virtual {p1}, Ly0/y1;->a()I

    move-result p1

    invoke-virtual {v4, p2, v7, v8, p1}, Landroid/graphics/Rect;->set(IIII)V

    :goto_1
    iget-object p1, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    sget-object p2, Landroidx/appcompat/widget/y4;->a:Ljava/lang/reflect/Method;

    if-eqz p2, :cond_4

    const/4 v7, 0x2

    :try_start_0
    new-array v7, v7, [Ljava/lang/Object;

    aput-object v4, v7, v0

    aput-object v6, v7, v5

    invoke-virtual {p2, p1, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    const-string p2, "ViewUtils"

    const-string v6, "Could not invoke computeFitSystemWindows"

    invoke-static {p2, v6, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4
    :goto_2
    iget p1, v4, Landroid/graphics/Rect;->top:I

    iget p2, v4, Landroid/graphics/Rect;->left:I

    iget v4, v4, Landroid/graphics/Rect;->right:I

    iget-object v6, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    sget-object v7, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v6}, Ly0/r0;->a(Landroid/view/View;)Ly0/y1;

    move-result-object v6

    if-nez v6, :cond_5

    move v7, v0

    goto :goto_3

    :cond_5
    invoke-virtual {v6}, Ly0/y1;->b()I

    move-result v7

    :goto_3
    if-nez v6, :cond_6

    move v6, v0

    goto :goto_4

    :cond_6
    invoke-virtual {v6}, Ly0/y1;->c()I

    move-result v6

    :goto_4
    iget v8, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-ne v8, p1, :cond_8

    iget v8, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-ne v8, p2, :cond_8

    iget v8, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-eq v8, v4, :cond_7

    goto :goto_5

    :cond_7
    move p2, v0

    goto :goto_6

    :cond_8
    :goto_5
    iput p1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput p2, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v4, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    move p2, v5

    :goto_6
    iget-object v4, p0, Lf/l0;->q:Landroid/content/Context;

    if-lez p1, :cond_9

    iget-object p1, p0, Lf/l0;->I:Landroid/view/View;

    if-nez p1, :cond_9

    new-instance p1, Landroid/view/View;

    invoke-direct {p1, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lf/l0;->I:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    iget v8, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    const/4 v9, -0x1

    const/16 v10, 0x33

    invoke-direct {p1, v9, v8, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iput v7, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v6, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iget-object v6, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    iget-object v7, p0, Lf/l0;->I:Landroid/view/View;

    invoke-virtual {v6, v7, v9, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_7

    :cond_9
    iget-object p1, p0, Lf/l0;->I:Landroid/view/View;

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v8, p1, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iget v9, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-ne v8, v9, :cond_a

    iget v8, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-ne v8, v7, :cond_a

    iget v8, p1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-eq v8, v6, :cond_b

    :cond_a
    iput v9, p1, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput v7, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v6, p1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget-object v6, p0, Lf/l0;->I:Landroid/view/View;

    invoke-virtual {v6, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_b
    :goto_7
    iget-object p1, p0, Lf/l0;->I:Landroid/view/View;

    if-eqz p1, :cond_c

    move v6, v5

    goto :goto_8

    :cond_c
    move v6, v0

    :goto_8
    if-eqz v6, :cond_f

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, Lf/l0;->I:Landroid/view/View;

    invoke-static {p1}, Ly0/k0;->g(Landroid/view/View;)I

    move-result v7

    and-int/lit16 v7, v7, 0x2000

    if-eqz v7, :cond_d

    goto :goto_9

    :cond_d
    move v5, v0

    :goto_9
    if-eqz v5, :cond_e

    sget-object v5, Ln0/g;->a:Ljava/lang/Object;

    const v5, 0x7f060003

    invoke-static {v4, v5}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result v4

    goto :goto_a

    :cond_e
    sget-object v5, Ln0/g;->a:Ljava/lang/Object;

    const v5, 0x7f060002

    invoke-static {v4, v5}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result v4

    :goto_a
    invoke-virtual {p1, v4}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_f
    iget-boolean p1, p0, Lf/l0;->N:Z

    if-nez p1, :cond_10

    if-eqz v6, :cond_10

    iget-boolean p1, p0, Lf/l0;->n0:Z

    if-nez p1, :cond_10

    move v1, v0

    :cond_10
    invoke-virtual {p0}, Lf/l0;->z()V

    iget-object p1, p0, Lf/l0;->r:Landroid/view/Window;

    const v4, 0x1020002

    invoke-virtual {p1, v4}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p1

    instance-of v4, p1, Landroidx/appcompat/widget/ContentFrameLayout;

    if-eqz v4, :cond_13

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v4

    if-eqz v4, :cond_11

    iput v0, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    :cond_11
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    if-eqz v4, :cond_12

    iput v0, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    :cond_12
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result p1

    if-eqz p1, :cond_13

    iput v0, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    :cond_13
    move v5, p2

    goto :goto_b

    :cond_14
    iget p1, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eqz p1, :cond_15

    iput v0, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    move v6, v0

    goto :goto_b

    :cond_15
    move v5, v0

    move v6, v5

    :goto_b
    if-eqz v5, :cond_17

    iget-object p1, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lf/l0;->I:Landroid/view/View;

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq p2, v1, :cond_17

    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object p2, p0, Lf/l0;->I:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_c

    :cond_16
    move v6, v0

    :cond_17
    :goto_c
    iget-object p0, p0, Lf/l0;->I:Landroid/view/View;

    if-eqz p0, :cond_19

    if-eqz v6, :cond_18

    goto :goto_d

    :cond_18
    move v0, v3

    :goto_d
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_19
    return v1
.end method

.method public final a(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 2

    invoke-virtual {p0}, Lf/l0;->z()V

    iget-object v0, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lf/l0;->s:Lf/f0;

    iget-object p0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {p0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p0

    invoke-virtual {p1, p0}, Lf/f0;->a(Landroid/view/Window$Callback;)V

    return-void
.end method

.method public final c()V
    .locals 2

    iget-object v0, p0, Lf/l0;->q:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/LayoutInflater;->getFactory()Landroid/view/LayoutInflater$Factory;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {v0, p0}, Landroid/view/LayoutInflater;->setFactory2(Landroid/view/LayoutInflater$Factory2;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/view/LayoutInflater;->getFactory2()Landroid/view/LayoutInflater$Factory2;

    move-result-object p0

    instance-of p0, p0, Lf/l0;

    if-nez p0, :cond_1

    const-string p0, "AppCompatDelegate"

    const-string v0, "The Activity\'s LayoutInflater already has a Factory installed so we can not install AppCompat\'s"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public final d()V
    .locals 3

    iget-object v0, p0, Lf/l0;->u:Lf/b;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lf/l0;->E()V

    iget-object v0, p0, Lf/l0;->u:Lf/b;

    invoke-virtual {v0}, Lf/b;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lf/l0;->f0:I

    const/4 v1, 0x1

    or-int/2addr v0, v1

    iput v0, p0, Lf/l0;->f0:I

    iget-boolean v0, p0, Lf/l0;->e0:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    sget-object v2, Ly0/y0;->a:Ljava/util/WeakHashMap;

    iget-object v2, p0, Lf/l0;->g0:Lf/x;

    invoke-static {v0, v2}, Ly0/k0;->m(Landroid/view/View;Ljava/lang/Runnable;)V

    iput-boolean v1, p0, Lf/l0;->e0:Z

    :cond_1
    :goto_0
    return-void
.end method

.method public final f()V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lf/l0;->U:Z

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lf/l0;->r(ZZ)Z

    invoke-virtual {p0}, Lf/l0;->A()V

    iget-object v1, p0, Lf/l0;->p:Ljava/lang/Object;

    instance-of v2, v1, Landroid/app/Activity;

    if-eqz v2, :cond_2

    :try_start_0
    check-cast v1, Landroid/app/Activity;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {v1}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-static {v1, v2}, Lxn/s;->I(Landroid/content/Context;Landroid/content/ComponentName;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    iget-object v1, p0, Lf/l0;->u:Lf/b;

    if-nez v1, :cond_0

    iput-boolean v0, p0, Lf/l0;->h0:Z

    goto :goto_1

    :cond_0
    invoke-virtual {v1, v0}, Lf/b;->m(Z)V

    :cond_1
    :goto_1
    sget-object v1, Lf/w;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    invoke-static {p0}, Lf/w;->j(Lf/w;)V

    sget-object v2, Lf/w;->m:Landroidx/collection/c;

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroidx/collection/c;->add(Ljava/lang/Object;)Z

    monitor-exit v1

    goto :goto_2

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0

    :cond_2
    :goto_2
    new-instance v1, Landroid/content/res/Configuration;

    iget-object v2, p0, Lf/l0;->q:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    iput-object v1, p0, Lf/l0;->X:Landroid/content/res/Configuration;

    iput-boolean v0, p0, Lf/l0;->V:Z

    return-void
.end method

.method public final g()V
    .locals 3

    iget-object v0, p0, Lf/l0;->p:Ljava/lang/Object;

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    sget-object v0, Lf/w;->n:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-static {p0}, Lf/w;->j(Lf/w;)V

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_0
    :goto_0
    iget-boolean v0, p0, Lf/l0;->e0:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lf/l0;->g0:Lf/x;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lf/l0;->W:Z

    iget v0, p0, Lf/l0;->Y:I

    const/16 v1, -0x64

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lf/l0;->p:Ljava/lang/Object;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_2

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lf/l0;->o0:Landroidx/collection/k;

    iget-object v1, p0, Lf/l0;->p:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lf/l0;->Y:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroidx/collection/k;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    sget-object v0, Lf/l0;->o0:Landroidx/collection/k;

    iget-object v1, p0, Lf/l0;->p:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/collection/k;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    iget-object v0, p0, Lf/l0;->u:Lf/b;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lf/b;->h()V

    :cond_3
    iget-object v0, p0, Lf/l0;->c0:Lf/g0;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lf/i0;->a()V

    :cond_4
    iget-object p0, p0, Lf/l0;->d0:Lf/g0;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lf/i0;->a()V

    :cond_5
    return-void
.end method

.method public final h(Lk/l;Landroid/view/MenuItem;)Z
    .locals 6

    invoke-virtual {p0}, Lf/l0;->D()Landroid/view/Window$Callback;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-boolean v2, p0, Lf/l0;->W:Z

    if-nez v2, :cond_3

    invoke-virtual {p1}, Lk/l;->k()Lk/l;

    move-result-object p1

    iget-object p0, p0, Lf/l0;->R:[Lf/k0;

    if-eqz p0, :cond_0

    array-length v2, p0

    move v3, v1

    goto :goto_0

    :cond_0
    move v2, v1

    move v3, v2

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p0, v3

    if-eqz v4, :cond_1

    iget-object v5, v4, Lf/k0;->h:Lk/l;

    if-ne v5, p1, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_3

    iget p0, v4, Lf/k0;->a:I

    invoke-interface {v0, p0, p2}, Landroid/view/Window$Callback;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    move-result p0

    return p0

    :cond_3
    return v1
.end method

.method public final i()V
    .locals 5

    invoke-virtual {p0}, Lf/l0;->E()V

    iget-object v0, p0, Lf/l0;->u:Lf/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Lf/b;->s(Z)V

    :cond_0
    iget-object v0, p0, Lf/l0;->R:[Lf/k0;

    if-eqz v0, :cond_1

    array-length v2, v0

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_0
    if-ge v1, v2, :cond_3

    aget-object v3, v0, v1

    if-eqz v3, :cond_2

    const/4 v4, 0x1

    invoke-virtual {p0, v3, v4}, Lf/l0;->v(Lf/k0;Z)V

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final k(Lk/l;)V
    .locals 5

    iget-object p1, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_8

    check-cast p1, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {p1}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    iget-object p1, p1, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k:Landroidx/appcompat/widget/f1;

    check-cast p1, Landroidx/appcompat/widget/s4;

    iget-object p1, p1, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    iget-object p1, p1, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz p1, :cond_0

    iget-boolean p1, p1, Landroidx/appcompat/widget/ActionMenuView;->y:Z

    if-eqz p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    if-eqz p1, :cond_8

    iget-object p1, p0, Lf/l0;->q:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    check-cast p1, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {p1}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    iget-object p1, p1, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k:Landroidx/appcompat/widget/f1;

    check-cast p1, Landroidx/appcompat/widget/s4;

    invoke-virtual {p1}, Landroidx/appcompat/widget/s4;->b()Z

    move-result p1

    if-eqz p1, :cond_8

    :cond_1
    invoke-virtual {p0}, Lf/l0;->D()Landroid/view/Window$Callback;

    move-result-object p1

    iget-object v2, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    check-cast v2, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {v2}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    iget-object v2, v2, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k:Landroidx/appcompat/widget/f1;

    check-cast v2, Landroidx/appcompat/widget/s4;

    iget-object v2, v2, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v2, v2, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v2, :cond_3

    iget-object v2, v2, Landroidx/appcompat/widget/ActionMenuView;->z:Landroidx/appcompat/widget/n;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroidx/appcompat/widget/n;->j()Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v0

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_1
    if-eqz v2, :cond_3

    move v2, v0

    goto :goto_2

    :cond_3
    move v2, v1

    :goto_2
    const/16 v3, 0x6c

    if-eqz v2, :cond_6

    iget-object v2, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    check-cast v2, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {v2}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    iget-object v2, v2, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k:Landroidx/appcompat/widget/f1;

    check-cast v2, Landroidx/appcompat/widget/s4;

    iget-object v2, v2, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v2, v2, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v2, :cond_5

    iget-object v2, v2, Landroidx/appcompat/widget/ActionMenuView;->z:Landroidx/appcompat/widget/n;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroidx/appcompat/widget/n;->h()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_3

    :cond_4
    move v0, v1

    :cond_5
    :goto_3
    iget-boolean v0, p0, Lf/l0;->W:Z

    if-nez v0, :cond_9

    invoke-virtual {p0, v1}, Lf/l0;->C(I)Lf/k0;

    move-result-object p0

    iget-object p0, p0, Lf/k0;->h:Lk/l;

    invoke-interface {p1, v3, p0}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    goto :goto_4

    :cond_6
    if-eqz p1, :cond_9

    iget-boolean v2, p0, Lf/l0;->W:Z

    if-nez v2, :cond_9

    iget-boolean v2, p0, Lf/l0;->e0:Z

    if-eqz v2, :cond_7

    iget v2, p0, Lf/l0;->f0:I

    and-int/2addr v0, v2

    if-eqz v0, :cond_7

    iget-object v0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v2, p0, Lf/l0;->g0:Lf/x;

    invoke-virtual {v0, v2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-virtual {v2}, Lf/x;->run()V

    :cond_7
    invoke-virtual {p0, v1}, Lf/l0;->C(I)Lf/k0;

    move-result-object v0

    iget-object v2, v0, Lf/k0;->h:Lk/l;

    if-eqz v2, :cond_9

    iget-boolean v4, v0, Lf/k0;->o:Z

    if-nez v4, :cond_9

    iget-object v4, v0, Lf/k0;->g:Landroid/view/View;

    invoke-interface {p1, v1, v4, v2}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v0, v0, Lf/k0;->h:Lk/l;

    invoke-interface {p1, v3, v0}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    iget-object p0, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    check-cast p0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {p0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    iget-object p0, p0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k:Landroidx/appcompat/widget/f1;

    check-cast p0, Landroidx/appcompat/widget/s4;

    iget-object p0, p0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz p0, :cond_9

    iget-object p0, p0, Landroidx/appcompat/widget/ActionMenuView;->z:Landroidx/appcompat/widget/n;

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Landroidx/appcompat/widget/n;->l()Z

    goto :goto_4

    :cond_8
    invoke-virtual {p0, v1}, Lf/l0;->C(I)Lf/k0;

    move-result-object p1

    iput-boolean v0, p1, Lf/k0;->n:Z

    invoke-virtual {p0, p1, v1}, Lf/l0;->v(Lf/k0;Z)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lf/l0;->H(Lf/k0;Landroid/view/KeyEvent;)V

    :cond_9
    :goto_4
    return-void
.end method

.method public final l(I)Z
    .locals 5

    const/16 v0, 0x6d

    const/16 v1, 0x6c

    const/16 v2, 0x8

    const-string v3, "AppCompatDelegate"

    if-ne p1, v2, :cond_0

    const-string p1, "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR id when requesting this feature."

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move p1, v1

    goto :goto_0

    :cond_0
    const/16 v2, 0x9

    if-ne p1, v2, :cond_1

    const-string p1, "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR_OVERLAY id when requesting this feature."

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move p1, v0

    :cond_1
    :goto_0
    iget-boolean v2, p0, Lf/l0;->P:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    if-ne p1, v1, :cond_2

    return v3

    :cond_2
    iget-boolean v2, p0, Lf/l0;->L:Z

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-ne p1, v4, :cond_3

    iput-boolean v3, p0, Lf/l0;->L:Z

    :cond_3
    if-eq p1, v4, :cond_9

    const/4 v2, 0x2

    if-eq p1, v2, :cond_8

    const/4 v2, 0x5

    if-eq p1, v2, :cond_7

    const/16 v2, 0xa

    if-eq p1, v2, :cond_6

    if-eq p1, v1, :cond_5

    if-eq p1, v0, :cond_4

    iget-object p0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {p0, p1}, Landroid/view/Window;->requestFeature(I)Z

    move-result p0

    return p0

    :cond_4
    invoke-virtual {p0}, Lf/l0;->K()V

    iput-boolean v4, p0, Lf/l0;->M:Z

    return v4

    :cond_5
    invoke-virtual {p0}, Lf/l0;->K()V

    iput-boolean v4, p0, Lf/l0;->L:Z

    return v4

    :cond_6
    invoke-virtual {p0}, Lf/l0;->K()V

    iput-boolean v4, p0, Lf/l0;->N:Z

    return v4

    :cond_7
    invoke-virtual {p0}, Lf/l0;->K()V

    iput-boolean v4, p0, Lf/l0;->K:Z

    return v4

    :cond_8
    invoke-virtual {p0}, Lf/l0;->K()V

    iput-boolean v4, p0, Lf/l0;->J:Z

    return v4

    :cond_9
    invoke-virtual {p0}, Lf/l0;->K()V

    iput-boolean v4, p0, Lf/l0;->P:Z

    return v4
.end method

.method public final m(I)V
    .locals 2

    invoke-virtual {p0}, Lf/l0;->z()V

    iget-object v0, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v1, p0, Lf/l0;->q:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    iget-object p1, p0, Lf/l0;->s:Lf/f0;

    iget-object p0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {p0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p0

    invoke-virtual {p1, p0}, Lf/f0;->a(Landroid/view/Window$Callback;)V

    return-void
.end method

.method public final n(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p0}, Lf/l0;->z()V

    iget-object v0, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lf/l0;->s:Lf/f0;

    iget-object p0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {p0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p0

    invoke-virtual {p1, p0}, Lf/f0;->a(Landroid/view/Window$Callback;)V

    return-void
.end method

.method public final o(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 2

    invoke-virtual {p0}, Lf/l0;->z()V

    iget-object v0, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lf/l0;->s:Lf/f0;

    iget-object p0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {p0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p0

    invoke-virtual {p1, p0}, Lf/f0;->a(Landroid/view/Window$Callback;)V

    return-void
.end method

.method public final onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 6

    .line 1
    iget-object p1, p0, Lf/l0;->k0:Lf/p0;

    const/4 v0, 0x0

    if-nez p1, :cond_1

    .line 2
    sget-object p1, Ld/a;->j:[I

    iget-object v1, p0, Lf/l0;->q:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/16 v2, 0x90

    .line 3
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    .line 4
    new-instance p1, Lf/p0;

    invoke-direct {p1}, Lf/p0;-><init>()V

    iput-object p1, p0, Lf/l0;->k0:Lf/p0;

    goto :goto_0

    .line 5
    :cond_0
    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Class;

    .line 6
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    .line 7
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf/p0;

    iput-object v1, p0, Lf/l0;->k0:Lf/p0;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 8
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to instantiate custom view inflater "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Falling back to default."

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "AppCompatDelegate"

    invoke-static {v2, p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 9
    new-instance p1, Lf/p0;

    invoke-direct {p1}, Lf/p0;-><init>()V

    iput-object p1, p0, Lf/l0;->k0:Lf/p0;

    .line 10
    :cond_1
    :goto_0
    iget-object p0, p0, Lf/l0;->k0:Lf/p0;

    .line 11
    sget p1, Landroidx/appcompat/widget/w4;->a:I

    .line 12
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    sget-object p1, Ld/a;->B:[I

    invoke-virtual {p3, p4, p1, v0, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const/16 v1, 0x8

    .line 14
    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    if-eqz v2, :cond_2

    const-string v3, "AppCompatViewInflater"

    const-string v4, "app:theme is now deprecated. Please move to using android:theme instead."

    .line 15
    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    :cond_2
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz v2, :cond_4

    .line 17
    instance-of p1, p3, Lj/f;

    if-eqz p1, :cond_3

    move-object p1, p3

    check-cast p1, Lj/f;

    .line 18
    iget p1, p1, Lj/f;->a:I

    if-eq p1, v2, :cond_4

    .line 19
    :cond_3
    new-instance p1, Lj/f;

    invoke-direct {p1, p3, v2}, Lj/f;-><init>(Landroid/content/Context;I)V

    goto :goto_1

    :cond_4
    move-object p1, p3

    .line 20
    :goto_1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x3

    const/4 v5, -0x1

    sparse-switch v2, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    const-string v1, "Button"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto/16 :goto_2

    :cond_5
    const/16 v1, 0xc

    goto/16 :goto_3

    :sswitch_1
    const-string v1, "EditText"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto/16 :goto_2

    :cond_6
    const/16 v1, 0xb

    goto/16 :goto_3

    :sswitch_2
    const-string v1, "CheckBox"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto/16 :goto_2

    :cond_7
    const/16 v1, 0xa

    goto/16 :goto_3

    :sswitch_3
    const-string v1, "AutoCompleteTextView"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto/16 :goto_2

    :cond_8
    const/16 v1, 0x9

    goto/16 :goto_3

    :sswitch_4
    const-string v2, "ImageView"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    goto/16 :goto_2

    :sswitch_5
    const-string v1, "ToggleButton"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_2

    :cond_9
    const/4 v1, 0x7

    goto :goto_3

    :sswitch_6
    const-string v1, "RadioButton"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_2

    :cond_a
    const/4 v1, 0x6

    goto :goto_3

    :sswitch_7
    const-string v1, "Spinner"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    goto :goto_2

    :cond_b
    const/4 v1, 0x5

    goto :goto_3

    :sswitch_8
    const-string v1, "ImageButton"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_2

    :cond_c
    const/4 v1, 0x4

    goto :goto_3

    :sswitch_9
    const-string v1, "TextView"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_2

    :cond_d
    move v1, v4

    goto :goto_3

    :sswitch_a
    const-string v1, "MultiAutoCompleteTextView"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_2

    :cond_e
    const/4 v1, 0x2

    goto :goto_3

    :sswitch_b
    const-string v1, "CheckedTextView"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_2

    :cond_f
    move v1, v3

    goto :goto_3

    :sswitch_c
    const-string v1, "RatingBar"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    goto :goto_2

    :cond_10
    move v1, v0

    goto :goto_3

    :goto_2
    move v1, v5

    :cond_11
    :goto_3
    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    move-object v1, v2

    goto :goto_4

    .line 21
    :pswitch_0
    invoke-virtual {p0, p1, p4}, Lf/p0;->b(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatButton;

    move-result-object v1

    .line 22
    invoke-virtual {p0, v1, p2}, Lf/p0;->g(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_4

    .line 23
    :pswitch_1
    new-instance v1, Landroidx/appcompat/widget/x;

    .line 24
    invoke-direct {v1, p1, p4}, Landroidx/appcompat/widget/x;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_4

    .line 25
    :pswitch_2
    invoke-virtual {p0, p1, p4}, Lf/p0;->c(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatCheckBox;

    move-result-object v1

    .line 26
    invoke-virtual {p0, v1, p2}, Lf/p0;->g(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_4

    .line 27
    :pswitch_3
    invoke-virtual {p0, p1, p4}, Lf/p0;->a(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/r;

    move-result-object v1

    .line 28
    invoke-virtual {p0, v1, p2}, Lf/p0;->g(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_4

    .line 29
    :pswitch_4
    new-instance v1, Landroidx/appcompat/widget/AppCompatImageView;

    invoke-direct {v1, p1, p4}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_4

    .line 30
    :pswitch_5
    new-instance v1, Landroidx/appcompat/widget/c1;

    invoke-direct {v1, p1, p4}, Landroidx/appcompat/widget/c1;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_4

    .line 31
    :pswitch_6
    invoke-virtual {p0, p1, p4}, Lf/p0;->d(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatRadioButton;

    move-result-object v1

    .line 32
    invoke-virtual {p0, v1, p2}, Lf/p0;->g(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_4

    .line 33
    :pswitch_7
    new-instance v1, Landroidx/appcompat/widget/AppCompatSpinner;

    invoke-direct {v1, p1, p4}, Landroidx/appcompat/widget/AppCompatSpinner;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_4

    .line 34
    :pswitch_8
    new-instance v1, Landroidx/appcompat/widget/AppCompatImageButton;

    invoke-direct {v1, p1, p4}, Landroidx/appcompat/widget/AppCompatImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_4

    .line 35
    :pswitch_9
    invoke-virtual {p0, p1, p4}, Lf/p0;->e(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatTextView;

    move-result-object v1

    .line 36
    invoke-virtual {p0, v1, p2}, Lf/p0;->g(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_4

    .line 37
    :pswitch_a
    new-instance v1, Landroidx/appcompat/widget/a0;

    invoke-direct {v1, p1, p4}, Landroidx/appcompat/widget/a0;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_4

    .line 38
    :pswitch_b
    new-instance v1, Landroidx/appcompat/widget/t;

    invoke-direct {v1, p1, p4}, Landroidx/appcompat/widget/t;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_4

    .line 39
    :pswitch_c
    new-instance v1, Landroidx/appcompat/widget/d0;

    invoke-direct {v1, p1, p4}, Landroidx/appcompat/widget/d0;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    :goto_4
    if-nez v1, :cond_16

    if-eq p3, p1, :cond_16

    .line 40
    iget-object p3, p0, Lf/p0;->a:[Ljava/lang/Object;

    const-string v1, "view"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    const-string p2, "class"

    .line 41
    invoke-interface {p4, v2, p2}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 42
    :cond_12
    :try_start_1
    aput-object p1, p3, v0

    .line 43
    aput-object p4, p3, v3

    const/16 v1, 0x2e

    .line 44
    invoke-virtual {p2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ne v5, v1, :cond_15

    move v1, v0

    .line 45
    :goto_5
    sget-object v5, Lf/p0;->d:[Ljava/lang/String;

    if-ge v1, v4, :cond_14

    .line 46
    aget-object v5, v5, v1

    invoke-virtual {p0, p1, p2, v5}, Lf/p0;->f(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v5, :cond_13

    .line 47
    aput-object v2, p3, v0

    .line 48
    aput-object v2, p3, v3

    move-object v2, v5

    goto :goto_6

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 49
    :cond_14
    aput-object v2, p3, v0

    .line 50
    aput-object v2, p3, v3

    goto :goto_6

    .line 51
    :cond_15
    :try_start_2
    invoke-virtual {p0, p1, p2, v2}, Lf/p0;->f(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 52
    aput-object v2, p3, v0

    .line 53
    aput-object v2, p3, v3

    move-object v2, p0

    goto :goto_6

    :catchall_1
    move-exception p0

    .line 54
    aput-object v2, p3, v0

    .line 55
    aput-object v2, p3, v3

    .line 56
    throw p0

    .line 57
    :catch_0
    aput-object v2, p3, v0

    .line 58
    aput-object v2, p3, v3

    :goto_6
    move-object v1, v2

    :cond_16
    if-eqz v1, :cond_19

    .line 59
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 60
    instance-of p1, p0, Landroid/content/ContextWrapper;

    if-eqz p1, :cond_19

    .line 61
    sget-object p1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    .line 62
    invoke-static {v1}, Ly0/j0;->a(Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_17

    goto :goto_7

    .line 63
    :cond_17
    sget-object p1, Lf/p0;->c:[I

    invoke-virtual {p0, p4, p1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p0

    .line 64
    invoke-virtual {p0, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_18

    .line 65
    new-instance p2, Lf/o0;

    invoke-direct {p2, v1, p1}, Lf/o0;-><init>(Landroid/view/View;Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    :cond_18
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    :cond_19
    :goto_7
    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7404ceea -> :sswitch_c
        -0x56c015e7 -> :sswitch_b
        -0x503aa7ad -> :sswitch_a
        -0x37f7066e -> :sswitch_9
        -0x37e04bb3 -> :sswitch_8
        -0x1440b607 -> :sswitch_7
        0x2e46a6ed -> :sswitch_6
        0x2fa453c6 -> :sswitch_5
        0x431b5280 -> :sswitch_4
        0x5445f9ba -> :sswitch_3
        0x5f7507c3 -> :sswitch_2
        0x63577677 -> :sswitch_1
        0x77471352 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    .line 67
    invoke-virtual {p0, v0, p1, p2, p3}, Lf/l0;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final p(Ljava/lang/CharSequence;)V
    .locals 1

    iput-object p1, p0, Lf/l0;->w:Ljava/lang/CharSequence;

    iget-object v0, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Landroidx/appcompat/widget/e1;->setWindowTitle(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lf/l0;->u:Lf/b;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lf/b;->w(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lf/l0;->H:Landroid/widget/TextView;

    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final q(Lj/b;)Lj/c;
    .locals 10

    if-eqz p1, :cond_16

    iget-object v0, p0, Lf/l0;->A:Lj/c;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lj/c;->a()V

    :cond_0
    new-instance v0, Lf/b0;

    invoke-direct {v0, p0, p1}, Lf/b0;-><init>(Lf/l0;Lj/b;)V

    invoke-virtual {p0}, Lf/l0;->E()V

    iget-object p1, p0, Lf/l0;->u:Lf/b;

    iget-object v1, p0, Lf/l0;->t:Lf/s;

    if-eqz p1, :cond_1

    invoke-virtual {p1, v0}, Lf/b;->x(Lf/b0;)Lj/c;

    move-result-object p1

    iput-object p1, p0, Lf/l0;->A:Lj/c;

    if-eqz p1, :cond_1

    if-eqz v1, :cond_1

    invoke-interface {v1, p1}, Lf/s;->onSupportActionModeStarted(Lj/c;)V

    :cond_1
    iget-object p1, p0, Lf/l0;->A:Lj/c;

    if-nez p1, :cond_15

    iget-object p1, p0, Lf/l0;->E:Ly0/j1;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ly0/j1;->b()V

    :cond_2
    iget-object p1, p0, Lf/l0;->A:Lj/c;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lj/c;->a()V

    :cond_3
    const/4 p1, 0x0

    if-eqz v1, :cond_4

    iget-boolean v2, p0, Lf/l0;->W:Z

    if-nez v2, :cond_4

    :try_start_0
    invoke-interface {v1, v0}, Lf/s;->onWindowStartingSupportActionMode(Lj/b;)Lj/c;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/AbstractMethodError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_4
    move-object v2, p1

    :goto_0
    if-eqz v2, :cond_5

    iput-object v2, p0, Lf/l0;->A:Lj/c;

    goto/16 :goto_7

    :cond_5
    iget-object v2, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_d

    iget-boolean v2, p0, Lf/l0;->O:Z

    iget-object v5, p0, Lf/l0;->q:Landroid/content/Context;

    if-eqz v2, :cond_7

    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v5}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v6

    const v7, 0x7f04000c

    invoke-virtual {v6, v7, v2, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v7, v2, Landroid/util/TypedValue;->resourceId:I

    if-eqz v7, :cond_6

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    iget v6, v2, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v7, v6, v3}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    new-instance v6, Lj/f;

    invoke-direct {v6, v5, v4}, Lj/f;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v6}, Lj/f;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v5

    invoke-virtual {v5, v7}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    move-object v5, v6

    :cond_6
    new-instance v6, Landroidx/appcompat/widget/ActionBarContextView;

    invoke-direct {v6, v5, p1}, Landroidx/appcompat/widget/ActionBarContextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v6, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    new-instance v6, Landroid/widget/PopupWindow;

    const v7, 0x7f04001b

    invoke-direct {v6, v5, p1, v7}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v6, p0, Lf/l0;->C:Landroid/widget/PopupWindow;

    const/4 v7, 0x2

    invoke-static {v6, v7}, Lc1/o;->d(Landroid/widget/PopupWindow;I)V

    iget-object v6, p0, Lf/l0;->C:Landroid/widget/PopupWindow;

    iget-object v7, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v6, v7}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    iget-object v6, p0, Lf/l0;->C:Landroid/widget/PopupWindow;

    const/4 v7, -0x1

    invoke-virtual {v6, v7}, Landroid/widget/PopupWindow;->setWidth(I)V

    invoke-virtual {v5}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v6

    const v7, 0x7f040006

    invoke-virtual {v6, v7, v2, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v2, v2, Landroid/util/TypedValue;->data:I

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result v2

    iget-object v5, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v5, v2}, Landroidx/appcompat/widget/ActionBarContextView;->setContentHeight(I)V

    iget-object v2, p0, Lf/l0;->C:Landroid/widget/PopupWindow;

    const/4 v5, -0x2

    invoke-virtual {v2, v5}, Landroid/widget/PopupWindow;->setHeight(I)V

    new-instance v2, Lf/x;

    invoke-direct {v2, p0, v3}, Lf/x;-><init>(Lf/l0;I)V

    iput-object v2, p0, Lf/l0;->D:Lf/x;

    goto/16 :goto_4

    :cond_7
    iget-object v2, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "collapsing_toolbar"

    const-string v9, "id"

    invoke-virtual {v6, v8, v9, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    iget-object v7, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    invoke-virtual {v7, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    if-nez v6, :cond_8

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const-string v7, "sesl_toolbar_container"

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v7, v9, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    iget-object v6, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    invoke-virtual {v6, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    :cond_8
    const v2, 0x7f0a005b

    if-nez v6, :cond_9

    iget-object v6, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    invoke-virtual {v6, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/appcompat/widget/ViewStubCompat;

    goto :goto_1

    :cond_9
    iget-boolean v7, p0, Lf/l0;->N:Z

    if-eqz v7, :cond_a

    iget-object v6, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    invoke-virtual {v6, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/appcompat/widget/ViewStubCompat;

    goto :goto_1

    :cond_a
    invoke-virtual {v6, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/appcompat/widget/ViewStubCompat;

    :goto_1
    if-eqz v2, :cond_d

    invoke-virtual {p0}, Lf/l0;->E()V

    iget-object v6, p0, Lf/l0;->u:Lf/b;

    if-eqz v6, :cond_b

    invoke-virtual {v6}, Lf/b;->e()Landroid/content/Context;

    move-result-object v6

    goto :goto_2

    :cond_b
    move-object v6, p1

    :goto_2
    if-nez v6, :cond_c

    goto :goto_3

    :cond_c
    move-object v5, v6

    :goto_3
    invoke-static {v5}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroidx/appcompat/widget/ViewStubCompat;->setLayoutInflater(Landroid/view/LayoutInflater;)V

    invoke-virtual {v2}, Landroidx/appcompat/widget/ViewStubCompat;->a()Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/appcompat/widget/ActionBarContextView;

    iput-object v2, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    :cond_d
    :goto_4
    iget-object v2, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    if-eqz v2, :cond_13

    iget-object v2, p0, Lf/l0;->E:Ly0/j1;

    if-eqz v2, :cond_e

    invoke-virtual {v2}, Ly0/j1;->b()V

    :cond_e
    iget-object v2, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v2}, Landroidx/appcompat/widget/ActionBarContextView;->h()V

    new-instance v2, Lj/g;

    iget-object v5, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-direct {v2, v5, v6, v0}, Lj/g;-><init>(Landroid/content/Context;Landroidx/appcompat/widget/ActionBarContextView;Lj/b;)V

    iget-object v5, v2, Lj/g;->n:Lk/l;

    invoke-virtual {v0, v2, v5}, Lf/b0;->c(Lj/c;Lk/l;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {v2}, Lj/g;->g()V

    iget-object p1, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v2}, Landroidx/appcompat/widget/ActionBarContextView;->f(Lj/c;)V

    iput-object v2, p0, Lf/l0;->A:Lj/c;

    iget-boolean p1, p0, Lf/l0;->F:Z

    if-eqz p1, :cond_f

    iget-object p1, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    if-eqz p1, :cond_f

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ly0/n0;->c(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_f

    move p1, v3

    goto :goto_5

    :cond_f
    move p1, v4

    :goto_5
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_10

    iget-object p1, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-static {p1}, Ly0/y0;->a(Landroid/view/View;)Ly0/j1;

    move-result-object p1

    invoke-virtual {p1, v0}, Ly0/j1;->a(F)V

    iput-object p1, p0, Lf/l0;->E:Ly0/j1;

    new-instance v0, Lf/a0;

    invoke-direct {v0, v3, p0}, Lf/a0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Ly0/j1;->d(Ly0/k1;)V

    goto :goto_6

    :cond_10
    iget-object p1, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v4}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    iget-object p1, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of p1, p1, Landroid/view/View;

    if-eqz p1, :cond_11

    iget-object p1, p0, Lf/l0;->B:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ly0/o0;->c(Landroid/view/View;)V

    :cond_11
    :goto_6
    iget-object p1, p0, Lf/l0;->C:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_13

    iget-object p1, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lf/l0;->D:Lf/x;

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_7

    :cond_12
    iput-object p1, p0, Lf/l0;->A:Lj/c;

    :cond_13
    :goto_7
    iget-object p1, p0, Lf/l0;->A:Lj/c;

    if-eqz p1, :cond_14

    if-eqz v1, :cond_14

    invoke-interface {v1, p1}, Lf/s;->onSupportActionModeStarted(Lj/c;)V

    :cond_14
    invoke-virtual {p0}, Lf/l0;->L()V

    iget-object p1, p0, Lf/l0;->A:Lj/c;

    iput-object p1, p0, Lf/l0;->A:Lj/c;

    :cond_15
    invoke-virtual {p0}, Lf/l0;->L()V

    iget-object p0, p0, Lf/l0;->A:Lj/c;

    return-object p0

    :cond_16
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ActionMode callback can not be null."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final r(ZZ)Z
    .locals 18

    move-object/from16 v1, p0

    iget-boolean v0, v1, Lf/l0;->W:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    return v2

    :cond_0
    const/16 v0, -0x64

    iget v3, v1, Lf/l0;->Y:I

    if-eq v3, v0, :cond_1

    goto :goto_0

    :cond_1
    sget v3, Lf/w;->h:I

    :goto_0
    iget-object v4, v1, Lf/l0;->q:Landroid/content/Context;

    invoke-virtual {v1, v4, v3}, Lf/l0;->F(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, 0x0

    invoke-static {v4, v5, v6, v2}, Lf/l0;->w(Landroid/content/Context;ILandroid/content/res/Configuration;Z)Landroid/content/res/Configuration;

    move-result-object v7

    iget-boolean v0, v1, Lf/l0;->b0:Z

    const-string v8, "AppCompatDelegate"

    iget-object v9, v1, Lf/l0;->p:Ljava/lang/Object;

    const/4 v10, 0x1

    if-nez v0, :cond_3

    instance-of v0, v9, Landroid/app/Activity;

    if-eqz v0, :cond_3

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    if-nez v0, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    :try_start_0
    new-instance v11, Landroid/content/ComponentName;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    invoke-direct {v11, v4, v12}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v12, 0x100c0000

    invoke-virtual {v0, v11, v12}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    if-eqz v0, :cond_3

    iget v0, v0, Landroid/content/pm/ActivityInfo;->configChanges:I

    iput v0, v1, Lf/l0;->a0:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v11, "Exception while getting ActivityInfo"

    invoke-static {v8, v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iput v2, v1, Lf/l0;->a0:I

    :cond_3
    :goto_1
    iput-boolean v10, v1, Lf/l0;->b0:Z

    iget v0, v1, Lf/l0;->a0:I

    :goto_2
    iget-object v11, v1, Lf/l0;->X:Landroid/content/res/Configuration;

    if-nez v11, :cond_4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v11

    :cond_4
    iget v12, v11, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v12, v12, 0x30

    iget v7, v7, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v7, v7, 0x30

    invoke-static {v11}, Lf/c0;->b(Landroid/content/res/Configuration;)Lu0/j;

    move-result-object v11

    if-eq v12, v7, :cond_5

    const/16 v13, 0x200

    goto :goto_3

    :cond_5
    move v13, v2

    :goto_3
    not-int v14, v0

    and-int/2addr v14, v13

    const/16 v16, 0x4

    if-eqz v14, :cond_a

    if-eqz p1, :cond_a

    iget-boolean v14, v1, Lf/l0;->U:Z

    if-eqz v14, :cond_a

    sget-boolean v14, Lf/l0;->q0:Z

    if-nez v14, :cond_6

    iget-boolean v6, v1, Lf/l0;->V:Z

    if-eqz v6, :cond_a

    :cond_6
    instance-of v6, v9, Landroid/app/Activity;

    if-eqz v6, :cond_a

    move-object v6, v9

    check-cast v6, Landroid/app/Activity;

    invoke-virtual {v6}, Landroid/app/Activity;->isChild()Z

    move-result v17

    if-nez v17, :cond_a

    const/16 v15, 0xc

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v15, v2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v15, v10

    const/4 v12, 0x2

    aput-object v11, v15, v12

    const/4 v11, 0x3

    const/4 v12, 0x0

    aput-object v12, v15, v11

    and-int/lit16 v11, v0, 0x200

    if-eqz v11, :cond_7

    move v11, v10

    goto :goto_4

    :cond_7
    move v11, v2

    :goto_4
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    aput-object v11, v15, v16

    and-int/lit8 v11, v0, 0x4

    if-eqz v11, :cond_8

    move v11, v10

    goto :goto_5

    :cond_8
    move v11, v2

    :goto_5
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    const/4 v12, 0x5

    aput-object v11, v15, v12

    and-int/lit16 v11, v0, 0x2000

    if-eqz v11, :cond_9

    move v11, v10

    goto :goto_6

    :cond_9
    move v11, v2

    :goto_6
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    const/4 v12, 0x6

    aput-object v11, v15, v12

    iget-boolean v11, v1, Lf/l0;->U:Z

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    const/4 v12, 0x7

    aput-object v11, v15, v12

    iget-boolean v11, v1, Lf/l0;->V:Z

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    const/16 v12, 0x8

    aput-object v11, v15, v12

    const/16 v11, 0x9

    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    aput-object v12, v15, v11

    const/16 v11, 0xa

    aput-object v9, v15, v11

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v11

    const/16 v12, 0xb

    aput-object v11, v15, v12

    const-string v11, "updateAppConfiguration attempting to recreate Activity [currentNightMode:%s, newNightMode:%s, currentLocales:%s, newLocales:%s, activityHandlingNightModeChanges:%s, activityHandlingLocalesChanges:%s, activityHandlingLayoutDirectionChanges:%s, baseContextAttached:%s, created:%s, canReturnDifferentContext:%s, host:%s], application configuration [%s]"

    invoke-static {v11, v15}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v8, Ln0/g;->a:Ljava/lang/Object;

    invoke-virtual {v6}, Landroid/app/Activity;->recreate()V

    move v6, v10

    goto :goto_7

    :cond_a
    move v6, v2

    :goto_7
    if-nez v6, :cond_e

    if-eqz v13, :cond_e

    and-int/2addr v0, v13

    if-ne v0, v13, :cond_b

    move v2, v10

    :cond_b
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v6, Landroid/content/res/Configuration;

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v8

    invoke-direct {v6, v8}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v8

    iget v8, v8, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v8, v8, -0x31

    or-int/2addr v7, v8

    iput v7, v6, Landroid/content/res/Configuration;->uiMode:I

    const/4 v7, 0x0

    invoke-virtual {v0, v6, v7}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    iget v0, v1, Lf/l0;->Z:I

    if-eqz v0, :cond_c

    invoke-virtual {v4, v0}, Landroid/content/Context;->setTheme(I)V

    invoke-virtual {v4}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    iget v7, v1, Lf/l0;->Z:I

    invoke-virtual {v0, v7, v10}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_c
    if-eqz v2, :cond_f

    instance-of v0, v9, Landroid/app/Activity;

    if-eqz v0, :cond_f

    move-object v0, v9

    check-cast v0, Landroid/app/Activity;

    instance-of v2, v0, Landroidx/lifecycle/LifecycleOwner;

    if-eqz v2, :cond_d

    move-object v2, v0

    check-cast v2, Landroidx/lifecycle/LifecycleOwner;

    invoke-interface {v2}, Landroidx/lifecycle/LifecycleOwner;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v2

    sget-object v7, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v2, v7}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-virtual {v0, v6}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    goto :goto_8

    :cond_d
    iget-boolean v2, v1, Lf/l0;->V:Z

    if-eqz v2, :cond_f

    iget-boolean v2, v1, Lf/l0;->W:Z

    if-nez v2, :cond_f

    invoke-virtual {v0, v6}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    goto :goto_8

    :cond_e
    move v10, v6

    :cond_f
    :goto_8
    if-eqz v10, :cond_11

    instance-of v0, v9, Landroidx/appcompat/app/a;

    if-eqz v0, :cond_11

    and-int/lit16 v0, v13, 0x200

    if-eqz v0, :cond_10

    move-object v0, v9

    check-cast v0, Landroidx/appcompat/app/a;

    invoke-virtual {v0, v5}, Landroidx/appcompat/app/a;->onNightModeChanged(I)V

    :cond_10
    and-int/lit8 v0, v13, 0x4

    if-eqz v0, :cond_11

    check-cast v9, Landroidx/appcompat/app/a;

    const/4 v2, 0x0

    invoke-virtual {v9, v2}, Landroidx/appcompat/app/a;->onLocalesChanged(Lu0/j;)V

    :cond_11
    if-nez v3, :cond_12

    invoke-virtual {v1, v4}, Lf/l0;->B(Landroid/content/Context;)Lf/i0;

    move-result-object v0

    invoke-virtual {v0}, Lf/i0;->j()V

    goto :goto_9

    :cond_12
    iget-object v0, v1, Lf/l0;->c0:Lf/g0;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lf/i0;->a()V

    :cond_13
    :goto_9
    const/4 v0, 0x3

    if-ne v3, v0, :cond_15

    iget-object v0, v1, Lf/l0;->d0:Lf/g0;

    if-nez v0, :cond_14

    new-instance v0, Lf/g0;

    invoke-direct {v0, v1, v4}, Lf/g0;-><init>(Lf/l0;Landroid/content/Context;)V

    iput-object v0, v1, Lf/l0;->d0:Lf/g0;

    :cond_14
    iget-object v0, v1, Lf/l0;->d0:Lf/g0;

    invoke-virtual {v0}, Lf/i0;->j()V

    goto :goto_a

    :cond_15
    iget-object v0, v1, Lf/l0;->d0:Lf/g0;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lf/i0;->a()V

    :cond_16
    :goto_a
    return v10
.end method

.method public final s(Landroid/view/Window;)V
    .locals 7

    iget-object v0, p0, Lf/l0;->r:Landroid/view/Window;

    const-string v1, "AppCompat has already installed itself into the Window"

    if-nez v0, :cond_6

    invoke-virtual {p1}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    instance-of v2, v0, Lf/f0;

    if-nez v2, :cond_5

    new-instance v1, Lf/f0;

    invoke-direct {v1, p0, v0}, Lf/f0;-><init>(Lf/l0;Landroid/view/Window$Callback;)V

    iput-object v1, p0, Lf/l0;->s:Lf/f0;

    invoke-virtual {p1, v1}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    sget-object v0, Lf/l0;->p0:[I

    iget-object v1, p0, Lf/l0;->q:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v0, v3, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {}, Landroidx/appcompat/widget/v;->a()Landroidx/appcompat/widget/v;

    move-result-object v4

    monitor-enter v4

    :try_start_0
    iget-object v5, v4, Landroidx/appcompat/widget/v;->a:Landroidx/appcompat/widget/h2;

    const/4 v6, 0x1

    invoke-virtual {v5, v1, v3, v6}, Landroidx/appcompat/widget/h2;->d(Landroid/content/Context;IZ)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v4

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v4

    throw p0

    :cond_0
    move-object v1, v2

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {p1, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    iput-object p1, p0, Lf/l0;->r:Landroid/view/Window;

    iget-object p1, p0, Lf/l0;->l0:Landroid/window/OnBackInvokedDispatcher;

    if-nez p1, :cond_4

    if-eqz p1, :cond_2

    iget-object v0, p0, Lf/l0;->m0:Landroid/window/OnBackInvokedCallback;

    if-eqz v0, :cond_2

    invoke-static {p1, v0}, Lf/e0;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v2, p0, Lf/l0;->m0:Landroid/window/OnBackInvokedCallback;

    :cond_2
    iget-object p1, p0, Lf/l0;->p:Ljava/lang/Object;

    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_3

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {p1}, Lf/e0;->a(Landroid/app/Activity;)Landroid/window/OnBackInvokedDispatcher;

    move-result-object p1

    iput-object p1, p0, Lf/l0;->l0:Landroid/window/OnBackInvokedDispatcher;

    goto :goto_1

    :cond_3
    iput-object v2, p0, Lf/l0;->l0:Landroid/window/OnBackInvokedDispatcher;

    :goto_1
    invoke-virtual {p0}, Lf/l0;->L()V

    :cond_4
    return-void

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final t(ILf/k0;Lk/l;)V
    .locals 2

    if-nez p3, :cond_1

    if-nez p2, :cond_0

    if-ltz p1, :cond_0

    iget-object v0, p0, Lf/l0;->R:[Lf/k0;

    array-length v1, v0

    if-ge p1, v1, :cond_0

    aget-object p2, v0, p1

    :cond_0
    if-eqz p2, :cond_1

    iget-object p3, p2, Lf/k0;->h:Lk/l;

    :cond_1
    if-eqz p2, :cond_2

    iget-boolean p2, p2, Lf/k0;->m:Z

    if-nez p2, :cond_2

    return-void

    :cond_2
    iget-boolean p2, p0, Lf/l0;->W:Z

    if-nez p2, :cond_3

    iget-object p2, p0, Lf/l0;->s:Lf/f0;

    iget-object p0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {p0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iput-boolean v0, p2, Lf/f0;->k:Z

    invoke-interface {p0, p1, p3}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-boolean v1, p2, Lf/f0;->k:Z

    goto :goto_0

    :catchall_0
    move-exception p0

    iput-boolean v1, p2, Lf/f0;->k:Z

    throw p0

    :cond_3
    :goto_0
    return-void
.end method

.method public final u(Lk/l;)V
    .locals 2

    iget-boolean v0, p0, Lf/l0;->Q:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lf/l0;->Q:Z

    iget-object v0, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    check-cast v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    iget-object v0, v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k:Landroidx/appcompat/widget/f1;

    check-cast v0, Landroidx/appcompat/widget/s4;

    iget-object v0, v0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v0, :cond_1

    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->z:Landroidx/appcompat/widget/n;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroidx/appcompat/widget/n;->h()Z

    iget-object v0, v0, Landroidx/appcompat/widget/n;->z:Landroidx/appcompat/widget/i;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lk/x;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, v0, Lk/x;->j:Lk/e0;

    invoke-virtual {v0}, Lk/e0;->dismiss()V

    :cond_1
    invoke-virtual {p0}, Lf/l0;->D()Landroid/view/Window$Callback;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-boolean v1, p0, Lf/l0;->W:Z

    if-nez v1, :cond_2

    const/16 v1, 0x6c

    invoke-interface {v0, v1, p1}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    :cond_2
    const/4 p1, 0x0

    iput-boolean p1, p0, Lf/l0;->Q:Z

    return-void
.end method

.method public final v(Lf/k0;Z)V
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_2

    iget v2, p1, Lf/k0;->a:I

    if-nez v2, :cond_2

    iget-object v2, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    if-eqz v2, :cond_2

    check-cast v2, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {v2}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    iget-object v2, v2, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k:Landroidx/appcompat/widget/f1;

    check-cast v2, Landroidx/appcompat/widget/s4;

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

    move v2, v0

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    if-eqz v2, :cond_2

    iget-object p1, p1, Lf/k0;->h:Lk/l;

    invoke-virtual {p0, p1}, Lf/l0;->u(Lk/l;)V

    return-void

    :cond_2
    iget-object v2, p0, Lf/l0;->q:Landroid/content/Context;

    const-string v3, "window"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    iget-boolean v4, p1, Lf/k0;->m:Z

    if-eqz v4, :cond_4

    iget-object v4, p1, Lf/k0;->e:Lf/j0;

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, p1, Lf/k0;->e:Lf/j0;

    invoke-interface {v2, v4}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V

    :cond_3
    if-eqz p2, :cond_4

    iget p2, p1, Lf/k0;->a:I

    invoke-virtual {p0, p2, p1, v3}, Lf/l0;->t(ILf/k0;Lk/l;)V

    :cond_4
    iput-boolean v1, p1, Lf/k0;->k:Z

    iput-boolean v1, p1, Lf/k0;->l:Z

    iput-boolean v1, p1, Lf/k0;->m:Z

    iput-object v3, p1, Lf/k0;->f:Landroid/view/View;

    iput-boolean v0, p1, Lf/k0;->n:Z

    iget-object p2, p0, Lf/l0;->S:Lf/k0;

    if-ne p2, p1, :cond_5

    iput-object v3, p0, Lf/l0;->S:Lf/k0;

    :cond_5
    iget p1, p1, Lf/k0;->a:I

    if-nez p1, :cond_6

    invoke-virtual {p0}, Lf/l0;->L()V

    :cond_6
    return-void
.end method

.method public final x(Landroid/view/KeyEvent;)Z
    .locals 6

    iget-object v0, p0, Lf/l0;->p:Ljava/lang/Object;

    instance-of v1, v0, Ly0/i;

    if-nez v1, :cond_0

    instance-of v0, v0, Lf/n0;

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x52

    if-ne v0, v3, :cond_2

    iget-object v0, p0, Lf/l0;->s:Lf/f0;

    iget-object v4, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {v4}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    iput-boolean v1, v0, Lf/f0;->j:Z

    invoke-interface {v4, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-boolean v2, v0, Lf/f0;->j:Z

    if-eqz v4, :cond_2

    return v1

    :catchall_0
    move-exception p0

    iput-boolean v2, v0, Lf/f0;->j:Z

    throw p0

    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v4

    if-nez v4, :cond_3

    move v4, v1

    goto :goto_0

    :cond_3
    move v4, v2

    :goto_0
    const/4 v5, 0x4

    if-eqz v4, :cond_7

    if-eq v0, v5, :cond_5

    if-eq v0, v3, :cond_4

    goto/16 :goto_c

    :cond_4
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_18

    invoke-virtual {p0, v2}, Lf/l0;->C(I)Lf/k0;

    move-result-object v0

    iget-boolean v2, v0, Lf/k0;->m:Z

    if-nez v2, :cond_18

    invoke-virtual {p0, v0, p1}, Lf/l0;->J(Lf/k0;Landroid/view/KeyEvent;)Z

    goto/16 :goto_d

    :cond_5
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getFlags()I

    move-result p1

    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_6

    goto :goto_1

    :cond_6
    move v1, v2

    :goto_1
    iput-boolean v1, p0, Lf/l0;->T:Z

    goto/16 :goto_c

    :cond_7
    if-eq v0, v5, :cond_16

    if-eq v0, v3, :cond_8

    goto/16 :goto_c

    :cond_8
    iget-object v0, p0, Lf/l0;->A:Lj/c;

    if-eqz v0, :cond_9

    goto/16 :goto_d

    :cond_9
    invoke-virtual {p0, v2}, Lf/l0;->C(I)Lf/k0;

    move-result-object v0

    iget-object v3, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    iget-object v4, p0, Lf/l0;->q:Landroid/content/Context;

    if-eqz v3, :cond_10

    check-cast v3, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {v3}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    iget-object v3, v3, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k:Landroidx/appcompat/widget/f1;

    check-cast v3, Landroidx/appcompat/widget/s4;

    iget-object v3, v3, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_a

    iget-object v3, v3, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v3, :cond_a

    iget-boolean v3, v3, Landroidx/appcompat/widget/ActionMenuView;->y:Z

    if-eqz v3, :cond_a

    move v3, v1

    goto :goto_2

    :cond_a
    move v3, v2

    :goto_2
    if-eqz v3, :cond_10

    invoke-static {v4}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    move-result v3

    if-nez v3, :cond_10

    iget-object v3, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    check-cast v3, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {v3}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    iget-object v3, v3, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k:Landroidx/appcompat/widget/f1;

    check-cast v3, Landroidx/appcompat/widget/s4;

    iget-object v3, v3, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v3, v3, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v3, :cond_c

    iget-object v3, v3, Landroidx/appcompat/widget/ActionMenuView;->z:Landroidx/appcompat/widget/n;

    if-eqz v3, :cond_b

    invoke-virtual {v3}, Landroidx/appcompat/widget/n;->j()Z

    move-result v3

    if-eqz v3, :cond_b

    move v3, v1

    goto :goto_3

    :cond_b
    move v3, v2

    :goto_3
    if-eqz v3, :cond_c

    move v3, v1

    goto :goto_4

    :cond_c
    move v3, v2

    :goto_4
    if-nez v3, :cond_e

    iget-boolean v3, p0, Lf/l0;->W:Z

    if-nez v3, :cond_13

    invoke-virtual {p0, v0, p1}, Lf/l0;->J(Lf/k0;Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_13

    iget-object p0, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    check-cast p0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {p0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    iget-object p0, p0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k:Landroidx/appcompat/widget/f1;

    check-cast p0, Landroidx/appcompat/widget/s4;

    iget-object p0, p0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz p0, :cond_13

    iget-object p0, p0, Landroidx/appcompat/widget/ActionMenuView;->z:Landroidx/appcompat/widget/n;

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Landroidx/appcompat/widget/n;->l()Z

    move-result p0

    if-eqz p0, :cond_d

    move p0, v1

    goto :goto_5

    :cond_d
    move p0, v2

    :goto_5
    if-eqz p0, :cond_13

    :goto_6
    goto :goto_9

    :cond_e
    iget-object p0, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    check-cast p0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {p0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k()V

    iget-object p0, p0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->k:Landroidx/appcompat/widget/f1;

    check-cast p0, Landroidx/appcompat/widget/s4;

    iget-object p0, p0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz p0, :cond_13

    iget-object p0, p0, Landroidx/appcompat/widget/ActionMenuView;->z:Landroidx/appcompat/widget/n;

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Landroidx/appcompat/widget/n;->h()Z

    move-result p0

    if-eqz p0, :cond_f

    move p0, v1

    goto :goto_7

    :cond_f
    move p0, v2

    :goto_7
    if-eqz p0, :cond_13

    goto :goto_6

    :cond_10
    iget-boolean v3, v0, Lf/k0;->m:Z

    if-nez v3, :cond_14

    iget-boolean v5, v0, Lf/k0;->l:Z

    if-eqz v5, :cond_11

    goto :goto_a

    :cond_11
    iget-boolean v3, v0, Lf/k0;->k:Z

    if-eqz v3, :cond_13

    iget-boolean v3, v0, Lf/k0;->o:Z

    if-eqz v3, :cond_12

    iput-boolean v2, v0, Lf/k0;->k:Z

    invoke-virtual {p0, v0, p1}, Lf/l0;->J(Lf/k0;Landroid/view/KeyEvent;)Z

    move-result v3

    goto :goto_8

    :cond_12
    move v3, v1

    :goto_8
    if-eqz v3, :cond_13

    invoke-virtual {p0, v0, p1}, Lf/l0;->H(Lf/k0;Landroid/view/KeyEvent;)V

    :goto_9
    move p0, v1

    goto :goto_b

    :cond_13
    move p0, v2

    goto :goto_b

    :cond_14
    :goto_a
    invoke-virtual {p0, v0, v1}, Lf/l0;->v(Lf/k0;Z)V

    move p0, v3

    :goto_b
    if-eqz p0, :cond_18

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string p1, "audio"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    if-eqz p0, :cond_15

    invoke-virtual {p0, v2}, Landroid/media/AudioManager;->playSoundEffect(I)V

    goto :goto_d

    :cond_15
    const-string p0, "AppCompatDelegate"

    const-string p1, "Couldn\'t get audio manager"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d

    :cond_16
    invoke-virtual {p0}, Lf/l0;->G()Z

    move-result p0

    if-eqz p0, :cond_17

    goto :goto_d

    :cond_17
    :goto_c
    move v1, v2

    :cond_18
    :goto_d
    return v1
.end method

.method public final y(I)V
    .locals 3

    invoke-virtual {p0, p1}, Lf/l0;->C(I)Lf/k0;

    move-result-object v0

    iget-object v1, v0, Lf/k0;->h:Lk/l;

    if-eqz v1, :cond_1

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, v0, Lf/k0;->h:Lk/l;

    invoke-virtual {v2, v1}, Lk/l;->t(Landroid/os/Bundle;)V

    invoke-virtual {v1}, Landroid/os/BaseBundle;->size()I

    move-result v2

    if-lez v2, :cond_0

    iput-object v1, v0, Lf/k0;->p:Landroid/os/Bundle;

    :cond_0
    iget-object v1, v0, Lf/k0;->h:Lk/l;

    invoke-virtual {v1}, Lk/l;->w()V

    iget-object v1, v0, Lf/k0;->h:Lk/l;

    invoke-virtual {v1}, Lk/l;->clear()V

    :cond_1
    const/4 v1, 0x1

    iput-boolean v1, v0, Lf/k0;->o:Z

    iput-boolean v1, v0, Lf/k0;->n:Z

    const/16 v0, 0x6c

    if-eq p1, v0, :cond_2

    if-nez p1, :cond_3

    :cond_2
    iget-object p1, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lf/l0;->C(I)Lf/k0;

    move-result-object v0

    iput-boolean p1, v0, Lf/k0;->k:Z

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lf/l0;->J(Lf/k0;Landroid/view/KeyEvent;)Z

    :cond_3
    return-void
.end method

.method public final z()V
    .locals 11

    iget-boolean v0, p0, Lf/l0;->F:Z

    if-nez v0, :cond_1c

    sget-object v0, Ld/a;->j:[I

    iget-object v1, p0, Lf/l0;->q:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v2

    const/16 v3, 0x91

    invoke-virtual {v2, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v4

    if-eqz v4, :cond_1b

    const/16 v4, 0x9a

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    const/4 v6, 0x1

    if-eqz v4, :cond_0

    invoke-virtual {p0, v6}, Lf/l0;->l(I)Z

    goto :goto_0

    :cond_0
    invoke-virtual {v2, v3, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    if-eqz v3, :cond_1

    const/16 v3, 0x6c

    invoke-virtual {p0, v3}, Lf/l0;->l(I)Z

    :cond_1
    :goto_0
    const/16 v3, 0x92

    invoke-virtual {v2, v3, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    const/16 v4, 0x6d

    if-eqz v3, :cond_2

    invoke-virtual {p0, v4}, Lf/l0;->l(I)Z

    :cond_2
    const/16 v3, 0x93

    invoke-virtual {v2, v3, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    if-eqz v3, :cond_3

    const/16 v3, 0xa

    invoke-virtual {p0, v3}, Lf/l0;->l(I)Z

    :cond_3
    invoke-virtual {v2, v6, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    iput-boolean v3, p0, Lf/l0;->O:Z

    const/16 v3, 0x56

    invoke-virtual {v2, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {v2, v3, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    iput-boolean v3, p0, Lf/l0;->n0:Z

    :cond_4
    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0}, Lf/l0;->A()V

    iget-object v2, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    iget-boolean v3, p0, Lf/l0;->P:Z

    const/4 v7, 0x0

    if-nez v3, :cond_a

    iget-boolean v3, p0, Lf/l0;->O:Z

    if-eqz v3, :cond_5

    const v3, 0x7f0d0180

    invoke-virtual {v2, v3, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    iput-boolean v5, p0, Lf/l0;->M:Z

    iput-boolean v5, p0, Lf/l0;->L:Z

    goto/16 :goto_2

    :cond_5
    iget-boolean v2, p0, Lf/l0;->L:Z

    if-eqz v2, :cond_9

    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    const v8, 0x7f04000c

    invoke-virtual {v3, v8, v2, v6}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v3, v2, Landroid/util/TypedValue;->resourceId:I

    if-eqz v3, :cond_6

    new-instance v3, Lj/f;

    iget v2, v2, Landroid/util/TypedValue;->resourceId:I

    invoke-direct {v3, v1, v2}, Lj/f;-><init>(Landroid/content/Context;I)V

    goto :goto_1

    :cond_6
    move-object v3, v1

    :goto_1
    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0d01a1

    invoke-virtual {v2, v3, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    const v3, 0x7f0a0186

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/widget/e1;

    iput-object v3, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    invoke-virtual {p0}, Lf/l0;->D()Landroid/view/Window$Callback;

    move-result-object v8

    invoke-interface {v3, v8}, Landroidx/appcompat/widget/e1;->setWindowCallback(Landroid/view/Window$Callback;)V

    iget-boolean v3, p0, Lf/l0;->M:Z

    if-eqz v3, :cond_7

    iget-object v3, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    check-cast v3, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {v3, v4}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->j(I)V

    :cond_7
    iget-boolean v3, p0, Lf/l0;->J:Z

    if-eqz v3, :cond_8

    iget-object v3, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    const/4 v4, 0x2

    check-cast v3, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {v3, v4}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->j(I)V

    :cond_8
    iget-boolean v3, p0, Lf/l0;->K:Z

    if-eqz v3, :cond_c

    iget-object v3, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    const/4 v4, 0x5

    check-cast v3, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    invoke-virtual {v3, v4}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->j(I)V

    goto :goto_2

    :cond_9
    move-object v2, v7

    goto :goto_2

    :cond_a
    iget-boolean v3, p0, Lf/l0;->N:Z

    if-eqz v3, :cond_b

    const v3, 0x7f0d01a0

    invoke-virtual {v2, v3, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    goto :goto_2

    :cond_b
    const v3, 0x7f0d019f

    invoke-virtual {v2, v3, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    :cond_c
    :goto_2
    if-eqz v2, :cond_1a

    new-instance v3, Lf/y;

    invoke-direct {v3, p0}, Lf/y;-><init>(Lf/l0;)V

    sget-object v4, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v2, v3}, Ly0/q0;->u(Landroid/view/View;Ly0/x;)V

    iget-object v3, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    if-nez v3, :cond_d

    const v3, 0x7f0a0603

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lf/l0;->H:Landroid/widget/TextView;

    :cond_d
    sget-object v3, Landroidx/appcompat/widget/y4;->a:Ljava/lang/reflect/Method;

    const-string v3, "Could not invoke makeOptionalFitsSystemWindows"

    const-string v4, "ViewUtils"

    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v9, "makeOptionalFitsSystemWindows"

    new-array v10, v5, [Ljava/lang/Class;

    invoke-virtual {v8, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/reflect/AccessibleObject;->isAccessible()Z

    move-result v9

    if-nez v9, :cond_e

    invoke-virtual {v8, v6}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    :cond_e
    new-array v9, v5, [Ljava/lang/Object;

    invoke-virtual {v8, v2, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v8

    invoke-static {v4, v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3

    :catch_1
    move-exception v8

    invoke-static {v4, v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3

    :catch_2
    const-string v3, "Could not find method makeOptionalFitsSystemWindows. Oh well..."

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    const v3, 0x7f0a004c

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/widget/ContentFrameLayout;

    iget-object v4, p0, Lf/l0;->r:Landroid/view/Window;

    const v8, 0x1020002

    invoke-virtual {v4, v8}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    if-eqz v4, :cond_10

    :goto_4
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    if-lez v9, :cond_f

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->removeViewAt(I)V

    invoke-virtual {v3, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_4

    :cond_f
    const/4 v9, -0x1

    invoke-virtual {v4, v9}, Landroid/view/View;->setId(I)V

    invoke-virtual {v3, v8}, Landroid/view/View;->setId(I)V

    instance-of v9, v4, Landroid/widget/FrameLayout;

    if-eqz v9, :cond_10

    check-cast v4, Landroid/widget/FrameLayout;

    invoke-virtual {v4, v7}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_10
    iget-object v4, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {v4, v2}, Landroid/view/Window;->setContentView(Landroid/view/View;)V

    new-instance v4, Lf/y;

    invoke-direct {v4, p0}, Lf/y;-><init>(Lf/l0;)V

    invoke-virtual {v3, v4}, Landroidx/appcompat/widget/ContentFrameLayout;->setAttachListener(Landroidx/appcompat/widget/d1;)V

    iput-object v2, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    iget-object v2, p0, Lf/l0;->p:Ljava/lang/Object;

    instance-of v3, v2, Landroid/app/Activity;

    if-eqz v3, :cond_11

    check-cast v2, Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    goto :goto_5

    :cond_11
    iget-object v2, p0, Lf/l0;->w:Ljava/lang/CharSequence;

    :goto_5
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_14

    iget-object v3, p0, Lf/l0;->x:Landroidx/appcompat/widget/e1;

    if-eqz v3, :cond_12

    invoke-interface {v3, v2}, Landroidx/appcompat/widget/e1;->setWindowTitle(Ljava/lang/CharSequence;)V

    goto :goto_6

    :cond_12
    iget-object v3, p0, Lf/l0;->u:Lf/b;

    if-eqz v3, :cond_13

    invoke-virtual {v3, v2}, Lf/b;->w(Ljava/lang/CharSequence;)V

    goto :goto_6

    :cond_13
    iget-object v3, p0, Lf/l0;->H:Landroid/widget/TextView;

    if-eqz v3, :cond_14

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_14
    :goto_6
    iget-object v2, p0, Lf/l0;->G:Landroid/view/ViewGroup;

    invoke-virtual {v2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/appcompat/widget/ContentFrameLayout;

    iget-object v3, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    invoke-virtual {v3}, Landroid/view/View;->getPaddingRight()I

    move-result v8

    invoke-virtual {v3}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    iget-object v9, v2, Landroidx/appcompat/widget/ContentFrameLayout;->m:Landroid/graphics/Rect;

    invoke-virtual {v9, v4, v7, v8, v3}, Landroid/graphics/Rect;->set(IIII)V

    sget-object v3, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v2}, Ly0/n0;->c(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_15

    invoke-virtual {v2}, Landroid/view/View;->requestLayout()V

    :cond_15
    invoke-virtual {v1, v0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v0

    const/16 v1, 0x98

    invoke-virtual {v2}, Landroidx/appcompat/widget/ContentFrameLayout;->getMinWidthMajor()Landroid/util/TypedValue;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    const/16 v1, 0x99

    invoke-virtual {v2}, Landroidx/appcompat/widget/ContentFrameLayout;->getMinWidthMinor()Landroid/util/TypedValue;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    const/16 v1, 0x96

    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_16

    invoke-virtual {v2}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedWidthMajor()Landroid/util/TypedValue;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    :cond_16
    const/16 v1, 0x97

    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-virtual {v2}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedWidthMinor()Landroid/util/TypedValue;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    :cond_17
    const/16 v1, 0x94

    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-virtual {v2}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedHeightMajor()Landroid/util/TypedValue;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    :cond_18
    const/16 v1, 0x95

    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_19

    invoke-virtual {v2}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedHeightMinor()Landroid/util/TypedValue;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    :cond_19
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {v2}, Landroid/view/View;->requestLayout()V

    iput-boolean v6, p0, Lf/l0;->F:Z

    invoke-virtual {p0, v5}, Lf/l0;->C(I)Lf/k0;

    move-result-object v0

    iget-boolean v1, p0, Lf/l0;->W:Z

    if-nez v1, :cond_1c

    iget-object v0, v0, Lf/k0;->h:Lk/l;

    if-nez v0, :cond_1c

    iget v0, p0, Lf/l0;->f0:I

    or-int/lit16 v0, v0, 0x1000

    iput v0, p0, Lf/l0;->f0:I

    iget-boolean v0, p0, Lf/l0;->e0:Z

    if-nez v0, :cond_1c

    iget-object v0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lf/l0;->g0:Lf/x;

    invoke-static {v0, v1}, Ly0/k0;->m(Landroid/view/View;Ljava/lang/Runnable;)V

    iput-boolean v6, p0, Lf/l0;->e0:Z

    goto :goto_7

    :cond_1a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AppCompat does not support the current theme features: { windowActionBar: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lf/l0;->L:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", windowActionBarOverlay: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lf/l0;->M:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", android:windowIsFloating: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lf/l0;->O:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", windowActionModeOverlay: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lf/l0;->N:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", windowNoTitle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lf/l0;->P:Z

    const-string v2, " }"

    invoke-static {v1, p0, v2}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1b
    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "createSubDecor: mContext = "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AppCompatDelegate"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "You need to use a Theme.AppCompat theme (or descendant) with this activity."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1c
    :goto_7
    return-void
.end method
