.class public abstract Landroidx/preference/PreferenceHeaderFragmentCompat;
.super Landroidx/fragment/app/Fragment;
.source "SourceFile"

# interfaces
.implements Ls2/p;


# static fields
.field public static final synthetic h:I


# instance fields
.field public e:Ls2/u;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public final k()Lj3/h;
    .locals 1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireView()Landroid/view/View;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type androidx.slidingpanelayout.widget.SlidingPaneLayout"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lj3/h;

    return-object p0
.end method

.method public abstract l()Landroidx/preference/PreferenceFragmentCompat;
.end method

.method public final m(Landroidx/preference/PreferenceFragmentCompat;Landroidx/preference/Preference;)Z
    .locals 8

    const-string v0, "caller"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pref"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getId()I

    move-result v0

    const v1, 0x7f0a03f8

    const/16 v2, 0x1003

    const/4 v3, 0x0

    const-string v4, "childFragmentManager"

    const v5, 0x7f0a03f7

    const/4 v6, 0x1

    iget-object v7, p2, Landroidx/preference/Preference;->u:Ljava/lang/String;

    if-ne v0, v1, :cond_7

    if-nez v7, :cond_1

    iget-object p1, p2, Landroidx/preference/Preference;->t:Landroid/content/Intent;

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-virtual {p0, p1}, Landroidx/fragment/app/Fragment;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_1

    :cond_1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x0;->F()Landroidx/fragment/app/q0;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    invoke-virtual {p1, v7}, Landroidx/fragment/app/q0;->a(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p2}, Landroidx/preference/Preference;->g()Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    :cond_2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p2

    iget-object p2, p2, Landroidx/fragment/app/x0;->d:Ljava/util/ArrayList;

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    goto :goto_0

    :cond_3
    move p2, v3

    :goto_0
    if-lez p2, :cond_4

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p2

    iget-object p2, p2, Landroidx/fragment/app/x0;->d:Ljava/util/ArrayList;

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/fragment/app/s0;

    const-string v0, "childFragmentManager.getBackStackEntryAt(0)"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object v0

    check-cast p2, Landroidx/fragment/app/a;

    iget p2, p2, Landroidx/fragment/app/a;->s:I

    invoke-virtual {v0, p2, v3}, Landroidx/fragment/app/x0;->O(IZ)V

    :cond_4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p2

    invoke-static {p2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroidx/fragment/app/a;

    invoke-direct {v0, p2}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/x0;)V

    iput-boolean v6, v0, Landroidx/fragment/app/i1;->p:Z

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0, p1, v5}, Landroidx/fragment/app/i1;->d(Landroidx/fragment/app/Fragment;I)V

    invoke-virtual {p0}, Landroidx/preference/PreferenceHeaderFragmentCompat;->k()Lj3/h;

    move-result-object p1

    invoke-virtual {p1}, Lj3/h;->e()Z

    move-result p1

    if-eqz p1, :cond_5

    iput v2, v0, Landroidx/fragment/app/i1;->f:I

    :cond_5
    invoke-virtual {p0}, Landroidx/preference/PreferenceHeaderFragmentCompat;->k()Lj3/h;

    move-result-object p0

    iput-boolean v6, p0, Lj3/h;->D:Z

    iput-boolean v3, p0, Lj3/h;->C:Z

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "remove_animations"

    invoke-static {p1, p2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v6, :cond_6

    move v3, v6

    :cond_6
    xor-int p1, v6, v3

    invoke-virtual {p0, p1}, Lj3/h;->g(Z)Z

    invoke-virtual {v0}, Landroidx/fragment/app/a;->g()I

    :goto_1
    return v6

    :cond_7
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getId()I

    move-result p1

    if-ne p1, v5, :cond_9

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x0;->F()Landroidx/fragment/app/q0;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    invoke-static {v7}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1, v7}, Landroidx/fragment/app/q0;->a(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p1

    const-string v0, "childFragmentManager.fra\u2026.fragment!!\n            )"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroidx/preference/Preference;->g()Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p0

    invoke-static {p0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Landroidx/fragment/app/a;

    invoke-direct {p2, p0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/x0;)V

    iput-boolean v6, p2, Landroidx/fragment/app/i1;->p:Z

    invoke-virtual {p2, p1, v5}, Landroidx/fragment/app/i1;->d(Landroidx/fragment/app/Fragment;I)V

    iput v2, p2, Landroidx/fragment/app/i1;->f:I

    iget-boolean p0, p2, Landroidx/fragment/app/i1;->h:Z

    if-eqz p0, :cond_8

    iput-boolean v6, p2, Landroidx/fragment/app/i1;->g:Z

    const/4 p0, 0x0

    iput-object p0, p2, Landroidx/fragment/app/i1;->i:Ljava/lang/String;

    invoke-virtual {p2}, Landroidx/fragment/app/a;->g()I

    return v6

    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This FragmentTransaction is not allowed to be added to the back stack."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    return v3
.end method

.method public final onAttach(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getParentFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p1

    const-string v0, "parentFragmentManager"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroidx/fragment/app/a;

    invoke-direct {v0, p1}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/x0;)V

    invoke-virtual {v0, p0}, Landroidx/fragment/app/a;->j(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/a;

    invoke-virtual {v0}, Landroidx/fragment/app/a;->g()I

    return-void
.end method

.method public final onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 5

    const-string p2, "inflater"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Lj3/h;

    invoke-virtual {p1}, Landroid/view/LayoutInflater;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Lj3/h;-><init>(Landroid/content/Context;)V

    const p3, 0x7f0a03f9

    invoke-virtual {p2, p3}, Landroid/view/View;->setId(I)V

    new-instance p3, Landroidx/fragment/app/FragmentContainerView;

    invoke-virtual {p1}, Landroid/view/LayoutInflater;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "inflater.context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p3, v0}, Landroidx/fragment/app/FragmentContainerView;-><init>(Landroid/content/Context;)V

    const v0, 0x7f0a03f8

    invoke-virtual {p3, v0}, Landroid/view/View;->setId(I)V

    new-instance v2, Lj3/d;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0705e9

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-direct {v2, v3}, Lj3/d;-><init>(I)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0b00df

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    int-to-float v3, v3

    iput v3, v2, Lj3/d;->a:F

    invoke-virtual {p2, p3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p3, Landroidx/fragment/app/FragmentContainerView;

    invoke-virtual {p1}, Landroid/view/LayoutInflater;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p3, p1}, Landroidx/fragment/app/FragmentContainerView;-><init>(Landroid/content/Context;)V

    const p1, 0x7f0a03f7

    invoke-virtual {p3, p1}, Landroid/view/View;->setId(I)V

    new-instance p1, Lj3/d;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0705e8

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-direct {p1, v1}, Lj3/d;-><init>(I)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b00de

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-float v1, v1

    iput v1, p1, Lj3/d;->a:F

    invoke-virtual {p2, p3, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/fragment/app/x0;->C(I)Landroidx/fragment/app/Fragment;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Landroidx/preference/PreferenceHeaderFragmentCompat;->l()Landroidx/preference/PreferenceFragmentCompat;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p0

    const-string p3, "childFragmentManager"

    invoke-static {p0, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p3, Landroidx/fragment/app/a;

    invoke-direct {p3, p0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/x0;)V

    const/4 p0, 0x1

    iput-boolean p0, p3, Landroidx/fragment/app/i1;->p:Z

    const/4 v1, 0x0

    invoke-virtual {p3, v0, p1, v1, p0}, Landroidx/fragment/app/a;->c(ILandroidx/fragment/app/Fragment;Ljava/lang/String;I)V

    invoke-virtual {p3}, Landroidx/fragment/app/a;->g()I

    :cond_0
    const/4 p0, 0x3

    invoke-virtual {p2, p0}, Lj3/h;->setLockMode(I)V

    return-object p2
.end method

.method public final onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    new-instance p1, Ls2/u;

    invoke-direct {p1, p0}, Ls2/u;-><init>(Landroidx/preference/PreferenceHeaderFragmentCompat;)V

    iput-object p1, p0, Landroidx/preference/PreferenceHeaderFragmentCompat;->e:Ls2/u;

    invoke-virtual {p0}, Landroidx/preference/PreferenceHeaderFragmentCompat;->k()Lj3/h;

    move-result-object p1

    sget-object p2, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ly0/n0;->c(Landroid/view/View;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->isLayoutRequested()Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p1, p0, Landroidx/preference/PreferenceHeaderFragmentCompat;->e:Ls2/u;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/preference/PreferenceHeaderFragmentCompat;->k()Lj3/h;

    move-result-object p2

    iget-boolean p2, p2, Lj3/h;->l:Z

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Landroidx/preference/PreferenceHeaderFragmentCompat;->k()Lj3/h;

    move-result-object p2

    invoke-virtual {p2}, Lj3/h;->e()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Landroidx/activity/k;->b(Z)V

    goto :goto_1

    :cond_1
    new-instance p2, Landroidx/appcompat/widget/o2;

    const/4 v0, 0x2

    invoke-direct {p2, v0, p0}, Landroidx/appcompat/widget/o2;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :goto_1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p1

    new-instance p2, Ls2/t;

    invoke-direct {p2, p0}, Ls2/t;-><init>(Landroidx/preference/PreferenceHeaderFragmentCompat;)V

    iget-object v0, p1, Landroidx/fragment/app/x0;->m:Ljava/util/ArrayList;

    if-nez v0, :cond_2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p1, Landroidx/fragment/app/x0;->m:Ljava/util/ArrayList;

    :cond_2
    iget-object p1, p1, Landroidx/fragment/app/x0;->m:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    instance-of p2, p1, Landroidx/activity/q;

    if-eqz p2, :cond_3

    check-cast p1, Landroidx/activity/q;

    goto :goto_2

    :cond_3
    const/4 p1, 0x0

    :goto_2
    if-eqz p1, :cond_4

    invoke-interface {p1}, Landroidx/activity/q;->getOnBackPressedDispatcher()Landroidx/activity/p;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p2

    iget-object p0, p0, Landroidx/preference/PreferenceHeaderFragmentCompat;->e:Ls2/u;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1, p2, p0}, Landroidx/activity/p;->a(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/k;)V

    :cond_4
    return-void
.end method

.method public final onViewStateRestored(Landroid/os/Bundle;)V
    .locals 4

    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onViewStateRestored(Landroid/os/Bundle;)V

    if-nez p1, :cond_3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p1

    const v0, 0x7f0a03f8

    invoke-virtual {p1, v0}, Landroidx/fragment/app/x0;->C(I)Landroidx/fragment/app/Fragment;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type androidx.preference.PreferenceFragmentCompat"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroidx/preference/PreferenceFragmentCompat;

    iget-object v0, p1, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object v0, v0, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    invoke-virtual {v0}, Landroidx/preference/PreferenceGroup;->a0()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p1, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object v0, v0, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    invoke-virtual {v0}, Landroidx/preference/PreferenceGroup;->a0()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    iget-object v2, p1, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object v2, v2, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    invoke-virtual {v2, v1}, Landroidx/preference/PreferenceGroup;->Z(I)Landroidx/preference/Preference;

    move-result-object v2

    const-string v3, "headerFragment.preferenc\u2026reen.getPreference(index)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v2, Landroidx/preference/Preference;->u:Ljava/lang/String;

    if-nez v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/x0;->F()Landroidx/fragment/app/q0;

    move-result-object p1

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    invoke-virtual {p1, v2}, Landroidx/fragment/app/q0;->a(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p1

    goto :goto_2

    :cond_2
    :goto_1
    const/4 p1, 0x0

    :goto_2
    if-eqz p1, :cond_3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/x0;

    move-result-object p0

    const-string v0, "childFragmentManager"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroidx/fragment/app/a;

    invoke-direct {v0, p0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/x0;)V

    const/4 p0, 0x1

    iput-boolean p0, v0, Landroidx/fragment/app/i1;->p:Z

    const p0, 0x7f0a03f7

    invoke-virtual {v0, p1, p0}, Landroidx/fragment/app/i1;->d(Landroidx/fragment/app/Fragment;I)V

    invoke-virtual {v0}, Landroidx/fragment/app/a;->g()I

    :cond_3
    return-void
.end method
