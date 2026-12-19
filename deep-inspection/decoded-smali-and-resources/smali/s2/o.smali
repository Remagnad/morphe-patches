.class public final Ls2/o;
.super Landroidx/recyclerview/widget/u1;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public b:Landroid/graphics/drawable/Drawable;

.field public c:I

.field public d:Z

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Ls2/o;->a:I

    iput-object p2, p0, Ls2/o;->e:Ljava/lang/Object;

    invoke-direct {p0}, Landroidx/recyclerview/widget/u1;-><init>()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Ls2/o;->d:Z

    return-void
.end method


# virtual methods
.method public final i(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/p2;)V
    .locals 12

    iget p3, p0, Ls2/o;->a:I

    const/4 v0, 0x0

    iget-object v1, p0, Ls2/o;->e:Ljava/lang/Object;

    const/4 v2, 0x0

    packed-switch p3, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p3

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v3

    move v4, v2

    :goto_0
    if-ge v4, p3, :cond_5

    invoke-virtual {p2, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object v6

    instance-of v7, v6, Ls2/c0;

    if-eqz v7, :cond_0

    check-cast v6, Ls2/c0;

    iget v7, v6, Ls2/c0;->l:I

    goto :goto_1

    :cond_0
    move-object v6, v0

    move v7, v2

    :goto_1
    invoke-virtual {v5}, Landroid/view/View;->getY()F

    move-result v8

    float-to-int v8, v8

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v9

    add-int/2addr v9, v8

    iget-object v8, p0, Ls2/o;->b:Landroid/graphics/drawable/Drawable;

    if-eqz v8, :cond_1

    invoke-virtual {p0, p2, v5}, Ls2/o;->l(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)Z

    move-result v8

    if-eqz v8, :cond_1

    iget-object v8, p0, Ls2/o;->b:Landroid/graphics/drawable/Drawable;

    iget v10, p0, Ls2/o;->c:I

    add-int/2addr v10, v9

    invoke-virtual {v8, v7, v9, v3, v10}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v7, p0, Ls2/o;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_1
    move-object v7, v1

    check-cast v7, Landroidx/preference/PreferenceFragment;

    iget-boolean v8, v7, Landroidx/preference/PreferenceFragment;->p:Z

    if-eqz v8, :cond_4

    if-eqz v6, :cond_4

    iget-boolean v8, v6, Ls2/c0;->n:Z

    if-nez v8, :cond_2

    goto :goto_2

    :cond_2
    iget-boolean v8, v6, Ls2/c0;->o:Z

    if-eqz v8, :cond_3

    iget-object v8, v7, Landroidx/preference/PreferenceFragment;->n:Li/c;

    iget v6, v6, Ls2/c0;->m:I

    invoke-virtual {v8, v6}, Li/b;->d(I)V

    iget-object v6, v7, Landroidx/preference/PreferenceFragment;->n:Li/c;

    invoke-virtual {v6, v5, p1}, Li/c;->a(Landroid/view/View;Landroid/graphics/Canvas;)V

    goto :goto_2

    :cond_3
    iget-object v8, v7, Landroidx/preference/PreferenceFragment;->l:Li/b;

    iget v6, v6, Ls2/c0;->m:I

    invoke-virtual {v8, v6}, Li/b;->d(I)V

    iget-object v6, v7, Landroidx/preference/PreferenceFragment;->l:Li/b;

    invoke-virtual {v6, v5, p1}, Li/b;->a(Landroid/view/View;Landroid/graphics/Canvas;)V

    :cond_4
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    check-cast v1, Landroidx/preference/PreferenceFragment;

    iget-boolean p0, v1, Landroidx/preference/PreferenceFragment;->p:Z

    if-eqz p0, :cond_6

    iget-object p0, v1, Landroidx/preference/PreferenceFragment;->m:Li/b;

    iget-object p2, p0, Li/b;->h:Landroid/graphics/Rect;

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    invoke-virtual {p0, p1}, Li/b;->b(Landroid/graphics/Canvas;)V

    :cond_6
    return-void

    :goto_3
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p3

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v3

    move v4, v2

    :goto_4
    if-ge v4, p3, :cond_e

    invoke-virtual {p2, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {p2, v5}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object v6

    instance-of v7, v6, Ls2/c0;

    if-eqz v7, :cond_7

    check-cast v6, Ls2/c0;

    iget v7, v6, Ls2/c0;->l:I

    goto :goto_5

    :cond_7
    move-object v6, v0

    move v7, v2

    :goto_5
    move-object v8, v1

    check-cast v8, Landroidx/preference/PreferenceFragmentCompat;

    invoke-virtual {v8}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v9

    const/4 v10, 0x1

    if-ne v9, v10, :cond_8

    goto :goto_6

    :cond_8
    move v10, v2

    :goto_6
    invoke-virtual {v5}, Landroid/view/View;->getY()F

    move-result v9

    float-to-int v9, v9

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v11

    add-int/2addr v11, v9

    iget-object v9, p0, Ls2/o;->b:Landroid/graphics/drawable/Drawable;

    if-eqz v9, :cond_a

    invoke-virtual {p0, p2, v5}, Ls2/o;->l(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)Z

    move-result v9

    if-eqz v9, :cond_a

    if-eqz v10, :cond_9

    iget-object v9, p0, Ls2/o;->b:Landroid/graphics/drawable/Drawable;

    sub-int v7, v3, v7

    iget v10, p0, Ls2/o;->c:I

    add-int/2addr v10, v11

    invoke-virtual {v9, v2, v11, v7, v10}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_7

    :cond_9
    iget-object v9, p0, Ls2/o;->b:Landroid/graphics/drawable/Drawable;

    iget v10, p0, Ls2/o;->c:I

    add-int/2addr v10, v11

    invoke-virtual {v9, v7, v11, v3, v10}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :goto_7
    iget-object v7, p0, Ls2/o;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_a
    iget-boolean v7, v8, Landroidx/preference/PreferenceFragmentCompat;->q:Z

    if-eqz v7, :cond_d

    if-eqz v6, :cond_d

    iget-boolean v7, v6, Ls2/c0;->n:Z

    if-nez v7, :cond_b

    goto :goto_8

    :cond_b
    iget-boolean v7, v6, Ls2/c0;->o:Z

    if-eqz v7, :cond_c

    iget-object v7, v8, Landroidx/preference/PreferenceFragmentCompat;->o:Li/c;

    iget v6, v6, Ls2/c0;->m:I

    invoke-virtual {v7, v6}, Li/b;->d(I)V

    iget-object v6, v8, Landroidx/preference/PreferenceFragmentCompat;->o:Li/c;

    invoke-virtual {v6, v5, p1}, Li/c;->a(Landroid/view/View;Landroid/graphics/Canvas;)V

    goto :goto_8

    :cond_c
    iget-object v7, v8, Landroidx/preference/PreferenceFragmentCompat;->m:Li/b;

    iget v6, v6, Ls2/c0;->m:I

    invoke-virtual {v7, v6}, Li/b;->d(I)V

    iget-object v6, v8, Landroidx/preference/PreferenceFragmentCompat;->m:Li/b;

    invoke-virtual {v6, v5, p1}, Li/b;->a(Landroid/view/View;Landroid/graphics/Canvas;)V

    :cond_d
    :goto_8
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_4

    :cond_e
    check-cast v1, Landroidx/preference/PreferenceFragmentCompat;

    iget-boolean p0, v1, Landroidx/preference/PreferenceFragmentCompat;->q:Z

    if-eqz p0, :cond_f

    iget-object p0, v1, Landroidx/preference/PreferenceFragmentCompat;->n:Li/b;

    iget-object p2, p0, Li/b;->h:Landroid/graphics/Rect;

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    invoke-virtual {p0, p1}, Li/b;->b(Landroid/graphics/Canvas;)V

    :cond_f
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final j(Landroid/graphics/drawable/Drawable;)V
    .locals 3

    iget v0, p0, Ls2/o;->a:I

    iget-object v1, p0, Ls2/o;->e:Ljava/lang/Object;

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p0, Ls2/o;->c:I

    goto :goto_0

    :cond_0
    iput v2, p0, Ls2/o;->c:I

    :goto_0
    iput-object p1, p0, Ls2/o;->b:Landroid/graphics/drawable/Drawable;

    check-cast v1, Landroidx/preference/PreferenceFragment;

    iget-object p0, v1, Landroidx/preference/PreferenceFragment;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->invalidateItemDecorations()V

    return-void

    :goto_1
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    iput v0, p0, Ls2/o;->c:I

    goto :goto_2

    :cond_1
    iput v2, p0, Ls2/o;->c:I

    :goto_2
    iput-object p1, p0, Ls2/o;->b:Landroid/graphics/drawable/Drawable;

    check-cast v1, Landroidx/preference/PreferenceFragmentCompat;

    iget-object p0, v1, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->invalidateItemDecorations()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final k(I)V
    .locals 2

    iget v0, p0, Ls2/o;->a:I

    iget-object v1, p0, Ls2/o;->e:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iput p1, p0, Ls2/o;->c:I

    check-cast v1, Landroidx/preference/PreferenceFragment;

    iget-object p0, v1, Landroidx/preference/PreferenceFragment;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->invalidateItemDecorations()V

    return-void

    :goto_0
    iput p1, p0, Ls2/o;->c:I

    check-cast v1, Landroidx/preference/PreferenceFragmentCompat;

    iget-object p0, v1, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->invalidateItemDecorations()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final l(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)Z
    .locals 4

    iget v0, p0, Ls2/o;->a:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object v0

    instance-of v3, v0, Ls2/c0;

    if-eqz v3, :cond_0

    check-cast v0, Ls2/c0;

    iget-boolean v0, v0, Ls2/c0;->k:Z

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    iget-boolean p0, p0, Ls2/o;->d:Z

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p2

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v1

    if-ge p2, v0, :cond_3

    add-int/2addr p2, v1

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    instance-of p1, p0, Ls2/c0;

    if-eqz p1, :cond_2

    check-cast p0, Ls2/c0;

    iget-boolean p0, p0, Ls2/c0;->j:Z

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    move v2, v1

    goto :goto_2

    :cond_3
    move v2, p0

    :goto_2
    return v2

    :goto_3
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object v0

    instance-of v3, v0, Ls2/c0;

    if-eqz v3, :cond_4

    check-cast v0, Ls2/c0;

    iget-boolean v0, v0, Ls2/c0;->k:Z

    if-eqz v0, :cond_4

    move v0, v1

    goto :goto_4

    :cond_4
    move v0, v2

    :goto_4
    if-nez v0, :cond_5

    goto :goto_6

    :cond_5
    iget-boolean p0, p0, Ls2/o;->d:Z

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p2

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    sub-int/2addr v0, v1

    if-ge p2, v0, :cond_7

    add-int/2addr p2, v1

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    instance-of p1, p0, Ls2/c0;

    if-eqz p1, :cond_6

    check-cast p0, Ls2/c0;

    iget-boolean p0, p0, Ls2/c0;->j:Z

    if-eqz p0, :cond_6

    goto :goto_5

    :cond_6
    move v1, v2

    :goto_5
    move v2, v1

    goto :goto_6

    :cond_7
    move v2, p0

    :goto_6
    return v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
