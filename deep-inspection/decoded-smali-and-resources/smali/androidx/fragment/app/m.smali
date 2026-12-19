.class public final Landroidx/fragment/app/m;
.super Landroidx/fragment/app/v1;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .locals 0

    invoke-direct {p0, p1}, Landroidx/fragment/app/v1;-><init>(Landroid/view/ViewGroup;)V

    return-void
.end method

.method public static j(Landroidx/fragment/app/u1;)V
    .locals 1

    iget-object v0, p0, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    iget-object v0, v0, Landroidx/fragment/app/Fragment;->mView:Landroid/view/View;

    iget p0, p0, Landroidx/fragment/app/u1;->a:I

    invoke-static {p0, v0}, Landroid/support/v4/media/e;->a(ILandroid/view/View;)V

    return-void
.end method

.method public static k(Ljava/util/ArrayList;Landroid/view/View;)V
    .locals 4

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ly0/q0;->k(Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_1

    invoke-static {p0, v2}, Landroidx/fragment/app/m;->k(Ljava/util/ArrayList;Landroid/view/View;)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    return-void
.end method

.method public static l(Landroidx/collection/b;Landroid/view/View;)V
    .locals 4

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ly0/q0;->k(Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0, p1}, Landroidx/collection/k;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_1

    invoke-static {p0, v2}, Landroidx/fragment/app/m;->l(Landroidx/collection/b;Landroid/view/View;)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static m(Landroidx/collection/b;Ljava/util/Collection;)V
    .locals 2

    invoke-virtual {p0}, Landroidx/collection/b;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    sget-object v1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Ly0/q0;->k(Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public final b(Ljava/util/ArrayList;Z)V
    .locals 40

    move-object/from16 v7, p0

    move-object/from16 v0, p1

    move/from16 v1, p2

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v8, 0x0

    const/4 v9, 0x0

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/fragment/app/u1;

    iget-object v6, v4, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    iget-object v6, v6, Landroidx/fragment/app/Fragment;->mView:Landroid/view/View;

    invoke-static {v6}, Landroid/support/v4/media/e;->c(Landroid/view/View;)I

    move-result v6

    iget v12, v4, Landroidx/fragment/app/u1;->a:I

    invoke-static {v12}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result v12

    if-eqz v12, :cond_2

    if-eq v12, v11, :cond_1

    if-eq v12, v10, :cond_2

    if-eq v12, v5, :cond_2

    goto :goto_0

    :cond_1
    if-eq v6, v10, :cond_0

    move-object v9, v4

    goto :goto_0

    :cond_2
    if-ne v6, v10, :cond_0

    if-nez v8, :cond_0

    move-object v8, v4

    goto :goto_0

    :cond_3
    invoke-static {v10}, Landroidx/fragment/app/x0;->I(I)Z

    move-result v2

    const-string v12, " to "

    const-string v13, "FragmentManager"

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Executing operations from "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v15, -0x1

    add-int/2addr v6, v15

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroidx/fragment/app/u1;

    iget-object v6, v6, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_5

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v11, v17

    check-cast v11, Landroidx/fragment/app/u1;

    iget-object v11, v11, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    iget-object v11, v11, Landroidx/fragment/app/Fragment;->mAnimationInfo:Landroidx/fragment/app/x;

    iget-object v3, v6, Landroidx/fragment/app/Fragment;->mAnimationInfo:Landroidx/fragment/app/x;

    iget v5, v3, Landroidx/fragment/app/x;->b:I

    iput v5, v11, Landroidx/fragment/app/x;->b:I

    iget v5, v3, Landroidx/fragment/app/x;->c:I

    iput v5, v11, Landroidx/fragment/app/x;->c:I

    iget v5, v3, Landroidx/fragment/app/x;->d:I

    iput v5, v11, Landroidx/fragment/app/x;->d:I

    iget v3, v3, Landroidx/fragment/app/x;->e:I

    iput v3, v11, Landroidx/fragment/app/x;->e:I

    const/4 v5, 0x3

    const/4 v11, 0x1

    goto :goto_1

    :cond_5
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v5, 0x4

    if-eqz v3, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/u1;

    new-instance v11, Lu0/d;

    invoke-direct {v11}, Lu0/d;-><init>()V

    invoke-virtual {v3}, Landroidx/fragment/app/u1;->d()V

    iget-object v6, v3, Landroidx/fragment/app/u1;->e:Ljava/util/HashSet;

    invoke-virtual {v6, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    new-instance v6, Landroidx/fragment/app/j;

    invoke-direct {v6, v3, v11, v1}, Landroidx/fragment/app/j;-><init>(Landroidx/fragment/app/u1;Lu0/d;Z)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v6, Lu0/d;

    invoke-direct {v6}, Lu0/d;-><init>()V

    invoke-virtual {v3}, Landroidx/fragment/app/u1;->d()V

    iget-object v11, v3, Landroidx/fragment/app/u1;->e:Ljava/util/HashSet;

    invoke-virtual {v11, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    new-instance v11, Landroidx/fragment/app/l;

    if-eqz v1, :cond_6

    if-ne v3, v8, :cond_7

    goto :goto_3

    :cond_6
    if-ne v3, v9, :cond_7

    :goto_3
    const/4 v10, 0x1

    goto :goto_4

    :cond_7
    const/4 v10, 0x0

    :goto_4
    invoke-direct {v11, v3, v6, v1, v10}, Landroidx/fragment/app/l;-><init>(Landroidx/fragment/app/u1;Lu0/d;ZZ)V

    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v6, Landroid/support/v4/media/i;

    invoke-direct {v6, v7, v14, v5, v3}, Landroid/support/v4/media/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v3, v3, Landroidx/fragment/app/u1;->d:Ljava/util/ArrayList;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v10, 0x2

    goto :goto_2

    :cond_8
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v6, 0x0

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_10

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroidx/fragment/app/l;

    invoke-virtual {v10}, Landroidx/fragment/app/k;->b()Z

    move-result v11

    if-eqz v11, :cond_9

    move-object/from16 v28, v2

    move-object/from16 v20, v3

    move-object/from16 v27, v12

    goto/16 :goto_7

    :cond_9
    iget-object v11, v10, Landroidx/fragment/app/l;->c:Ljava/lang/Object;

    invoke-virtual {v10, v11}, Landroidx/fragment/app/l;->c(Ljava/lang/Object;)Landroidx/fragment/app/q1;

    move-result-object v5

    iget-object v15, v10, Landroidx/fragment/app/l;->e:Ljava/lang/Object;

    move-object/from16 v20, v3

    invoke-virtual {v10, v15}, Landroidx/fragment/app/l;->c(Ljava/lang/Object;)Landroidx/fragment/app/q1;

    move-result-object v3

    move-object/from16 v27, v12

    const-string v12, " returned Transition "

    move-object/from16 v28, v2

    const-string v2, "Mixing framework transitions and AndroidX transitions is not allowed. Fragment "

    iget-object v10, v10, Landroidx/fragment/app/k;->a:Landroidx/fragment/app/u1;

    if-eqz v5, :cond_b

    if-eqz v3, :cond_b

    if-ne v5, v3, :cond_a

    goto :goto_6

    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v10, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " which uses a different Transition  type than its shared element transition "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    :goto_6
    if-eqz v5, :cond_c

    move-object v3, v5

    :cond_c
    if-nez v6, :cond_d

    move-object v6, v3

    goto :goto_7

    :cond_d
    if-eqz v3, :cond_f

    if-ne v6, v3, :cond_e

    goto :goto_7

    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v10, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " which uses a different Transition  type than other Fragments."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f
    :goto_7
    move-object/from16 v3, v20

    move-object/from16 v12, v27

    move-object/from16 v2, v28

    const/4 v5, 0x4

    const/4 v15, -0x1

    goto/16 :goto_5

    :cond_10
    move-object/from16 v28, v2

    move-object/from16 v27, v12

    iget-object v10, v7, Landroidx/fragment/app/v1;->a:Landroid/view/ViewGroup;

    if-nez v6, :cond_12

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/l;

    iget-object v3, v2, Landroidx/fragment/app/k;->a:Landroidx/fragment/app/u1;

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2}, Landroidx/fragment/app/k;->a()V

    goto :goto_8

    :cond_11
    move-object v4, v0

    move-object/from16 v26, v8

    move-object/from16 v35, v9

    move-object/from16 v30, v14

    const/4 v0, 0x0

    move-object v14, v13

    goto/16 :goto_2a

    :cond_12
    new-instance v2, Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    new-instance v12, Landroidx/collection/b;

    invoke-direct {v12}, Landroidx/collection/b;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v15

    move-object v7, v8

    move-object/from16 v30, v14

    const/16 v29, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    move-object v14, v9

    :goto_9
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_23

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v33, v15

    move-object/from16 v15, v20

    check-cast v15, Landroidx/fragment/app/l;

    iget-object v15, v15, Landroidx/fragment/app/l;->e:Ljava/lang/Object;

    if-eqz v15, :cond_13

    const/16 v20, 0x1

    goto :goto_a

    :cond_13
    const/16 v20, 0x0

    :goto_a
    if-eqz v20, :cond_22

    if-eqz v7, :cond_22

    if-eqz v14, :cond_22

    invoke-virtual {v6, v15}, Landroidx/fragment/app/q1;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v6, v15}, Landroidx/fragment/app/q1;->r(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    iget-object v14, v14, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    move-object/from16 v34, v4

    invoke-virtual {v14}, Landroidx/fragment/app/Fragment;->getSharedElementSourceNames()Ljava/util/ArrayList;

    move-result-object v4

    iget-object v7, v7, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    move-object/from16 v35, v0

    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->getSharedElementSourceNames()Ljava/util/ArrayList;

    move-result-object v0

    move-object/from16 v36, v2

    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->getSharedElementTargetNames()Ljava/util/ArrayList;

    move-result-object v2

    move-object/from16 v37, v3

    move-object/from16 v38, v6

    const/4 v3, 0x0

    :goto_b
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v3, v6, :cond_15

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v6

    move-object/from16 v20, v2

    const/4 v2, -0x1

    if-eq v6, v2, :cond_14

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v4, v6, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_14
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v2, v20

    goto :goto_b

    :cond_15
    invoke-virtual {v14}, Landroidx/fragment/app/Fragment;->getSharedElementTargetNames()Ljava/util/ArrayList;

    move-result-object v0

    if-nez v1, :cond_16

    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->getExitTransitionCallback()Ln0/s;

    invoke-virtual {v14}, Landroidx/fragment/app/Fragment;->getEnterTransitionCallback()Ln0/s;

    goto :goto_c

    :cond_16
    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->getEnterTransitionCallback()Ln0/s;

    invoke-virtual {v14}, Landroidx/fragment/app/Fragment;->getExitTransitionCallback()Ln0/s;

    :goto_c
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_d
    if-ge v3, v2, :cond_17

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v20

    move/from16 v21, v2

    move-object/from16 v2, v20

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v12, v6, v2}, Landroidx/collection/k;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    move/from16 v2, v21

    goto :goto_d

    :cond_17
    const/4 v2, 0x2

    invoke-static {v2}, Landroidx/fragment/app/x0;->I(I)Z

    move-result v3

    if-eqz v3, :cond_19

    const-string v2, ">>> entering view names <<<"

    invoke-static {v13, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v6, "Name: "

    if-eqz v3, :cond_18

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    move-object/from16 v20, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v2, v20

    goto :goto_e

    :cond_18
    const-string v2, ">>> exiting view names <<<"

    invoke-static {v13, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_19

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    move-object/from16 v20, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v13, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v2, v20

    goto :goto_f

    :cond_19
    new-instance v2, Landroidx/collection/b;

    invoke-direct {v2}, Landroidx/collection/b;-><init>()V

    iget-object v3, v7, Landroidx/fragment/app/Fragment;->mView:Landroid/view/View;

    invoke-static {v2, v3}, Landroidx/fragment/app/m;->l(Landroidx/collection/b;Landroid/view/View;)V

    invoke-static {v2, v4}, Landroidx/collection/j;->h(Landroidx/collection/b;Ljava/util/Collection;)Z

    invoke-virtual {v2}, Landroidx/collection/b;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-static {v12, v3}, Landroidx/collection/j;->h(Landroidx/collection/b;Ljava/util/Collection;)Z

    new-instance v3, Landroidx/collection/b;

    invoke-direct {v3}, Landroidx/collection/b;-><init>()V

    iget-object v6, v14, Landroidx/fragment/app/Fragment;->mView:Landroid/view/View;

    invoke-static {v3, v6}, Landroidx/fragment/app/m;->l(Landroidx/collection/b;Landroid/view/View;)V

    invoke-static {v3, v0}, Landroidx/collection/j;->h(Landroidx/collection/b;Ljava/util/Collection;)Z

    invoke-virtual {v12}, Landroidx/collection/b;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-static {v3, v6}, Landroidx/collection/j;->h(Landroidx/collection/b;Ljava/util/Collection;)Z

    sget-object v6, Landroidx/fragment/app/j1;->a:Landroidx/fragment/app/o1;

    invoke-virtual {v12}, Landroidx/collection/k;->size()I

    move-result v6

    const/16 v26, -0x1

    add-int/lit8 v6, v6, -0x1

    :goto_10
    if-ltz v6, :cond_1b

    invoke-virtual {v12, v6}, Landroidx/collection/k;->valueAt(I)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v39, v13

    move-object/from16 v13, v20

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v3, v13}, Landroidx/collection/k;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_1a

    invoke-virtual {v12, v6}, Landroidx/collection/k;->removeAt(I)Ljava/lang/Object;

    :cond_1a
    add-int/lit8 v6, v6, -0x1

    move-object/from16 v13, v39

    goto :goto_10

    :cond_1b
    move-object/from16 v39, v13

    invoke-virtual {v12}, Landroidx/collection/b;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-static {v2, v6}, Landroidx/fragment/app/m;->m(Landroidx/collection/b;Ljava/util/Collection;)V

    invoke-virtual {v12}, Landroidx/collection/b;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-static {v3, v6}, Landroidx/fragment/app/m;->m(Landroidx/collection/b;Ljava/util/Collection;)V

    invoke-virtual {v12}, Landroidx/collection/k;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1c

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v11}, Ljava/util/ArrayList;->clear()V

    move-object v7, v8

    move-object v14, v9

    move-object/from16 v4, v35

    move-object/from16 v0, v36

    move-object/from16 v3, v37

    move-object/from16 v6, v38

    const/16 v31, 0x0

    goto/16 :goto_16

    :cond_1c
    if-eqz v1, :cond_1d

    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->getEnterTransitionCallback()Ln0/s;

    goto :goto_11

    :cond_1d
    invoke-virtual {v14}, Landroidx/fragment/app/Fragment;->getEnterTransitionCallback()Ln0/s;

    :goto_11
    new-instance v6, Landroidx/fragment/app/g;

    invoke-direct {v6, v9, v8, v1, v3}, Landroidx/fragment/app/g;-><init>(Landroidx/fragment/app/u1;Landroidx/fragment/app/u1;ZLandroidx/collection/b;)V

    invoke-static {v10, v6}, Ly0/y;->a(Landroid/view/View;Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Landroidx/collection/b;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_12
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    invoke-static {v5, v7}, Landroidx/fragment/app/m;->k(Ljava/util/ArrayList;Landroid/view/View;)V

    goto :goto_12

    :cond_1e
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1f

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroidx/collection/k;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    move-object/from16 v6, v38

    invoke-virtual {v6, v2, v15}, Landroidx/fragment/app/q1;->m(Landroid/view/View;Ljava/lang/Object;)V

    move-object/from16 v29, v2

    goto :goto_13

    :cond_1f
    move-object/from16 v6, v38

    :goto_13
    invoke-virtual {v3}, Landroidx/collection/b;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_20

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-static {v11, v4}, Landroidx/fragment/app/m;->k(Ljava/util/ArrayList;Landroid/view/View;)V

    goto :goto_14

    :cond_20
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_21

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroidx/collection/k;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_21

    new-instance v2, Landroidx/fragment/app/h;

    move-object/from16 v3, v37

    invoke-direct {v2, v6, v0, v3}, Landroidx/fragment/app/h;-><init>(Landroidx/fragment/app/q1;Landroid/view/View;Landroid/graphics/Rect;)V

    invoke-static {v10, v2}, Ly0/y;->a(Landroid/view/View;Ljava/lang/Runnable;)V

    move-object/from16 v0, v36

    const/16 v32, 0x1

    goto :goto_15

    :cond_21
    move-object/from16 v3, v37

    move-object/from16 v0, v36

    :goto_15
    invoke-virtual {v6, v15, v0, v5}, Landroidx/fragment/app/q1;->p(Ljava/lang/Object;Landroid/view/View;Ljava/util/ArrayList;)V

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v20, v6

    move-object/from16 v21, v15

    move-object/from16 v24, v15

    move-object/from16 v25, v11

    invoke-virtual/range {v20 .. v25}, Landroidx/fragment/app/q1;->l(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;)V

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    move-object/from16 v4, v35

    invoke-virtual {v4, v8, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v4, v9, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v7, v8

    move-object v14, v9

    move-object/from16 v31, v15

    goto :goto_16

    :cond_22
    move-object/from16 v34, v4

    move-object/from16 v39, v13

    const/16 v26, -0x1

    move-object v4, v0

    move-object v0, v2

    :goto_16
    move-object v2, v0

    move-object v0, v4

    move-object/from16 v15, v33

    move-object/from16 v4, v34

    move-object/from16 v13, v39

    goto/16 :goto_9

    :cond_23
    move-object/from16 v34, v4

    move-object/from16 v39, v13

    move-object v4, v0

    move-object v0, v2

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {v34 .. v34}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v13, 0x0

    const/4 v15, 0x0

    :goto_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_30

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    move-object/from16 p2, v2

    move-object/from16 v2, v20

    check-cast v2, Landroidx/fragment/app/l;

    invoke-virtual {v2}, Landroidx/fragment/app/k;->b()Z

    move-result v20

    move-object/from16 v26, v8

    iget-object v8, v2, Landroidx/fragment/app/k;->a:Landroidx/fragment/app/u1;

    if-eqz v20, :cond_24

    move-object/from16 v33, v12

    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v4, v8, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2}, Landroidx/fragment/app/k;->a()V

    move-object/from16 v20, v0

    move-object v0, v7

    move-object/from16 v35, v9

    move-object/from16 v9, v29

    move-object/from16 v7, p0

    goto/16 :goto_1d

    :cond_24
    move-object/from16 v33, v12

    iget-object v12, v2, Landroidx/fragment/app/l;->c:Ljava/lang/Object;

    invoke-virtual {v6, v12}, Landroidx/fragment/app/q1;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v35, v9

    move-object/from16 v9, v31

    if-eqz v9, :cond_26

    if-eq v8, v7, :cond_25

    if-ne v8, v14, :cond_26

    :cond_25
    const/4 v14, 0x1

    goto :goto_18

    :cond_26
    const/4 v14, 0x0

    :goto_18
    if-nez v12, :cond_28

    if-nez v14, :cond_27

    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v4, v8, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2}, Landroidx/fragment/app/k;->a()V

    :cond_27
    move-object/from16 v20, v0

    move-object v0, v7

    move-object/from16 v31, v9

    move-object/from16 v9, v29

    move-object/from16 v7, p0

    goto/16 :goto_1c

    :cond_28
    move-object/from16 v31, v9

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v36, v15

    iget-object v15, v8, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    iget-object v15, v15, Landroidx/fragment/app/Fragment;->mView:Landroid/view/View;

    invoke-static {v9, v15}, Landroidx/fragment/app/m;->k(Ljava/util/ArrayList;Landroid/view/View;)V

    if-eqz v14, :cond_2a

    if-ne v8, v7, :cond_29

    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    goto :goto_19

    :cond_29
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    :cond_2a
    :goto_19
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_2c

    invoke-virtual {v6, v0, v12}, Landroidx/fragment/app/q1;->a(Landroid/view/View;Ljava/lang/Object;)V

    :cond_2b
    move-object/from16 v20, v0

    move-object v0, v7

    move-object/from16 v7, p0

    goto :goto_1a

    :cond_2c
    invoke-virtual {v6, v12, v9}, Landroidx/fragment/app/q1;->b(Ljava/lang/Object;Ljava/util/ArrayList;)V

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v20, v6

    move-object/from16 v21, v12

    move-object/from16 v22, v12

    move-object/from16 v23, v9

    invoke-virtual/range {v20 .. v25}, Landroidx/fragment/app/q1;->l(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;Ljava/util/ArrayList;)V

    iget v14, v8, Landroidx/fragment/app/u1;->a:I

    const/4 v15, 0x3

    if-ne v14, v15, :cond_2b

    move-object/from16 v14, v30

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v15, v8, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    iget-object v15, v15, Landroidx/fragment/app/Fragment;->mView:Landroid/view/View;

    invoke-virtual {v6, v12, v15, v9}, Landroidx/fragment/app/q1;->k(Ljava/lang/Object;Landroid/view/View;Ljava/util/ArrayList;)V

    new-instance v15, Landroidx/fragment/app/i;

    move-object/from16 v20, v0

    move-object v0, v7

    const/4 v14, 0x0

    move-object/from16 v7, p0

    invoke-direct {v15, v14, v7, v9}, Landroidx/fragment/app/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v10, v15}, Ly0/y;->a(Landroid/view/View;Ljava/lang/Runnable;)V

    :goto_1a
    iget v14, v8, Landroidx/fragment/app/u1;->a:I

    const/4 v15, 0x2

    if-ne v14, v15, :cond_2e

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    if-eqz v32, :cond_2d

    invoke-virtual {v6, v12, v3}, Landroidx/fragment/app/q1;->n(Ljava/lang/Object;Landroid/graphics/Rect;)V

    :cond_2d
    move-object/from16 v9, v29

    goto :goto_1b

    :cond_2e
    move-object/from16 v9, v29

    invoke-virtual {v6, v9, v12}, Landroidx/fragment/app/q1;->m(Landroid/view/View;Ljava/lang/Object;)V

    :goto_1b
    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v8, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v2, v2, Landroidx/fragment/app/l;->d:Z

    if-eqz v2, :cond_2f

    invoke-virtual {v6, v13, v12}, Landroidx/fragment/app/q1;->j(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    move-object/from16 v15, v36

    goto :goto_1c

    :cond_2f
    move-object/from16 v2, v36

    invoke-virtual {v6, v2, v12}, Landroidx/fragment/app/q1;->j(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    :goto_1c
    move-object/from16 v14, v35

    :goto_1d
    move-object/from16 v2, p2

    move-object v7, v0

    move-object/from16 v29, v9

    move-object/from16 v0, v20

    move-object/from16 v8, v26

    move-object/from16 v12, v33

    move-object/from16 v9, v35

    goto/16 :goto_17

    :cond_30
    move-object v0, v7

    move-object/from16 v26, v8

    move-object/from16 v35, v9

    move-object/from16 v33, v12

    move-object v2, v15

    move-object/from16 v8, v31

    move-object/from16 v7, p0

    invoke-virtual {v6, v13, v2, v8}, Landroidx/fragment/app/q1;->i(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_31

    move-object/from16 v14, v39

    :goto_1e
    const/4 v0, 0x0

    goto/16 :goto_2a

    :cond_31
    invoke-virtual/range {v34 .. v34}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_39

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/fragment/app/l;

    invoke-virtual {v9}, Landroidx/fragment/app/k;->b()Z

    move-result v12

    if-eqz v12, :cond_32

    goto :goto_1f

    :cond_32
    iget-object v12, v9, Landroidx/fragment/app/k;->a:Landroidx/fragment/app/u1;

    move-object/from16 v13, v35

    if-eqz v8, :cond_34

    if-eq v12, v0, :cond_33

    if-ne v12, v13, :cond_34

    :cond_33
    const/4 v14, 0x1

    goto :goto_20

    :cond_34
    const/4 v14, 0x0

    :goto_20
    iget-object v15, v9, Landroidx/fragment/app/l;->c:Ljava/lang/Object;

    if-nez v15, :cond_36

    if-eqz v14, :cond_35

    goto :goto_21

    :cond_35
    move-object/from16 v20, v0

    move-object/from16 v14, v39

    goto :goto_23

    :cond_36
    :goto_21
    sget-object v14, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v10}, Ly0/n0;->c(Landroid/view/View;)Z

    move-result v14

    if-nez v14, :cond_38

    const/4 v14, 0x2

    invoke-static {v14}, Landroidx/fragment/app/x0;->I(I)Z

    move-result v15

    if-eqz v15, :cond_37

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "SpecialEffectsController: Container "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v15, " has not been laid out. Completing operation "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    move-object/from16 v14, v39

    invoke-static {v14, v12}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_22

    :cond_37
    move-object/from16 v14, v39

    :goto_22
    invoke-virtual {v9}, Landroidx/fragment/app/k;->a()V

    move-object/from16 v20, v0

    goto :goto_23

    :cond_38
    move-object/from16 v14, v39

    iget-object v15, v12, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    new-instance v15, Landroid/support/v4/media/i;

    move-object/from16 v20, v0

    const/4 v0, 0x5

    invoke-direct {v15, v7, v9, v0, v12}, Landroid/support/v4/media/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v0, v9, Landroidx/fragment/app/k;->b:Lu0/d;

    invoke-virtual {v6, v2, v0, v15}, Landroidx/fragment/app/q1;->o(Ljava/lang/Object;Lu0/d;Landroid/support/v4/media/i;)V

    :goto_23
    move-object/from16 v35, v13

    move-object/from16 v39, v14

    move-object/from16 v0, v20

    goto :goto_1f

    :cond_39
    move-object/from16 v13, v35

    move-object/from16 v14, v39

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v10}, Ly0/n0;->c(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_3a

    move-object/from16 v35, v13

    goto/16 :goto_1e

    :cond_3a
    const/4 v0, 0x4

    invoke-static {v0, v1}, Landroidx/fragment/app/j1;->a(ILjava/util/ArrayList;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v9, 0x0

    :goto_24
    if-ge v9, v3, :cond_3b

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    sget-object v15, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v12}, Ly0/q0;->k(Landroid/view/View;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v15, 0x0

    invoke-static {v12, v15}, Ly0/q0;->v(Landroid/view/View;Ljava/lang/String;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_24

    :cond_3b
    const/4 v9, 0x2

    invoke-static {v9}, Landroidx/fragment/app/x0;->I(I)Z

    move-result v3

    if-eqz v3, :cond_3d

    const-string v3, ">>>>> Beginning transition <<<<<"

    invoke-static {v14, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v3, ">>>>> SharedElementFirstOutViews <<<<<"

    invoke-static {v14, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_25
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v12, " Name: "

    const-string v15, "View: "

    if-eqz v9, :cond_3c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    move-object/from16 p2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9}, Ly0/q0;->k(Landroid/view/View;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v3, p2

    goto :goto_25

    :cond_3c
    const-string v3, ">>>>> SharedElementLastInViews <<<<<"

    invoke-static {v14, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_26
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    move-object/from16 p2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9}, Ly0/q0;->k(Landroid/view/View;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v3, p2

    goto :goto_26

    :cond_3d
    invoke-virtual {v6, v10, v2}, Landroidx/fragment/app/q1;->c(Landroid/view/ViewGroup;Ljava/lang/Object;)V

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x0

    :goto_27
    if-ge v9, v2, :cond_41

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/view/View;

    sget-object v15, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v12}, Ly0/q0;->k(Landroid/view/View;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v3, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-nez v15, :cond_3e

    move-object/from16 v35, v13

    goto :goto_29

    :cond_3e
    move-object/from16 v35, v13

    const/4 v13, 0x0

    invoke-static {v12, v13}, Ly0/q0;->v(Landroid/view/View;Ljava/lang/String;)V

    move-object/from16 v12, v33

    invoke-interface {v12, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v13, v17

    check-cast v13, Ljava/lang/String;

    const/4 v12, 0x0

    :goto_28
    if-ge v12, v2, :cond_40

    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3f

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    invoke-static {v7, v15}, Ly0/q0;->v(Landroid/view/View;Ljava/lang/String;)V

    goto :goto_29

    :cond_3f
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v7, p0

    goto :goto_28

    :cond_40
    :goto_29
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v7, p0

    move-object/from16 v13, v35

    goto :goto_27

    :cond_41
    move-object/from16 v35, v13

    new-instance v7, Landroidx/fragment/app/p1;

    move-object/from16 v20, v7

    move/from16 v21, v2

    move-object/from16 v22, v11

    move-object/from16 v23, v0

    move-object/from16 v24, v5

    move-object/from16 v25, v3

    invoke-direct/range {v20 .. v25}, Landroidx/fragment/app/p1;-><init>(ILjava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    invoke-static {v10, v7}, Ly0/y;->a(Landroid/view/View;Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    invoke-static {v0, v1}, Landroidx/fragment/app/j1;->a(ILjava/util/ArrayList;)V

    invoke-virtual {v6, v8, v5, v11}, Landroidx/fragment/app/q1;->q(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :goto_2a
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v1}, Ljava/util/HashMap;->containsValue(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {v28 .. v28}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v9, v0

    :goto_2b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v11, " has started."

    if-eqz v3, :cond_4a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/j;

    invoke-virtual {v3}, Landroidx/fragment/app/k;->b()Z

    move-result v5

    if-eqz v5, :cond_42

    invoke-virtual {v3}, Landroidx/fragment/app/k;->a()V

    goto :goto_2b

    :cond_42
    invoke-virtual {v3, v8}, Landroidx/fragment/app/j;->c(Landroid/content/Context;)Landroidx/fragment/app/e0;

    move-result-object v5

    if-nez v5, :cond_43

    invoke-virtual {v3}, Landroidx/fragment/app/k;->a()V

    goto :goto_2b

    :cond_43
    iget-object v5, v5, Landroidx/fragment/app/e0;->b:Landroid/animation/Animator;

    if-nez v5, :cond_44

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2b

    :cond_44
    iget-object v6, v3, Landroidx/fragment/app/k;->a:Landroidx/fragment/app/u1;

    iget-object v12, v6, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    sget-object v13, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_46

    const/4 v13, 0x2

    invoke-static {v13}, Landroidx/fragment/app/x0;->I(I)Z

    move-result v5

    if-eqz v5, :cond_45

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Ignoring Animator set on "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " as this Fragment was involved in a Transition."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_45
    invoke-virtual {v3}, Landroidx/fragment/app/k;->a()V

    goto :goto_2b

    :cond_46
    iget v9, v6, Landroidx/fragment/app/u1;->a:I

    const/4 v13, 0x3

    if-ne v9, v13, :cond_47

    const/16 v22, 0x1

    goto :goto_2c

    :cond_47
    move/from16 v22, v0

    :goto_2c
    if-eqz v22, :cond_48

    move-object/from16 v15, v30

    invoke-virtual {v15, v6}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_2d

    :cond_48
    move-object/from16 v15, v30

    :goto_2d
    iget-object v9, v12, Landroidx/fragment/app/Fragment;->mView:Landroid/view/View;

    invoke-virtual {v10, v9}, Landroid/view/ViewGroup;->startViewTransition(Landroid/view/View;)V

    new-instance v12, Landroidx/fragment/app/d;

    move-object/from16 v19, v12

    move-object/from16 v20, v10

    move-object/from16 v21, v9

    move-object/from16 v23, v6

    move-object/from16 v24, v3

    invoke-direct/range {v19 .. v24}, Landroidx/fragment/app/d;-><init>(Landroid/view/ViewGroup;Landroid/view/View;ZLandroidx/fragment/app/u1;Landroidx/fragment/app/j;)V

    invoke-virtual {v5, v12}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v5, v9}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    invoke-virtual {v5}, Landroid/animation/Animator;->start()V

    const/4 v9, 0x2

    invoke-static {v9}, Landroidx/fragment/app/x0;->I(I)Z

    move-result v12

    if-eqz v12, :cond_49

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v12, "Animator from operation "

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v14, v9}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_49
    new-instance v9, Lfe/g;

    move-object/from16 v12, p0

    invoke-direct {v9, v12, v5, v6}, Lfe/g;-><init>(Ljava/lang/Object;Landroid/animation/Animator;Landroidx/fragment/app/u1;)V

    iget-object v3, v3, Landroidx/fragment/app/k;->b:Lu0/d;

    invoke-virtual {v3, v9}, Lu0/d;->b(Lu0/c;)V

    move-object/from16 v30, v15

    const/4 v9, 0x1

    goto/16 :goto_2b

    :cond_4a
    move-object/from16 v12, p0

    move-object/from16 v15, v30

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2e
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_51

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroidx/fragment/app/j;

    iget-object v5, v6, Landroidx/fragment/app/k;->a:Landroidx/fragment/app/u1;

    iget-object v0, v5, Landroidx/fragment/app/u1;->c:Landroidx/fragment/app/Fragment;

    const-string v1, "Ignoring Animation set on "

    if-eqz v7, :cond_4c

    const/4 v2, 0x2

    invoke-static {v2}, Landroidx/fragment/app/x0;->I(I)Z

    move-result v3

    if-eqz v3, :cond_4b

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " as Animations cannot run alongside Transitions."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4b
    invoke-virtual {v6}, Landroidx/fragment/app/k;->a()V

    goto :goto_2e

    :cond_4c
    if-eqz v9, :cond_4e

    const/4 v2, 0x2

    invoke-static {v2}, Landroidx/fragment/app/x0;->I(I)Z

    move-result v3

    if-eqz v3, :cond_4d

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " as Animations cannot run alongside Animators."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4d
    invoke-virtual {v6}, Landroidx/fragment/app/k;->a()V

    goto :goto_2e

    :cond_4e
    iget-object v2, v0, Landroidx/fragment/app/Fragment;->mView:Landroid/view/View;

    invoke-virtual {v6, v8}, Landroidx/fragment/app/j;->c(Landroid/content/Context;)Landroidx/fragment/app/e0;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Landroidx/fragment/app/e0;->a:Landroid/view/animation/Animation;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v5, Landroidx/fragment/app/u1;->a:I

    const/4 v4, 0x1

    if-eq v1, v4, :cond_4f

    invoke-virtual {v2, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    invoke-virtual {v6}, Landroidx/fragment/app/k;->a()V

    goto :goto_2f

    :cond_4f
    invoke-virtual {v10, v2}, Landroid/view/ViewGroup;->startViewTransition(Landroid/view/View;)V

    new-instance v1, Landroidx/fragment/app/f0;

    invoke-direct {v1, v0, v10, v2}, Landroidx/fragment/app/f0;-><init>(Landroid/view/animation/Animation;Landroid/view/ViewGroup;Landroid/view/View;)V

    new-instance v0, Landroidx/fragment/app/f;

    invoke-direct {v0, v5, v10, v2, v6}, Landroidx/fragment/app/f;-><init>(Landroidx/fragment/app/u1;Landroid/view/ViewGroup;Landroid/view/View;Landroidx/fragment/app/j;)V

    invoke-virtual {v1, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/x0;->I(I)Z

    move-result v1

    if-eqz v1, :cond_50

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Animation from operation "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_50
    :goto_2f
    new-instance v3, Lw8/h;

    const/16 v17, 0x1

    move-object v0, v3

    move-object/from16 v1, p0

    move/from16 p1, v7

    move-object v7, v3

    move-object v3, v10

    move/from16 v18, v4

    move-object v4, v6

    move-object/from16 p2, v8

    move-object v8, v6

    move/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lw8/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v0, v8, Landroidx/fragment/app/k;->b:Lu0/d;

    invoke-virtual {v0, v7}, Lu0/d;->b(Lu0/c;)V

    move/from16 v7, p1

    move-object/from16 v8, p2

    goto/16 :goto_2e

    :cond_51
    invoke-virtual {v15}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_52

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/u1;

    invoke-static {v1}, Landroidx/fragment/app/m;->j(Landroidx/fragment/app/u1;)V

    goto :goto_30

    :cond_52
    invoke-virtual {v15}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/x0;->I(I)Z

    move-result v0

    if-eqz v0, :cond_53

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Completed executing operations from "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v8, v26

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, v35

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_53
    return-void
.end method
