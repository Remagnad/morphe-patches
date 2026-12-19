.class public abstract Landroidx/appcompat/app/a;
.super Landroidx/fragment/app/d0;
.source "SourceFile"

# interfaces
.implements Lf/s;
.implements Ln0/t;


# static fields
.field private static final DELEGATE_TAG:Ljava/lang/String; = "androidx:appcompat"


# instance fields
.field private mDelegate:Lf/w;

.field private mResources:Landroid/content/res/Resources;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/d0;-><init>()V

    .line 2
    invoke-virtual {p0}, Landroidx/activity/i;->getSavedStateRegistry()Lh3/d;

    move-result-object v0

    new-instance v1, Lf/q;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p0}, Lf/q;-><init>(ILjava/lang/Object;)V

    const-string v3, "androidx:appcompat"

    invoke-virtual {v0, v3, v1}, Lh3/d;->c(Ljava/lang/String;Lh3/c;)V

    .line 3
    new-instance v0, Lf/r;

    invoke-direct {v0, p0, v2}, Lf/r;-><init>(Landroidx/activity/i;I)V

    invoke-virtual {p0, v0}, Landroidx/activity/i;->addOnContextAvailableListener(Lb/b;)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 3

    .line 4
    invoke-direct {p0, p1}, Landroidx/fragment/app/d0;-><init>(I)V

    .line 5
    invoke-virtual {p0}, Landroidx/activity/i;->getSavedStateRegistry()Lh3/d;

    move-result-object p1

    new-instance v0, Lf/q;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lf/q;-><init>(ILjava/lang/Object;)V

    const-string v2, "androidx:appcompat"

    invoke-virtual {p1, v2, v0}, Lh3/d;->c(Ljava/lang/String;Lh3/c;)V

    .line 6
    new-instance p1, Lf/r;

    invoke-direct {p1, p0, v1}, Lf/r;-><init>(Landroidx/activity/i;I)V

    invoke-virtual {p0, p1}, Landroidx/activity/i;->addOnContextAvailableListener(Lb/b;)V

    return-void
.end method

.method private c()V
    .locals 2

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p0}, Landroidx/lifecycle/ViewTreeLifecycleOwner;->set(Landroid/view/View;Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p0}, Landroidx/lifecycle/ViewTreeViewModelStoreOwner;->set(Landroid/view/View;Landroidx/lifecycle/ViewModelStoreOwner;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const-string v1, "<this>"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, 0x7f0a0641

    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p0}, Lk9/a;->m0(Landroid/view/View;Landroidx/activity/q;)V

    return-void
.end method


# virtual methods
.method public addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    invoke-direct {p0}, Landroidx/appcompat/app/a;->c()V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lf/w;->a(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public attachBaseContext(Landroid/content/Context;)V
    .locals 8

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object v0

    check-cast v0, Lf/l0;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lf/l0;->U:Z

    const/16 v2, -0x64

    iget v3, v0, Lf/l0;->Y:I

    if-eq v3, v2, :cond_0

    goto :goto_0

    :cond_0
    sget v3, Lf/w;->h:I

    :goto_0
    invoke-virtual {v0, p1, v3}, Lf/l0;->F(Landroid/content/Context;I)I

    move-result v0

    invoke-static {p1}, Lf/w;->e(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-static {p1}, Lf/w;->e(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    sget-boolean v2, Lf/w;->j:Z

    if-nez v2, :cond_2

    sget-object v2, Lf/w;->e:Lf/s0;

    new-instance v4, Lf/t;

    invoke-direct {v4, p1, v3}, Lf/t;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v2, v4}, Lf/s0;->execute(Ljava/lang/Runnable;)V

    :cond_2
    :goto_1
    sget-boolean v2, Lf/l0;->r0:Z

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    instance-of v2, p1, Landroid/view/ContextThemeWrapper;

    if-eqz v2, :cond_3

    invoke-static {p1, v0, v4, v3}, Lf/l0;->w(Landroid/content/Context;ILandroid/content/res/Configuration;Z)Landroid/content/res/Configuration;

    move-result-object v2

    :try_start_0
    move-object v5, p1

    check-cast v5, Landroid/view/ContextThemeWrapper;

    invoke-virtual {v5, v2}, Landroid/view/ContextThemeWrapper;->applyOverrideConfiguration(Landroid/content/res/Configuration;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_4

    :catch_0
    :cond_3
    instance-of v2, p1, Lj/f;

    if-eqz v2, :cond_4

    invoke-static {p1, v0, v4, v3}, Lf/l0;->w(Landroid/content/Context;ILandroid/content/res/Configuration;Z)Landroid/content/res/Configuration;

    move-result-object v2

    :try_start_1
    move-object v5, p1

    check-cast v5, Lj/f;

    invoke-virtual {v5, v2}, Lj/f;->a(Landroid/content/res/Configuration;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_4

    :catch_1
    :cond_4
    sget-boolean v2, Lf/l0;->q0:Z

    if-nez v2, :cond_5

    goto/16 :goto_4

    :cond_5
    new-instance v2, Landroid/content/res/Configuration;

    invoke-direct {v2}, Landroid/content/res/Configuration;-><init>()V

    const/4 v5, -0x1

    iput v5, v2, Landroid/content/res/Configuration;->uiMode:I

    const/4 v5, 0x0

    iput v5, v2, Landroid/content/res/Configuration;->fontScale:F

    invoke-virtual {p1, v2}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v7, v6, Landroid/content/res/Configuration;->uiMode:I

    iput v7, v2, Landroid/content/res/Configuration;->uiMode:I

    invoke-virtual {v2, v6}, Landroid/content/res/Configuration;->equals(Landroid/content/res/Configuration;)Z

    move-result v7

    if-nez v7, :cond_1b

    new-instance v4, Landroid/content/res/Configuration;

    invoke-direct {v4}, Landroid/content/res/Configuration;-><init>()V

    iput v5, v4, Landroid/content/res/Configuration;->fontScale:F

    invoke-virtual {v2, v6}, Landroid/content/res/Configuration;->diff(Landroid/content/res/Configuration;)I

    move-result v5

    if-nez v5, :cond_6

    goto/16 :goto_2

    :cond_6
    iget v5, v2, Landroid/content/res/Configuration;->fontScale:F

    iget v7, v6, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v5, v5, v7

    if-eqz v5, :cond_7

    iput v7, v4, Landroid/content/res/Configuration;->fontScale:F

    :cond_7
    iget v5, v2, Landroid/content/res/Configuration;->mcc:I

    iget v7, v6, Landroid/content/res/Configuration;->mcc:I

    if-eq v5, v7, :cond_8

    iput v7, v4, Landroid/content/res/Configuration;->mcc:I

    :cond_8
    iget v5, v2, Landroid/content/res/Configuration;->mnc:I

    iget v7, v6, Landroid/content/res/Configuration;->mnc:I

    if-eq v5, v7, :cond_9

    iput v7, v4, Landroid/content/res/Configuration;->mnc:I

    :cond_9
    invoke-static {v2, v6, v4}, Lf/c0;->a(Landroid/content/res/Configuration;Landroid/content/res/Configuration;Landroid/content/res/Configuration;)V

    iget v5, v2, Landroid/content/res/Configuration;->touchscreen:I

    iget v7, v6, Landroid/content/res/Configuration;->touchscreen:I

    if-eq v5, v7, :cond_a

    iput v7, v4, Landroid/content/res/Configuration;->touchscreen:I

    :cond_a
    iget v5, v2, Landroid/content/res/Configuration;->keyboard:I

    iget v7, v6, Landroid/content/res/Configuration;->keyboard:I

    if-eq v5, v7, :cond_b

    iput v7, v4, Landroid/content/res/Configuration;->keyboard:I

    :cond_b
    iget v5, v2, Landroid/content/res/Configuration;->keyboardHidden:I

    iget v7, v6, Landroid/content/res/Configuration;->keyboardHidden:I

    if-eq v5, v7, :cond_c

    iput v7, v4, Landroid/content/res/Configuration;->keyboardHidden:I

    :cond_c
    iget v5, v2, Landroid/content/res/Configuration;->navigation:I

    iget v7, v6, Landroid/content/res/Configuration;->navigation:I

    if-eq v5, v7, :cond_d

    iput v7, v4, Landroid/content/res/Configuration;->navigation:I

    :cond_d
    iget v5, v2, Landroid/content/res/Configuration;->navigationHidden:I

    iget v7, v6, Landroid/content/res/Configuration;->navigationHidden:I

    if-eq v5, v7, :cond_e

    iput v7, v4, Landroid/content/res/Configuration;->navigationHidden:I

    :cond_e
    iget v5, v2, Landroid/content/res/Configuration;->orientation:I

    iget v7, v6, Landroid/content/res/Configuration;->orientation:I

    if-eq v5, v7, :cond_f

    iput v7, v4, Landroid/content/res/Configuration;->orientation:I

    :cond_f
    iget v5, v2, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v5, v5, 0xf

    iget v7, v6, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v7, v7, 0xf

    if-eq v5, v7, :cond_10

    iget v5, v4, Landroid/content/res/Configuration;->screenLayout:I

    or-int/2addr v5, v7

    iput v5, v4, Landroid/content/res/Configuration;->screenLayout:I

    :cond_10
    iget v5, v2, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit16 v5, v5, 0xc0

    iget v7, v6, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit16 v7, v7, 0xc0

    if-eq v5, v7, :cond_11

    iget v5, v4, Landroid/content/res/Configuration;->screenLayout:I

    or-int/2addr v5, v7

    iput v5, v4, Landroid/content/res/Configuration;->screenLayout:I

    :cond_11
    iget v5, v2, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v5, v5, 0x30

    iget v7, v6, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v7, v7, 0x30

    if-eq v5, v7, :cond_12

    iget v5, v4, Landroid/content/res/Configuration;->screenLayout:I

    or-int/2addr v5, v7

    iput v5, v4, Landroid/content/res/Configuration;->screenLayout:I

    :cond_12
    iget v5, v2, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit16 v5, v5, 0x300

    iget v7, v6, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit16 v7, v7, 0x300

    if-eq v5, v7, :cond_13

    iget v5, v4, Landroid/content/res/Configuration;->screenLayout:I

    or-int/2addr v5, v7

    iput v5, v4, Landroid/content/res/Configuration;->screenLayout:I

    :cond_13
    iget v5, v2, Landroid/content/res/Configuration;->colorMode:I

    and-int/lit8 v5, v5, 0x3

    iget v7, v6, Landroid/content/res/Configuration;->colorMode:I

    and-int/lit8 v7, v7, 0x3

    if-eq v5, v7, :cond_14

    iget v5, v4, Landroid/content/res/Configuration;->colorMode:I

    or-int/2addr v5, v7

    iput v5, v4, Landroid/content/res/Configuration;->colorMode:I

    :cond_14
    iget v5, v2, Landroid/content/res/Configuration;->colorMode:I

    and-int/lit8 v5, v5, 0xc

    iget v7, v6, Landroid/content/res/Configuration;->colorMode:I

    and-int/lit8 v7, v7, 0xc

    if-eq v5, v7, :cond_15

    iget v5, v4, Landroid/content/res/Configuration;->colorMode:I

    or-int/2addr v5, v7

    iput v5, v4, Landroid/content/res/Configuration;->colorMode:I

    :cond_15
    iget v5, v2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v5, v5, 0xf

    iget v7, v6, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v7, v7, 0xf

    if-eq v5, v7, :cond_16

    iget v5, v4, Landroid/content/res/Configuration;->uiMode:I

    or-int/2addr v5, v7

    iput v5, v4, Landroid/content/res/Configuration;->uiMode:I

    :cond_16
    iget v5, v2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v5, v5, 0x30

    iget v7, v6, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v7, v7, 0x30

    if-eq v5, v7, :cond_17

    iget v5, v4, Landroid/content/res/Configuration;->uiMode:I

    or-int/2addr v5, v7

    iput v5, v4, Landroid/content/res/Configuration;->uiMode:I

    :cond_17
    iget v5, v2, Landroid/content/res/Configuration;->screenWidthDp:I

    iget v7, v6, Landroid/content/res/Configuration;->screenWidthDp:I

    if-eq v5, v7, :cond_18

    iput v7, v4, Landroid/content/res/Configuration;->screenWidthDp:I

    :cond_18
    iget v5, v2, Landroid/content/res/Configuration;->screenHeightDp:I

    iget v7, v6, Landroid/content/res/Configuration;->screenHeightDp:I

    if-eq v5, v7, :cond_19

    iput v7, v4, Landroid/content/res/Configuration;->screenHeightDp:I

    :cond_19
    iget v5, v2, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    iget v7, v6, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    if-eq v5, v7, :cond_1a

    iput v7, v4, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    :cond_1a
    iget v2, v2, Landroid/content/res/Configuration;->densityDpi:I

    iget v5, v6, Landroid/content/res/Configuration;->densityDpi:I

    if-eq v2, v5, :cond_1b

    iput v5, v4, Landroid/content/res/Configuration;->densityDpi:I

    :cond_1b
    :goto_2
    invoke-static {p1, v0, v4, v1}, Lf/l0;->w(Landroid/content/Context;ILandroid/content/res/Configuration;Z)Landroid/content/res/Configuration;

    move-result-object v0

    new-instance v2, Lj/f;

    const v4, 0x7f140396

    invoke-direct {v2, p1, v4}, Lj/f;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v2, v0}, Lj/f;->a(Landroid/content/res/Configuration;)V

    :try_start_2
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_2

    if-eqz p1, :cond_1c

    goto :goto_3

    :cond_1c
    move v1, v3

    :goto_3
    move v3, v1

    :catch_2
    if-eqz v3, :cond_1d

    invoke-virtual {v2}, Lj/f;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    invoke-static {p1}, Lq0/o;->a(Landroid/content/res/Resources$Theme;)V

    :cond_1d
    move-object p1, v2

    :goto_4
    invoke-super {p0, p1}, Landroid/content/ContextWrapper;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public closeOptionsMenu()V
    .locals 3

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/Window;->hasFeature(I)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lf/b;->a()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->closeOptionsMenu()V

    :cond_1
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object v1

    const/16 v2, 0x52

    if-ne v0, v2, :cond_0

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Lf/b;->j(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-super {p0, p1}, Ln0/m;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public findViewById(I)Landroid/view/View;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(I)TT;"
        }
    .end annotation

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    check-cast p0, Lf/l0;

    invoke-virtual {p0}, Lf/l0;->z()V

    iget-object p0, p0, Lf/l0;->r:Landroid/view/Window;

    invoke-virtual {p0, p1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public getDelegate()Lf/w;
    .locals 2

    iget-object v0, p0, Landroidx/appcompat/app/a;->mDelegate:Lf/w;

    if-nez v0, :cond_0

    sget-object v0, Lf/w;->e:Lf/s0;

    new-instance v0, Lf/l0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p0, p0}, Lf/l0;-><init>(Landroid/content/Context;Landroid/view/Window;Lf/s;Ljava/lang/Object;)V

    iput-object v0, p0, Landroidx/appcompat/app/a;->mDelegate:Lf/w;

    :cond_0
    iget-object p0, p0, Landroidx/appcompat/app/a;->mDelegate:Lf/w;

    return-object p0
.end method

.method public getDrawerToggleDelegate()Lf/c;
    .locals 1

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    check-cast p0, Lf/l0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lf/z;

    invoke-direct {v0, p0}, Lf/z;-><init>(Lf/l0;)V

    return-object v0
.end method

.method public getMenuInflater()Landroid/view/MenuInflater;
    .locals 2

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    check-cast p0, Lf/l0;

    iget-object v0, p0, Lf/l0;->v:Lj/k;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lf/l0;->E()V

    new-instance v0, Lj/k;

    iget-object v1, p0, Lf/l0;->u:Lf/b;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lf/b;->e()Landroid/content/Context;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lf/l0;->q:Landroid/content/Context;

    :goto_0
    invoke-direct {v0, v1}, Lj/k;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lf/l0;->v:Lj/k;

    :cond_1
    iget-object p0, p0, Lf/l0;->v:Lj/k;

    return-object p0
.end method

.method public getResources()Landroid/content/res/Resources;
    .locals 2

    iget-object v0, p0, Landroidx/appcompat/app/a;->mResources:Landroid/content/res/Resources;

    if-nez v0, :cond_0

    sget v1, Landroidx/appcompat/widget/w4;->a:I

    :cond_0
    if-nez v0, :cond_1

    invoke-super {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public getSupportActionBar()Lf/b;
    .locals 0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    check-cast p0, Lf/l0;

    invoke-virtual {p0}, Lf/l0;->E()V

    iget-object p0, p0, Lf/l0;->u:Lf/b;

    return-object p0
.end method

.method public getSupportParentActivityIntent()Landroid/content/Intent;
    .locals 0

    invoke-static {p0}, Lxn/s;->G(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public invalidateOptionsMenu()V
    .locals 0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    invoke-virtual {p0}, Lf/w;->d()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4

    invoke-super {p0, p1}, Landroidx/activity/i;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p1

    check-cast p1, Lf/l0;

    iget-boolean v0, p1, Lf/l0;->L:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p1, Lf/l0;->F:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lf/l0;->E()V

    iget-object v0, p1, Lf/l0;->u:Lf/b;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lf/b;->g()V

    :cond_0
    invoke-static {}, Landroidx/appcompat/widget/v;->a()Landroidx/appcompat/widget/v;

    move-result-object v0

    iget-object v1, p1, Lf/l0;->q:Landroid/content/Context;

    monitor-enter v0

    :try_start_0
    iget-object v2, v0, Landroidx/appcompat/widget/v;->a:Landroidx/appcompat/widget/h2;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v3, v2, Landroidx/appcompat/widget/h2;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v3, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/collection/d;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroidx/collection/d;->a()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    new-instance v0, Landroid/content/res/Configuration;

    iget-object v1, p1, Lf/l0;->q:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p1, Lf/l0;->X:Landroid/content/res/Configuration;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lf/l0;->r(ZZ)Z

    iget-object p1, p0, Landroidx/appcompat/app/a;->mResources:Landroid/content/res/Resources;

    if-eqz p1, :cond_2

    invoke-super {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-super {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget-object p0, p0, Landroidx/appcompat/app/a;->mResources:Landroid/content/res/Resources;

    invoke-virtual {p0, p1, v0}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    :cond_2
    return-void

    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v2

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public onContentChanged()V
    .locals 0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->onSupportContentChanged()V

    return-void
.end method

.method public onCreateSupportNavigateUpTaskStack(Ln0/u;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p0}, Ln0/t;->getSupportParentActivityIntent()Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lxn/s;->G(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p0

    iget-object v1, p1, Ln0/u;->h:Landroid/content/Context;

    if-nez p0, :cond_1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p0

    :cond_1
    iget-object p1, p1, Ln0/u;->e:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :try_start_0
    invoke-static {v1, p0}, Lxn/s;->H(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    invoke-virtual {p1, v2, p0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p0

    invoke-static {v1, p0}, Lxn/s;->H(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_2
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "TaskStackBuilder"

    const-string v0, "Bad ComponentName while traversing activity parent metadata"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_3
    :goto_1
    return-void
.end method

.method public onDestroy()V
    .locals 0

    invoke-super {p0}, Landroidx/fragment/app/d0;->onDestroy()V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    invoke-virtual {p0}, Lf/w;->g()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onLocalesChanged(Lu0/j;)V
    .locals 0

    return-void
.end method

.method public final onMenuItemSelected(ILandroid/view/MenuItem;)Z
    .locals 1

    invoke-super {p0, p1, p2}, Landroidx/fragment/app/d0;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object p1

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result p2

    const v0, 0x102002c

    if-ne p2, v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lf/b;->d()I

    move-result p1

    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->onSupportNavigateUp()Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public onMenuOpened(ILandroid/view/Menu;)Z
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onMenuOpened(ILandroid/view/Menu;)Z

    move-result p0

    return p0
.end method

.method public onNightModeChanged(I)V
    .locals 0

    return-void
.end method

.method public onPanelClosed(ILandroid/view/Menu;)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroidx/activity/i;->onPanelClosed(ILandroid/view/Menu;)V

    return-void
.end method

.method public onPostCreate(Landroid/os/Bundle;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Activity;->onPostCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    check-cast p0, Lf/l0;

    invoke-virtual {p0}, Lf/l0;->z()V

    return-void
.end method

.method public onPostResume()V
    .locals 1

    invoke-super {p0}, Landroidx/fragment/app/d0;->onPostResume()V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    check-cast p0, Lf/l0;

    invoke-virtual {p0}, Lf/l0;->E()V

    iget-object p0, p0, Lf/l0;->u:Lf/b;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lf/b;->s(Z)V

    :cond_0
    return-void
.end method

.method public onPrepareSupportNavigateUpTaskStack(Ln0/u;)V
    .locals 0

    return-void
.end method

.method public onStart()V
    .locals 2

    invoke-super {p0}, Landroidx/fragment/app/d0;->onStart()V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    check-cast p0, Lf/l0;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lf/l0;->r(ZZ)Z

    return-void
.end method

.method public onStop()V
    .locals 0

    invoke-super {p0}, Landroidx/fragment/app/d0;->onStop()V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    invoke-virtual {p0}, Lf/w;->i()V

    return-void
.end method

.method public onSupportActionModeFinished(Lj/c;)V
    .locals 0

    return-void
.end method

.method public onSupportActionModeStarted(Lj/c;)V
    .locals 0

    return-void
.end method

.method public onSupportContentChanged()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public onSupportNavigateUp()Z
    .locals 5

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportParentActivityIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->supportShouldUpRecreateTask(Landroid/content/Intent;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v0, Ln0/u;

    invoke-direct {v0, p0}, Ln0/u;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->onCreateSupportNavigateUpTaskStack(Ln0/u;)V

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->onPrepareSupportNavigateUpTaskStack(Ln0/u;)V

    iget-object v2, v0, Ln0/u;->e:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    new-array v3, v1, [Landroid/content/Intent;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/content/Intent;

    new-instance v3, Landroid/content/Intent;

    aget-object v4, v2, v1

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    const v4, 0x1000c000

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v3

    aput-object v3, v2, v1

    sget-object v1, Ln0/g;->a:Ljava/lang/Object;

    iget-object v0, v0, Ln0/u;->h:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, v2, v1}, Lo0/a;->a(Landroid/content/Context;[Landroid/content/Intent;Landroid/os/Bundle;)V

    :try_start_0
    invoke-static {p0}, Ln0/a;->a(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "No intents added to TaskStackBuilder; cannot startActivities"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/a;->supportNavigateUpTo(Landroid/content/Intent;)V

    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method public onTitleChanged(Ljava/lang/CharSequence;I)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onTitleChanged(Ljava/lang/CharSequence;I)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    invoke-virtual {p0, p1}, Lf/w;->p(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onWindowStartingSupportActionMode(Lj/b;)Lj/c;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public openOptionsMenu()V
    .locals 3

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getSupportActionBar()Lf/b;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/Window;->hasFeature(I)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lf/b;->k()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->openOptionsMenu()V

    :cond_1
    return-void
.end method

.method public setContentView(I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/appcompat/app/a;->c()V

    .line 2
    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    invoke-virtual {p0, p1}, Lf/w;->m(I)V

    return-void
.end method

.method public setContentView(Landroid/view/View;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Landroidx/appcompat/app/a;->c()V

    .line 4
    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    invoke-virtual {p0, p1}, Lf/w;->n(Landroid/view/View;)V

    return-void
.end method

.method public setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 5
    invoke-direct {p0}, Landroidx/appcompat/app/a;->c()V

    .line 6
    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lf/w;->o(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V
    .locals 3

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    check-cast p0, Lf/l0;

    iget-object v0, p0, Lf/l0;->p:Ljava/lang/Object;

    instance-of v0, v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Lf/l0;->E()V

    iget-object v0, p0, Lf/l0;->u:Lf/b;

    instance-of v1, v0, Lf/c1;

    if-nez v1, :cond_5

    const/4 v1, 0x0

    iput-object v1, p0, Lf/l0;->v:Lj/k;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lf/b;->h()V

    :cond_1
    iput-object v1, p0, Lf/l0;->u:Lf/b;

    if-eqz p1, :cond_3

    new-instance v0, Lf/x0;

    iget-object v1, p0, Lf/l0;->p:Ljava/lang/Object;

    instance-of v2, v1, Landroid/app/Activity;

    if-eqz v2, :cond_2

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lf/l0;->w:Ljava/lang/CharSequence;

    :goto_0
    iget-object v2, p0, Lf/l0;->s:Lf/f0;

    invoke-direct {v0, p1, v1, v2}, Lf/x0;-><init>(Landroidx/appcompat/widget/Toolbar;Ljava/lang/CharSequence;Lf/f0;)V

    iput-object v0, p0, Lf/l0;->u:Lf/b;

    iget-object v1, p0, Lf/l0;->s:Lf/f0;

    iget-object v0, v0, Lf/x0;->c:Lf/v0;

    iput-object v0, v1, Lf/f0;->h:Lf/v0;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/Toolbar;->setBackInvokedCallbackEnabled(Z)V

    iget-object p1, p0, Lf/l0;->r:Landroid/view/Window;

    if-eqz p1, :cond_4

    iget-object v0, p0, Lf/l0;->s:Lf/f0;

    invoke-virtual {p1, v0}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    goto :goto_1

    :cond_3
    iget-object p1, p0, Lf/l0;->s:Lf/f0;

    iput-object v1, p1, Lf/f0;->h:Lf/v0;

    :cond_4
    :goto_1
    invoke-virtual {p0}, Lf/l0;->d()V

    :goto_2
    return-void

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This Activity already has an action bar supplied by the window decor. Do not request Window.FEATURE_SUPPORT_ACTION_BAR and set windowActionBar to false in your theme to use a Toolbar instead."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setSupportProgress(I)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public setSupportProgressBarIndeterminate(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public setSupportProgressBarIndeterminateVisibility(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public setSupportProgressBarVisibility(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method public setTheme(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/content/ContextWrapper;->setTheme(I)V

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    check-cast p0, Lf/l0;

    iput p1, p0, Lf/l0;->Z:I

    return-void
.end method

.method public startSupportActionMode(Lj/b;)Lj/c;
    .locals 0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    invoke-virtual {p0, p1}, Lf/w;->q(Lj/b;)Lj/c;

    move-result-object p0

    return-object p0
.end method

.method public supportInvalidateOptionsMenu()V
    .locals 0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    invoke-virtual {p0}, Lf/w;->d()V

    return-void
.end method

.method public supportNavigateUpTo(Landroid/content/Intent;)V
    .locals 0

    invoke-static {p0, p1}, Ln0/o;->b(Landroid/app/Activity;Landroid/content/Intent;)Z

    return-void
.end method

.method public supportRequestWindowFeature(I)Z
    .locals 0

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p0

    invoke-virtual {p0, p1}, Lf/w;->l(I)Z

    move-result p0

    return p0
.end method

.method public supportShouldUpRecreateTask(Landroid/content/Intent;)Z
    .locals 0

    invoke-static {p0, p1}, Ln0/o;->c(Landroid/app/Activity;Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method
