.class public final Lp4/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field public final e:Landroid/widget/FrameLayout;

.field public h:I

.field public i:I

.field public final synthetic j:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;


# direct methods
.method public constructor <init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;Landroid/widget/FrameLayout;)V
    .locals 0

    iput-object p1, p0, Lp4/b;->j:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lp4/b;->e:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .locals 12

    iget-object v0, p0, Lp4/b;->e:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    iget v3, p0, Lp4/b;->h:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v3, v1, :cond_1

    iget v3, p0, Lp4/b;->i:I

    if-eq v3, v2, :cond_0

    goto :goto_0

    :cond_0
    move v3, v4

    goto :goto_1

    :cond_1
    :goto_0
    move v3, v5

    :goto_1
    iget-object v6, p0, Lp4/b;->j:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;

    const-string v7, "context"

    invoke-static {v6, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v8

    iget v8, v8, Landroid/content/res/Configuration;->orientation:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_2

    move v8, v5

    goto :goto_2

    :cond_2
    move v8, v4

    :goto_2
    if-eqz v8, :cond_4

    if-nez v3, :cond_3

    return-void

    :cond_3
    iput v1, p0, Lp4/b;->h:I

    iput v2, p0, Lp4/b;->i:I

    goto :goto_3

    :cond_4
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    const-string v10, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams"

    invoke-static {v8, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v6}, Landroidx/appcompat/app/a;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f0701b6

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v10

    if-nez v3, :cond_5

    if-ne v10, v2, :cond_5

    return-void

    :cond_5
    iput v1, p0, Lp4/b;->h:I

    iput v10, p0, Lp4/b;->i:I

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->height:I

    invoke-virtual {v0, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_3
    iget-object v0, v6, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;->i:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    iget v2, p0, Lp4/b;->h:I

    iget p0, p0, Lp4/b;->i:I

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->orientation:I

    if-ne v6, v9, :cond_6

    move v4, v5

    :cond_6
    if-eqz v4, :cond_7

    const v4, 0x7f0701bd

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    const v5, 0x7f0701b8

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    goto :goto_4

    :cond_7
    const v4, 0x7f0701bc

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    const v5, 0x7f0701b7

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    :goto_4
    sub-int/2addr v2, v4

    div-int/2addr v2, v9

    sub-int/2addr p0, v3

    div-int/2addr p0, v9

    iget-object v0, v0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->k:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_8

    invoke-virtual {v0, v2, p0, v2, p0}, Landroid/view/View;->setPadding(IIII)V

    return-void

    :cond_8
    const-string p0, "previewContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_9
    const-string p0, "mSettingsView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
