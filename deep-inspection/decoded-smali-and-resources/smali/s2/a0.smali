.class public final Ls2/a0;
.super Ly0/c;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final h:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x7

    iput v0, p0, Ls2/a0;->e:I

    .line 4
    new-instance v0, Ly0/c;

    invoke-direct {v0}, Ly0/c;-><init>()V

    .line 5
    invoke-direct {p0, v0}, Ls2/a0;-><init>(Ly0/c;)V

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Ls2/a0;->e:I

    iput-object p2, p0, Ls2/a0;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ly0/c;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x9

    iput v0, p0, Ls2/a0;->e:I

    .line 2
    invoke-direct {p0}, Ly0/c;-><init>()V

    .line 3
    iput-object p1, p0, Ls2/a0;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ly0/c;)V
    .locals 1

    const/4 v0, 0x7

    iput v0, p0, Ls2/a0;->e:I

    .line 6
    invoke-direct {p0}, Ly0/c;-><init>()V

    .line 7
    iput-object p1, p0, Ls2/a0;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final dispatchPopulateAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 1

    iget v0, p0, Ls2/a0;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2}, Ly0/c;->dispatchPopulateAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p0

    return p0

    :pswitch_0
    iget-object p0, p0, Ls2/a0;->h:Ljava/lang/Object;

    check-cast p0, Ly0/c;

    invoke-virtual {p0, p1, p2}, Ly0/c;->dispatchPopulateAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public final getAccessibilityNodeProvider(Landroid/view/View;)Lz0/k;
    .locals 1

    iget v0, p0, Ls2/a0;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Ly0/c;->getAccessibilityNodeProvider(Landroid/view/View;)Lz0/k;

    move-result-object p0

    return-object p0

    :pswitch_0
    iget-object p0, p0, Ls2/a0;->h:Ljava/lang/Object;

    check-cast p0, Ly0/c;

    invoke-virtual {p0, p1}, Ly0/c;->getAccessibilityNodeProvider(Landroid/view/View;)Lz0/k;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public final onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 2

    iget v0, p0, Ls2/a0;->e:I

    iget-object v1, p0, Ls2/a0;->h:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    invoke-super {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    return-void

    :sswitch_0
    check-cast v1, Ly0/c;

    invoke-virtual {v1, p1, p2}, Ly0/c;->onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    return-void

    :sswitch_1
    invoke-super {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    check-cast v1, Lcom/google/android/material/internal/CheckableImageButton;

    invoke-virtual {v1}, Lcom/google/android/material/internal/CheckableImageButton;->isChecked()Z

    move-result p0

    invoke-virtual {p2, p0}, Landroid/view/accessibility/AccessibilityRecord;->setChecked(Z)V

    return-void

    :sswitch_2
    invoke-super {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    const-string p0, "androidx.viewpager.widget.ViewPager"

    invoke-virtual {p2, p0}, Landroid/view/accessibility/AccessibilityRecord;->setClassName(Ljava/lang/CharSequence;)V

    move-object p0, v1

    check-cast p0, Landroidx/viewpager/widget/ViewPager;

    iget-object p0, p0, Landroidx/viewpager/widget/ViewPager;->k:Lu3/a;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lu3/a;->b()I

    move-result p0

    const/4 p1, 0x1

    if-le p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityRecord;->setScrollable(Z)V

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result p0

    const/16 p1, 0x1000

    if-ne p0, p1, :cond_1

    check-cast v1, Landroidx/viewpager/widget/ViewPager;

    iget-object p0, v1, Landroidx/viewpager/widget/ViewPager;->k:Lu3/a;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lu3/a;->b()I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/view/accessibility/AccessibilityRecord;->setItemCount(I)V

    iget p0, v1, Landroidx/viewpager/widget/ViewPager;->l:I

    invoke-virtual {p2, p0}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    iget p0, v1, Landroidx/viewpager/widget/ViewPager;->l:I

    invoke-virtual {p2, p0}, Landroid/view/accessibility/AccessibilityRecord;->setToIndex(I)V

    :cond_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_2
        0x4 -> :sswitch_1
        0x7 -> :sswitch_0
    .end sparse-switch
.end method

.method public final onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V
    .locals 8

    iget-object v0, p2, Lz0/g;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    iget v1, p0, Ls2/a0;->e:I

    const/high16 v2, 0x100000

    const/4 v3, 0x0

    const/4 v4, -0x1

    const-string v5, "host"

    const/4 v6, 0x1

    iget-object v7, p0, Ls2/a0;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object p0

    const-string p1, "AccessibilityNodeInfo.roleDescription"

    invoke-virtual {p0, p1, v7}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    return-void

    :pswitch_1
    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    check-cast v7, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f13015c

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lz0/g;->k(Ljava/lang/CharSequence;)V

    return-void

    :pswitch_2
    check-cast v7, Ly0/c;

    invoke-virtual {v7, p1, p2}, Ly0/c;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    return-void

    :pswitch_3
    invoke-super {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    invoke-virtual {p2, v2}, Lz0/g;->a(I)V

    invoke-virtual {v0, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setDismissable(Z)V

    return-void

    :pswitch_4
    invoke-super {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    check-cast v7, Lcom/google/android/material/internal/NavigationMenuItemView;

    iget-boolean p0, v7, Lcom/google/android/material/internal/NavigationMenuItemView;->D:Z

    invoke-virtual {p2, p0}, Lz0/g;->g(Z)V

    return-void

    :pswitch_5
    invoke-super {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    check-cast v7, Lcom/google/android/material/internal/CheckableImageButton;

    iget-boolean p0, v7, Lcom/google/android/material/internal/CheckableImageButton;->k:Z

    invoke-virtual {p2, p0}, Lz0/g;->g(Z)V

    invoke-virtual {v7}, Lcom/google/android/material/internal/CheckableImageButton;->isChecked()Z

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    return-void

    :pswitch_6
    invoke-super {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    check-cast v7, Lcom/google/android/material/button/MaterialButtonToggleGroup;

    sget p0, Lcom/google/android/material/button/MaterialButtonToggleGroup;->q:I

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of p0, p1, Lcom/google/android/material/button/MaterialButton;

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    move p0, v3

    move v0, p0

    :goto_0
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge p0, v1, :cond_3

    invoke-virtual {v7, p0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-ne v1, p1, :cond_1

    move v4, v0

    goto :goto_1

    :cond_1
    invoke-virtual {v7, p0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Lcom/google/android/material/button/MaterialButton;

    if-eqz v1, :cond_2

    invoke-virtual {v7, p0}, Lcom/google/android/material/button/MaterialButtonToggleGroup;->d(I)Z

    move-result v1

    if-eqz v1, :cond_2

    add-int/lit8 v0, v0, 0x1

    :cond_2
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {p1}, Lcom/google/android/material/button/MaterialButton;->isChecked()Z

    move-result p0

    invoke-static {v3, v6, v4, v6, p0}, Landroidx/recyclerview/widget/y0;->d(IIIIZ)Landroidx/recyclerview/widget/y0;

    move-result-object p0

    invoke-virtual {p2, p0}, Lz0/g;->j(Landroidx/recyclerview/widget/y0;)V

    return-void

    :pswitch_7
    invoke-super {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    check-cast v7, Lj6/g;

    iget-boolean p0, v7, Lj6/g;->o:Z

    if-eqz p0, :cond_4

    invoke-virtual {p2, v2}, Lz0/g;->a(I)V

    invoke-virtual {v0, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setDismissable(Z)V

    goto :goto_2

    :cond_4
    invoke-virtual {v0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setDismissable(Z)V

    :goto_2
    return-void

    :pswitch_8
    invoke-super {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    const-string p0, "androidx.viewpager.widget.ViewPager"

    invoke-virtual {p2, p0}, Lz0/g;->h(Ljava/lang/CharSequence;)V

    move-object p0, v7

    check-cast p0, Landroidx/viewpager/widget/ViewPager;

    iget-object p0, p0, Landroidx/viewpager/widget/ViewPager;->k:Lu3/a;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lu3/a;->b()I

    move-result p0

    if-le p0, v6, :cond_5

    move v3, v6

    :cond_5
    invoke-virtual {p2, v3}, Lz0/g;->l(Z)V

    check-cast v7, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v7, v6}, Landroidx/viewpager/widget/ViewPager;->canScrollHorizontally(I)Z

    move-result p0

    if-eqz p0, :cond_6

    const/16 p0, 0x1000

    invoke-virtual {p2, p0}, Lz0/g;->a(I)V

    :cond_6
    invoke-virtual {v7, v4}, Landroidx/viewpager/widget/ViewPager;->canScrollHorizontally(I)Z

    move-result p0

    if-eqz p0, :cond_7

    const/16 p0, 0x2000

    invoke-virtual {p2, p0}, Lz0/g;->a(I)V

    :cond_7
    return-void

    :pswitch_9
    check-cast v7, Ls2/b0;

    iget-object p0, v7, Ls2/b0;->j:Landroidx/recyclerview/widget/u2;

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/u2;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    iget-object p0, v7, Ls2/b0;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object p0

    instance-of p2, p0, Landroidx/preference/b;

    if-nez p2, :cond_8

    goto :goto_3

    :cond_8
    check-cast p0, Landroidx/preference/b;

    invoke-virtual {p0, p1}, Landroidx/preference/b;->c(I)Landroidx/preference/Preference;

    :goto_3
    return-void

    :goto_4
    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1, p2}, Ly0/c;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Lz0/g;)V

    new-instance p0, Lz0/f;

    check-cast v7, Landroid/content/Context;

    const p1, 0x7f1303a2

    invoke-virtual {v7, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x10

    invoke-direct {p0, v0, p1}, Lz0/f;-><init>(ILjava/lang/String;)V

    invoke-virtual {p2, p0}, Lz0/g;->b(Lz0/f;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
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

.method public final onPopulateAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    iget v0, p0, Ls2/a0;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2}, Ly0/c;->onPopulateAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    return-void

    :pswitch_0
    iget-object p0, p0, Ls2/a0;->h:Ljava/lang/Object;

    check-cast p0, Ly0/c;

    invoke-virtual {p0, p1, p2}, Ly0/c;->onPopulateAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public final onRequestSendAccessibilityEvent(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 1

    iget v0, p0, Ls2/a0;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2, p3}, Ly0/c;->onRequestSendAccessibilityEvent(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p0

    return p0

    :pswitch_0
    iget-object p0, p0, Ls2/a0;->h:Ljava/lang/Object;

    check-cast p0, Ly0/c;

    invoke-virtual {p0, p1, p2, p3}, Ly0/c;->onRequestSendAccessibilityEvent(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public final performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
    .locals 4

    iget v0, p0, Ls2/a0;->e:I

    const/high16 v1, 0x100000

    const/4 v2, 0x1

    iget-object v3, p0, Ls2/a0;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    invoke-super {p0, p1, p2, p3}, Ly0/c;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p0

    return p0

    :pswitch_1
    check-cast v3, Ly0/c;

    invoke-virtual {v3, p1, p2, p3}, Ly0/c;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p0

    return p0

    :pswitch_2
    if-ne p2, v1, :cond_0

    check-cast v3, Lx6/m;

    check-cast v3, Lx6/o;

    const/4 p0, 0x3

    invoke-virtual {v3, p0}, Lx6/m;->a(I)V

    goto :goto_0

    :cond_0
    invoke-super {p0, p1, p2, p3}, Ly0/c;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result v2

    :goto_0
    return v2

    :pswitch_3
    if-ne p2, v1, :cond_1

    check-cast v3, Lj6/g;

    iget-boolean v0, v3, Lj6/g;->o:Z

    if-eqz v0, :cond_1

    invoke-virtual {v3}, Lj6/g;->cancel()V

    goto :goto_1

    :cond_1
    invoke-super {p0, p1, p2, p3}, Ly0/c;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result v2

    :goto_1
    return v2

    :pswitch_4
    invoke-super {p0, p1, p2, p3}, Ly0/c;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_3

    :cond_2
    const/16 p0, 0x1000

    if-eq p2, p0, :cond_4

    const/16 p0, 0x2000

    if-eq p2, p0, :cond_3

    goto :goto_2

    :cond_3
    check-cast v3, Landroidx/viewpager/widget/ViewPager;

    const/4 p0, -0x1

    invoke-virtual {v3, p0}, Landroidx/viewpager/widget/ViewPager;->canScrollHorizontally(I)Z

    move-result p0

    if-eqz p0, :cond_5

    iget p0, v3, Landroidx/viewpager/widget/ViewPager;->l:I

    sub-int/2addr p0, v2

    invoke-virtual {v3, p0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    goto :goto_3

    :cond_4
    check-cast v3, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v3, v2}, Landroidx/viewpager/widget/ViewPager;->canScrollHorizontally(I)Z

    move-result p0

    if-eqz p0, :cond_5

    iget p0, v3, Landroidx/viewpager/widget/ViewPager;->l:I

    add-int/2addr p0, v2

    invoke-virtual {v3, p0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    goto :goto_3

    :cond_5
    :goto_2
    const/4 v2, 0x0

    :goto_3
    return v2

    :pswitch_5
    check-cast v3, Ls2/b0;

    iget-object p0, v3, Ls2/b0;->j:Landroidx/recyclerview/widget/u2;

    invoke-virtual {p0, p1, p2, p3}, Landroidx/recyclerview/widget/u2;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final sendAccessibilityEvent(Landroid/view/View;I)V
    .locals 1

    iget v0, p0, Ls2/a0;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2}, Ly0/c;->sendAccessibilityEvent(Landroid/view/View;I)V

    return-void

    :pswitch_0
    iget-object p0, p0, Ls2/a0;->h:Ljava/lang/Object;

    check-cast p0, Ly0/c;

    invoke-virtual {p0, p1, p2}, Ly0/c;->sendAccessibilityEvent(Landroid/view/View;I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public final sendAccessibilityEventUnchecked(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    iget v0, p0, Ls2/a0;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2}, Ly0/c;->sendAccessibilityEventUnchecked(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    return-void

    :pswitch_0
    iget-object p0, p0, Ls2/a0;->h:Ljava/lang/Object;

    check-cast p0, Ly0/c;

    invoke-virtual {p0, p1, p2}, Ly0/c;->sendAccessibilityEventUnchecked(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method
