.class public final Lk0/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lk0/g;->e:I

    iput-object p2, p0, Lk0/g;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPreDraw()Z
    .locals 12

    iget v0, p0, Lk0/g;->e:I

    const/4 v1, 0x0

    const v2, 0x3fa66666    # 1.3f

    const/4 v3, 0x2

    const v4, 0x3f8ccccd    # 1.1f

    const/16 v5, 0x19b

    const/16 v6, 0x140

    const/4 v7, 0x0

    iget-object v8, p0, Lk0/g;->h:Ljava/lang/Object;

    const/4 v9, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    check-cast v8, Lcom/google/android/setupcompat/internal/TemplateLayout;

    invoke-virtual {v8}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    iget-object v0, v8, Lcom/google/android/setupcompat/internal/TemplateLayout;->j:Lk0/g;

    invoke-virtual {p0, v0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    iget p0, v8, Lcom/google/android/setupcompat/internal/TemplateLayout;->i:F

    invoke-virtual {v8, p0}, Lcom/google/android/setupcompat/internal/TemplateLayout;->setXFraction(F)V

    return v9

    :pswitch_1
    check-cast v8, Lq6/j;

    iget-object p0, v8, Lq6/j;->s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {p0}, Landroid/view/View;->getRotation()F

    move-result p0

    iget v0, v8, Lq6/j;->o:F

    cmpl-float v0, v0, p0

    if-eqz v0, :cond_0

    iput p0, v8, Lq6/j;->o:F

    invoke-virtual {v8}, Lq6/j;->p()V

    :cond_0
    return v9

    :pswitch_2
    check-cast v8, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;

    iget-object v0, v8, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->H:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    iget-object p0, v8, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->H:Landroid/view/View;

    const v0, 0x102002f

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    iput-object p0, v8, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->J:Landroid/view/View;

    iget-object p0, v8, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->H:Landroid/view/View;

    const v0, 0x1020030

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    iput-object p0, v8, Lcom/google/android/material/appbar/SeslImmersiveScrollBehavior;->K:Landroid/view/View;

    return v7

    :pswitch_3
    check-cast v8, Landroidx/preference/PreferenceFragmentCompat;

    iget-object v0, v8, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v0

    invoke-virtual {v8}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v10

    iget v11, v10, Landroid/content/res/Configuration;->screenWidthDp:I

    if-gt v11, v6, :cond_1

    iget v6, v10, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v4, v6, v4

    if-gez v4, :cond_2

    :cond_1
    if-ge v11, v5, :cond_3

    iget v4, v10, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v2, v4, v2

    if-ltz v2, :cond_3

    :cond_2
    move v3, v9

    :cond_3
    instance-of v2, v0, Landroidx/preference/b;

    if-eqz v2, :cond_7

    move-object v2, v0

    check-cast v2, Landroidx/preference/b;

    iget v4, v8, Landroidx/preference/PreferenceFragmentCompat;->t:I

    if-ne v3, v4, :cond_5

    if-ne v3, v9, :cond_4

    iget v4, v8, Landroidx/preference/PreferenceFragmentCompat;->s:I

    if-ne v4, v11, :cond_5

    iget v4, v2, Landroidx/preference/b;->r:I

    if-nez v4, :cond_4

    goto :goto_0

    :cond_4
    move v9, v7

    :cond_5
    :goto_0
    if-eqz v9, :cond_7

    iput v3, v8, Landroidx/preference/PreferenceFragmentCompat;->t:I

    move v3, v7

    :goto_1
    invoke-virtual {v2}, Landroidx/preference/b;->getItemCount()I

    move-result v4

    if-ge v3, v4, :cond_7

    invoke-virtual {v2, v3}, Landroidx/preference/b;->c(I)Landroidx/preference/Preference;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-static {v4}, Landroidx/preference/b;->f(Landroidx/preference/Preference;)Z

    move-result v5

    if-eqz v5, :cond_6

    instance-of v4, v4, Landroidx/preference/SwitchPreferenceCompat;

    if-eqz v4, :cond_6

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/k1;->notifyItemChanged(I)V

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_7
    iget v0, v10, Landroid/content/res/Configuration;->screenWidthDp:I

    iput v0, v8, Landroidx/preference/PreferenceFragmentCompat;->s:I

    iget-object v0, v8, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    iput-object v1, v8, Landroidx/preference/PreferenceFragmentCompat;->r:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    :cond_8
    return v7

    :pswitch_4
    check-cast v8, Landroidx/preference/PreferenceFragment;

    iget-object v0, v8, Landroidx/preference/PreferenceFragment;->i:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v0

    invoke-virtual {v8}, Landroid/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v10

    iget v11, v10, Landroid/content/res/Configuration;->screenWidthDp:I

    if-gt v11, v6, :cond_9

    iget v6, v10, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v4, v6, v4

    if-gez v4, :cond_a

    :cond_9
    if-ge v11, v5, :cond_b

    iget v4, v10, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v2, v4, v2

    if-ltz v2, :cond_b

    :cond_a
    move v3, v9

    :cond_b
    instance-of v2, v0, Landroidx/preference/b;

    if-eqz v2, :cond_10

    move-object v2, v0

    check-cast v2, Landroidx/preference/b;

    iget v4, v8, Landroidx/preference/PreferenceFragment;->r:I

    if-ne v3, v4, :cond_d

    if-ne v3, v9, :cond_c

    iget v4, v8, Landroidx/preference/PreferenceFragment;->s:I

    if-ne v4, v11, :cond_d

    iget v4, v2, Landroidx/preference/b;->r:I

    if-nez v4, :cond_c

    goto :goto_2

    :cond_c
    move v9, v7

    :cond_d
    :goto_2
    if-eqz v9, :cond_10

    iput v3, v8, Landroidx/preference/PreferenceFragment;->r:I

    move v3, v7

    :goto_3
    invoke-virtual {v2}, Landroidx/preference/b;->getItemCount()I

    move-result v4

    if-ge v3, v4, :cond_10

    invoke-virtual {v2, v3}, Landroidx/preference/b;->c(I)Landroidx/preference/Preference;

    move-result-object v4

    if-eqz v4, :cond_f

    invoke-static {v4}, Landroidx/preference/b;->f(Landroidx/preference/Preference;)Z

    move-result v5

    if-eqz v5, :cond_f

    instance-of v5, v4, Landroidx/preference/SwitchPreferenceCompat;

    if-nez v5, :cond_e

    instance-of v4, v4, Landroidx/preference/SwitchPreference;

    if-eqz v4, :cond_f

    :cond_e
    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/k1;->notifyItemChanged(I)V

    :cond_f
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_10
    iget v0, v10, Landroid/content/res/Configuration;->screenWidthDp:I

    iput v0, v8, Landroidx/preference/PreferenceFragment;->s:I

    iget-object v0, v8, Landroidx/preference/PreferenceFragment;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    iput-object v1, v8, Landroidx/preference/PreferenceFragment;->q:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    :cond_11
    return v7

    :pswitch_5
    check-cast v8, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v8, v7}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->q(I)V

    return v9

    :goto_4
    check-cast v8, Landroid/widget/ImageView;

    invoke-virtual {v8}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    invoke-virtual {v8}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_13

    invoke-virtual {v8}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    instance-of p0, p0, Landroid/graphics/drawable/VectorDrawable;

    if-nez p0, :cond_13

    invoke-virtual {v8}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    instance-of p0, p0, Ls3/m;

    if-nez p0, :cond_13

    sget-object p0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v0, "userdebug"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "eng"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_13

    :cond_12
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "To achieve scaling icon in SetupDesign lib, should use vector drawable icon from "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "HeaderAreaStyler"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_13
    return v9

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
