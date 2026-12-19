.class public abstract Le7/e;
.super Lcom/google/android/setupcompat/internal/TemplateLayout;
.source "SourceFile"


# static fields
.field public static final p:Lj7/a;


# instance fields
.field public k:Z

.field public l:Z

.field public m:Z

.field public n:Landroid/app/Activity;

.field public final o:Le7/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lj7/a;

    const-string v1, "PartnerCustomizationLayout"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lj7/a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Le7/e;->p:Lj7/a;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 8

    invoke-direct {p0, p1, p2}, Lcom/google/android/setupcompat/internal/TemplateLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Le7/d;

    move-object v0, p0

    check-cast v0, Lcom/google/android/setupdesign/GlifLayout;

    invoke-direct {p1, v0}, Le7/d;-><init>(Lcom/google/android/setupdesign/GlifLayout;)V

    iput-object p1, p0, Le7/e;->o:Le7/d;

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object v1, Le7/f;->c:[I

    const v2, 0x7f040520

    const/4 v3, 0x0

    invoke-virtual {p1, p2, v1, v2, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz v4, :cond_1

    const/16 p1, 0x400

    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_1
    new-instance p1, Li7/e;

    iget-object v4, p0, Le7/e;->n:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-direct {p1, v0, v4, p2}, Li7/e;-><init>(Lcom/google/android/setupdesign/GlifLayout;Landroid/view/Window;Landroid/util/AttributeSet;)V

    const-class v4, Li7/e;

    invoke-virtual {p0, v4, p1}, Lcom/google/android/setupcompat/internal/TemplateLayout;->f(Ljava/lang/Class;Li7/d;)V

    new-instance p1, Li7/f;

    iget-object v4, p0, Le7/e;->n:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-direct {p1, v0, v4}, Li7/f;-><init>(Lcom/google/android/setupdesign/GlifLayout;Landroid/view/Window;)V

    const-class v4, Li7/f;

    invoke-virtual {p0, v4, p1}, Lcom/google/android/setupcompat/internal/TemplateLayout;->f(Ljava/lang/Class;Li7/d;)V

    new-instance p1, Li7/a;

    invoke-direct {p1, v0, p2}, Li7/a;-><init>(Lcom/google/android/setupdesign/GlifLayout;Landroid/util/AttributeSet;)V

    const-class v0, Li7/a;

    invoke-virtual {p0, v0, p1}, Lcom/google/android/setupcompat/internal/TemplateLayout;->f(Ljava/lang/Class;Li7/d;)V

    invoke-virtual {p0, v4}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p1

    check-cast p1, Li7/f;

    iget-object v0, p1, Li7/f;->a:Lcom/google/android/setupcompat/internal/TemplateLayout;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    sget-object v5, Le7/f;->e:[I

    invoke-virtual {v4, p2, v5, v2, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    invoke-virtual {p2, v1, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    iget-boolean v4, p1, Li7/f;->c:Z

    iget-object v5, p1, Li7/f;->b:Landroid/view/Window;

    if-eqz v5, :cond_3

    if-eqz v4, :cond_2

    iget-boolean p1, p1, Li7/f;->d:Z

    if-nez p1, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v2

    sget-object v6, Lh7/a;->k:Lh7/a;

    invoke-virtual {v2, p1, v6}, Lh7/c;->c(Landroid/content/Context;Lh7/a;)I

    move-result v2

    :cond_2
    invoke-virtual {v5, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_3
    const/16 p1, 0x10

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v2

    and-int/2addr v2, p1

    if-ne v2, p1, :cond_4

    goto :goto_0

    :cond_4
    move v2, v3

    goto :goto_1

    :cond_5
    :goto_0
    move v2, v1

    :goto_1
    invoke-virtual {p2, v3, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    if-eqz v5, :cond_8

    if-eqz v4, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v6

    sget-object v7, Lh7/a;->q:Lh7/a;

    invoke-virtual {v6, v2, v7, v3}, Lh7/c;->b(Landroid/content/Context;Lh7/a;Z)Z

    move-result v2

    :cond_6
    if-eqz v2, :cond_7

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v6

    or-int/2addr p1, v6

    invoke-virtual {v2, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    goto :goto_2

    :cond_7
    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v2

    and-int/lit8 v2, v2, -0x11

    invoke-virtual {p1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_8
    :goto_2
    new-array p1, v1, [I

    const v1, 0x101056d

    aput v1, p1, v3

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1, v3, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    const/4 v2, 0x2

    invoke-virtual {p2, v2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    if-eqz v5, :cond_a

    if-eqz v4, :cond_9

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v2

    sget-object v3, Lh7/a;->l:Lh7/a;

    invoke-virtual {v2, v3}, Lh7/c;->m(Lh7/a;)Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-static {v0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object v1

    invoke-virtual {v1, v0, v3}, Lh7/c;->c(Landroid/content/Context;Lh7/a;)I

    move-result v1

    :cond_9
    invoke-virtual {v5, v1}, Landroid/view/Window;->setNavigationBarDividerColor(I)V

    :cond_a
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    iget-object p1, p0, Le7/e;->n:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 p2, -0x80000000

    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    iget-object p1, p0, Le7/e;->n:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 p2, 0x4000000

    invoke-virtual {p1, p2}, Landroid/view/Window;->clearFlags(I)V

    iget-object p0, p0, Le7/e;->n:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/high16 p1, 0x8000000

    invoke-virtual {p0, p1}, Landroid/view/Window;->clearFlags(I)V

    :goto_3
    return-void
.end method

.method public static g(Landroid/content/Context;)Landroid/app/Activity;
    .locals 1

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Le7/e;->g(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot find instance of Activity in parent tree"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public a(I)Landroid/view/ViewGroup;
    .locals 0

    if-nez p1, :cond_0

    const p1, 0x7f0a0576

    :cond_0
    invoke-super {p0, p1}, Lcom/google/android/setupcompat/internal/TemplateLayout;->a(I)Landroid/view/ViewGroup;

    move-result-object p0

    return-object p0
.end method

.method public final d(Landroid/util/AttributeSet;)V
    .locals 8

    const/4 v0, 0x1

    iput-boolean v0, p0, Le7/e;->k:Z

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Le7/e;->g(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v1

    iput-object v1, p0, Le7/e;->n:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-static {v1}, Lk9/a;->U(Landroid/content/Intent;)Z

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Le7/f;->c:[I

    const v4, 0x7f040520

    const/4 v5, 0x0

    invoke-virtual {v2, p1, v3, v4, v5}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    const-string v4, "SetupLibrary"

    sget-object v6, Le7/e;->p:Lj7/a;

    if-nez v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "Attribute sucUsePartnerResource not found in "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Le7/e;->n:Landroid/app/Activity;

    invoke-virtual {v7}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v7, v6, Lj7/a;->e:Ljava/lang/String;

    invoke-virtual {v7, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-nez v1, :cond_2

    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    move v0, v5

    :cond_2
    :goto_0
    iput-boolean v0, p0, Le7/e;->k:Z

    invoke-virtual {p1, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    iput-boolean v0, p0, Le7/e;->m:Z

    invoke-virtual {p1, v5, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Le7/e;->l:Z

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "activity="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Le7/e;->n:Landroid/app/Activity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " isSetupFlow="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " enablePartnerResourceLoading=true usePartnerResourceAttr="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Le7/e;->k:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " useDynamicColor="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Le7/e;->m:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " useFullDynamicColorAttr="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Le7/e;->l:Z

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x3

    invoke-static {v4, p1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, v6, Lj7/a;->e:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method

.method public final h()Z
    .locals 2

    iget-boolean v0, p0, Le7/e;->m:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object p0

    invoke-virtual {p0}, Lh7/c;->l()Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public final i()Z
    .locals 2

    iget-boolean v0, p0, Le7/e;->k:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lh7/c;->a(Landroid/content/Context;)Lh7/c;

    move-result-object p0

    invoke-virtual {p0}, Lh7/c;->l()Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public final j()Z
    .locals 1

    invoke-virtual {p0}, Le7/e;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Le7/e;->l:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final onAttachedToWindow()V
    .locals 8

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    iget-object v0, p0, Le7/e;->n:Landroid/app/Activity;

    sget v1, Lcom/google/android/setupcompat/internal/LifecycleFragment;->j:I

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-static {v1}, Lk9/a;->U(Landroid/content/Intent;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lf7/f;->a(Landroid/content/Context;)Lf7/f;

    move-result-object v1

    invoke-virtual {v0}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ComponentName;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v0}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "screenName"

    invoke-virtual {v5, v7, v6}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v6

    const-string v7, "intentAction"

    invoke-virtual {v5, v7, v6}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    iget-object v6, v1, Lf7/f;->b:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lf7/e;

    invoke-direct {v7, v1, v4, v5, v3}, Lf7/e;-><init>(Lf7/f;Ljava/lang/String;Landroid/os/Bundle;I)V

    invoke-interface {v6, v7}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v4, v5, v3

    const-string v4, "Screen %s bind back fail."

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lf7/f;->d:Lj7/a;

    invoke-virtual {v5, v4, v1}, Lj7/a;->b(Ljava/lang/String;Ljava/lang/Exception;)V

    :goto_0
    invoke-virtual {v0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/app/FragmentManager;->isDestroyed()Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "lifecycle_monitor"

    invoke-virtual {v1, v4}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v5

    const-string v6, "LifecycleFragment"

    if-nez v5, :cond_0

    new-instance v7, Lcom/google/android/setupcompat/internal/LifecycleFragment;

    invoke-direct {v7}, Lcom/google/android/setupcompat/internal/LifecycleFragment;-><init>()V

    :try_start_1
    invoke-virtual {v1}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1, v7, v4}, Landroid/app/FragmentTransaction;->add(Landroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/FragmentTransaction;->commitNow()V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v5, v7

    goto :goto_1

    :catch_1
    move-exception v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "Error occurred when attach to Activity:"

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    :cond_0
    instance-of v1, v5, Lcom/google/android/setupcompat/internal/LifecycleFragment;

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, " Incorrect instance on lifecycle fragment."

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_1
    :goto_1
    check-cast v5, Lcom/google/android/setupcompat/internal/LifecycleFragment;

    :cond_2
    :goto_2
    iget-object v0, p0, Le7/e;->n:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-static {v0}, Lk9/a;->U(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Le7/e;->o:Le7/d;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    :cond_3
    const-class v0, Li7/a;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object p0

    check-cast p0, Li7/a;

    invoke-virtual {p0}, Li7/a;->f()Landroid/widget/Button;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Li7/a;->f()Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    move v0, v2

    goto :goto_3

    :cond_4
    move v0, v3

    :goto_3
    iget-object v1, p0, Li7/a;->q:Landroid/support/v4/media/n;

    iget-object v4, v1, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    const-string v5, "Unknown"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v6, "Visible"

    const-string v7, "Invisible"

    if-eqz v4, :cond_6

    if-eqz v0, :cond_5

    move-object v0, v6

    goto :goto_4

    :cond_5
    move-object v0, v7

    goto :goto_4

    :cond_6
    iget-object v0, v1, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    :goto_4
    iput-object v0, v1, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    invoke-virtual {p0}, Li7/a;->g()Landroid/widget/Button;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Li7/a;->g()Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_7

    goto :goto_5

    :cond_7
    move v2, v3

    :goto_5
    iget-object p0, v1, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    if-eqz v2, :cond_8

    goto :goto_6

    :cond_8
    move-object v6, v7

    goto :goto_6

    :cond_9
    iget-object p0, v1, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    move-object v6, p0

    check-cast v6, Ljava/lang/String;

    :goto_6
    iput-object v6, v1, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 12

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object v0, p0, Le7/e;->n:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-static {v0}, Lk9/a;->U(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-class v0, Li7/a;

    invoke-virtual {p0, v0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->b(Ljava/lang/Class;)Li7/d;

    move-result-object v0

    check-cast v0, Li7/a;

    invoke-virtual {v0}, Li7/a;->f()Landroid/widget/Button;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Li7/a;->f()Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-virtual {v0}, Li7/a;->g()Landroid/widget/Button;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v0}, Li7/a;->g()Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    iget-object v5, v0, Li7/a;->q:Landroid/support/v4/media/n;

    iget-object v6, v5, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-static {v6, v1}, Landroid/support/v4/media/n;->u(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v5, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    iget-object v1, v5, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, v4}, Landroid/support/v4/media/n;->u(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v5, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    iget-object v1, v0, Li7/a;->g:Li7/b;

    iget-object v0, v0, Li7/a;->h:Li7/b;

    if-eqz v1, :cond_2

    const-string v4, "PrimaryFooterButton"

    invoke-virtual {v1, v4}, Li7/b;->a(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v1

    goto :goto_2

    :cond_2
    sget-object v1, Landroid/os/PersistableBundle;->EMPTY:Landroid/os/PersistableBundle;

    :goto_2
    if-eqz v0, :cond_3

    const-string v4, "SecondaryFooterButton"

    invoke-virtual {v0, v4}, Li7/b;->a(Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object v0

    goto :goto_3

    :cond_3
    sget-object v0, Landroid/os/PersistableBundle;->EMPTY:Landroid/os/PersistableBundle;

    :goto_3
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Landroid/os/PersistableBundle;

    invoke-direct {v4}, Landroid/os/PersistableBundle;-><init>()V

    iget-object v6, v5, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    const-string v7, "PrimaryButtonVisibility"

    invoke-virtual {v4, v7, v6}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, v5, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    const-string v6, "SecondaryButtonVisibility"

    invoke-virtual {v4, v6, v5}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-array v5, v2, [Landroid/os/PersistableBundle;

    aput-object v0, v5, v3

    sget-object v0, Lf7/d;->a:Lj7/a;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x2

    new-array v6, v6, [Landroid/os/PersistableBundle;

    aput-object v4, v6, v3

    aput-object v1, v6, v2

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {v0, v5}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    new-instance v10, Landroid/os/PersistableBundle;

    invoke-direct {v10}, Landroid/os/PersistableBundle;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PersistableBundle;

    invoke-virtual {v1}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v10, v5}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v6

    xor-int/2addr v6, v2

    new-array v7, v2, [Ljava/lang/Object;

    aput-object v5, v7, v3

    const-string v5, "Found duplicate key [%s] while attempting to merge bundles."

    invoke-static {v5, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v6}, Lxn/s;->e(Ljava/lang/String;Z)V

    goto :goto_5

    :cond_4
    invoke-virtual {v10, v1}, Landroid/os/BaseBundle;->putAll(Landroid/os/PersistableBundle;)V

    goto :goto_4

    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "SetupCompatMetrics"

    iget-object v2, p0, Le7/e;->n:Landroid/app/Activity;

    invoke-static {v2, v1}, Lg7/b;->b(Landroid/app/Activity;Ljava/lang/String;)Lg7/b;

    move-result-object v9

    sget-object v11, Landroid/os/PersistableBundle;->EMPTY:Landroid/os/PersistableBundle;

    new-instance v1, Lg7/a;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v7

    invoke-static {v10}, Lf7/d;->a(Landroid/os/PersistableBundle;)V

    invoke-static {v11}, Lf7/d;->a(Landroid/os/PersistableBundle;)V

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lg7/a;-><init>(JLg7/b;Landroid/os/PersistableBundle;Landroid/os/PersistableBundle;)V

    invoke-static {v0, v1}, Lk9/a;->f0(Landroid/content/Context;Lg7/a;)V

    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object p0, p0, Le7/e;->o:Le7/d;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    return-void
.end method
