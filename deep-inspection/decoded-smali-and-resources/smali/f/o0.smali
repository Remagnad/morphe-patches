.class public final Lf/o0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final h:Ljava/lang/Object;

.field public final i:Ljava/lang/Object;

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/view/View;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lf/o0;->e:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lf/o0;->h:Ljava/lang/Object;

    .line 4
    iput-object p2, p0, Lf/o0;->i:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Lt9/d;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p5, p0, Lf/o0;->e:I

    iput-object p1, p0, Lf/o0;->h:Ljava/lang/Object;

    iput-object p2, p0, Lf/o0;->i:Ljava/lang/Object;

    iput-object p3, p0, Lf/o0;->j:Ljava/lang/Object;

    iput-object p4, p0, Lf/o0;->k:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 11

    iget v0, p0, Lf/o0;->e:I

    const-string v1, "pref_default"

    const-string v2, "context"

    const/4 v3, -0x1

    iget-object v4, p0, Lf/o0;->i:Ljava/lang/Object;

    iget-object v5, p0, Lf/o0;->h:Ljava/lang/Object;

    const/4 v6, 0x0

    const/4 v7, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_6

    :pswitch_0
    check-cast v5, Ld9/m;

    iget-object p1, v5, Ld9/m;->j:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/AnimatableRecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.google.android.flexbox.FlexboxLayoutManager"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/google/android/flexbox/FlexboxLayoutManager;

    new-instance v0, Ljava/util/ArrayList;

    iget-object v5, p1, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v5, p1, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    move v8, v6

    :goto_0
    if-ge v8, v5, :cond_1

    iget-object v9, p1, Lcom/google/android/flexbox/FlexboxLayoutManager;->C:Ljava/util/List;

    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lr5/c;

    iget v10, v9, Lr5/c;->d:I

    if-nez v10, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_1
    check-cast v4, Lt9/g;

    iget p1, v4, Lt9/g;->k:I

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/2addr v5, v3

    invoke-static {p1, v5}, Ljava/lang/Math;->min(II)I

    move-result p1

    add-int/2addr p1, v7

    move v3, v6

    move v5, v3

    :goto_2
    if-ge v3, p1, :cond_2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lr5/c;

    iget v7, v7, Lr5/c;->d:I

    add-int/2addr v5, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lf/o0;->j:Ljava/lang/Object;

    check-cast p1, Lt9/a;

    iget v0, p1, Lt9/a;->A:I

    add-int/2addr v0, v5

    iput v0, p1, Lt9/a;->A:I

    iget-object p1, p1, Lt9/a;->r:Ls9/k;

    if-eqz p1, :cond_3

    iget-object v3, p1, Ls9/k;->a:Lc9/w0;

    iget-object v3, v3, Lc9/w0;->a:Ljava/lang/String;

    const-string v5, "HOT_WORDS"

    invoke-static {v3, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object p1, p1, Ls9/k;->b:Ls9/i0;

    iget-object p1, p1, Ls9/i0;->e:Landroid/content/Context;

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "refresh_hot_words"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_3
    iget-object p1, p0, Lf/o0;->j:Ljava/lang/Object;

    check-cast p1, Lt9/a;

    invoke-virtual {p1}, Lt9/a;->g()Ljava/util/List;

    move-result-object p1

    iget-object p0, p0, Lf/o0;->k:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, v4, Lt9/g;->j:Lu9/d;

    invoke-static {v0, p1, p0}, Lu9/d;->b(Lu9/d;Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;)V

    return-void

    :pswitch_1
    iget-object v0, p0, Lf/o0;->j:Ljava/lang/Object;

    check-cast v0, Ljava/lang/reflect/Method;

    if-nez v0, :cond_8

    check-cast v5, Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    :goto_3
    if-eqz v0, :cond_6

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->isRestricted()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    move-object v2, v4

    check-cast v2, Ljava/lang/String;

    new-array v8, v7, [Ljava/lang/Class;

    const-class v9, Landroid/view/View;

    aput-object v9, v8, v6

    invoke-virtual {v1, v2, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    if-eqz v1, :cond_4

    iput-object v1, p0, Lf/o0;->j:Ljava/lang/Object;

    iput-object v0, p0, Lf/o0;->k:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    :cond_4
    instance-of v1, v0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_5

    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    goto :goto_3

    :cond_6
    invoke-virtual {v5}, Landroid/view/View;->getId()I

    move-result p0

    if-ne p0, v3, :cond_7

    const-string p0, ""

    goto :goto_4

    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, " with id \'"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_4
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Could not find method "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "(View) in a parent or ancestor Context for android:onClick attribute defined on view "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8
    :goto_5
    :try_start_1
    iget-object v0, p0, Lf/o0;->j:Ljava/lang/Object;

    check-cast v0, Ljava/lang/reflect/Method;

    iget-object p0, p0, Lf/o0;->k:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    new-array v1, v7, [Ljava/lang/Object;

    aput-object p1, v1, v6

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Could not execute method for android:onClick"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_2
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Could not execute non-public method for android:onClick"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :goto_6
    check-cast v5, Lt9/a;

    iget-object p1, v5, Lt9/a;->a:Ljava/lang/String;

    const-string v0, "SUGGESTED_APPS"

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    iget-boolean v3, v5, Lt9/a;->B:Z

    if-nez v3, :cond_9

    sget-object p1, Li9/c;->e:Li9/c;

    const-string v3, "205"

    invoke-virtual {p1, v3}, Li9/c;->d(Ljava/lang/String;)V

    goto :goto_8

    :cond_9
    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    sget-object p1, Li9/c;->e:Li9/c;

    iget-boolean v3, v5, Lt9/a;->B:Z

    if-eqz v3, :cond_a

    const-string v3, "COLLAPSE"

    goto :goto_7

    :cond_a
    const-string v3, "EXPAND"

    :goto_7
    const-string v8, "304"

    invoke-virtual {p1, v8, v3}, Li9/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    :goto_8
    iget-boolean p1, v5, Lt9/a;->B:Z

    xor-int/2addr p1, v7

    iput-boolean p1, v5, Lt9/a;->B:Z

    iget-object v3, v5, Lt9/a;->q:Ls9/k;

    if-eqz v3, :cond_c

    iget-object v8, v3, Ls9/k;->a:Lc9/w0;

    iget-object v8, v8, Lc9/w0;->a:Ljava/lang/String;

    invoke-static {v8, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, v3, Ls9/k;->b:Ls9/i0;

    iget-object v0, v0, Ls9/i0;->e:Landroid/content/Context;

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "expand_suggestion_apps"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_c
    iget-boolean p1, v5, Lt9/a;->B:Z

    if-eqz p1, :cond_d

    iget p1, v5, Lt9/a;->z:I

    goto :goto_9

    :cond_d
    iget p1, v5, Lt9/a;->x:I

    :goto_9
    iput p1, v5, Lt9/a;->y:I

    check-cast v4, Lt9/l;

    iget-object p1, v4, Lt9/l;->j:Lu9/d;

    invoke-virtual {v5}, Lt9/a;->f()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lf/o0;->j:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lf/o0;->k:Ljava/lang/Object;

    check-cast p0, Ls9/b;

    invoke-virtual {p1, v0, v1, p0, v7}, Lu9/d;->a(Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Ls9/b;Z)V

    iget-object p0, v4, Lt9/l;->h:Ld9/m;

    iget-object p1, p0, Ld9/m;->h:Ld9/i;

    iget-object p1, p1, Ld9/i;->h:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Lt9/l;->s(Lt9/a;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Ld9/m;->h:Ld9/i;

    iget-object p0, p0, Ld9/i;->h:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Lt9/l;->t(Lt9/a;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean p0, v5, Lt9/a;->B:Z

    if-nez p0, :cond_e

    invoke-virtual {v4}, Landroidx/recyclerview/widget/t2;->getAbsoluteAdapterPosition()I

    move-result p0

    iget-object p1, v4, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type androidx.recyclerview.widget.RecyclerView"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/x1;

    move-result-object p1

    if-eqz p1, :cond_e

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/x1;->w0(I)V

    :cond_e
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
