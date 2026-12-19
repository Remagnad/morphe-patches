.class public final Landroidx/picker/widget/q1;
.super Landroid/view/accessibility/AccessibilityNodeProvider;
.source "SourceFile"


# static fields
.field public static final synthetic e:I


# instance fields
.field public final a:Landroid/graphics/Rect;

.field public final b:[I

.field public c:I

.field public final synthetic d:Landroidx/picker/widget/t1;


# direct methods
.method public constructor <init>(Landroidx/picker/widget/t1;)V
    .locals 0

    iput-object p1, p0, Landroidx/picker/widget/q1;->d:Landroidx/picker/widget/t1;

    invoke-direct {p0}, Landroid/view/accessibility/AccessibilityNodeProvider;-><init>()V

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Landroidx/picker/widget/q1;->a:Landroid/graphics/Rect;

    const/4 p1, 0x2

    new-array p1, p1, [I

    iput-object p1, p0, Landroidx/picker/widget/q1;->b:[I

    const/high16 p1, -0x80000000

    iput p1, p0, Landroidx/picker/widget/q1;->c:I

    return-void
.end method

.method public static f(Landroid/graphics/Rect;F)V
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_0

    iget v0, p0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    mul-float/2addr v0, p1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Landroid/graphics/Rect;->left:I

    iget v0, p0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    mul-float/2addr v0, p1

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Landroid/graphics/Rect;->top:I

    iget v0, p0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    mul-float/2addr v0, p1

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Landroid/graphics/Rect;->right:I

    iget v0, p0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    mul-float/2addr v0, p1

    add-float/2addr v0, v1

    float-to-int p1, v0

    iput p1, p0, Landroid/graphics/Rect;->bottom:I

    :cond_0
    return-void
.end method


# virtual methods
.method public final a(IIIIILjava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 3

    invoke-static {}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    const-class v1, Landroid/widget/Button;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Landroidx/picker/widget/q1;->d:Landroidx/picker/widget/t1;

    iget-object v2, v1, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPackageName(Ljava/lang/CharSequence;)V

    iget-object v2, v1, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v0, v2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSource(Landroid/view/View;I)V

    iget-object v2, v1, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;)V

    invoke-virtual {v0, p6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setText(Ljava/lang/CharSequence;)V

    const/4 p6, 0x1

    invoke-virtual {v0, p6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    invoke-virtual {v0, p6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setLongClickable(Z)V

    iget-object v2, v1, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v2}, Landroid/view/View;->isEnabled()Z

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    iget-object v2, p0, Landroidx/picker/widget/q1;->a:Landroid/graphics/Rect;

    invoke-virtual {v2, p2, p3, p4, p5}, Landroid/graphics/Rect;->set(IIII)V

    iget-object p2, v1, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, p2}, Lzn/a;->N(Landroid/graphics/Rect;Landroid/view/View;)Z

    move-result p2

    invoke-virtual {v0, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInParent(Landroid/graphics/Rect;)V

    iget-object p2, v1, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p2, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget-object p3, p0, Landroidx/picker/widget/q1;->b:[I

    invoke-virtual {p2, p3}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 p2, 0x0

    aget p2, p3, p2

    aget p3, p3, p6

    invoke-virtual {v2, p2, p3}, Landroid/graphics/Rect;->offset(II)V

    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    iget p0, p0, Landroidx/picker/widget/q1;->c:I

    if-eq p0, p1, :cond_0

    const/16 p0, 0x40

    invoke-virtual {v0, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    goto :goto_0

    :cond_0
    const/16 p0, 0x80

    invoke-virtual {v0, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    :goto_0
    iget-object p0, v1, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    :cond_1
    return-object v0
.end method

.method public final b(ILjava/lang/String;Ljava/util/ArrayList;)V
    .locals 2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/picker/widget/q1;->e()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0, v0}, Landroidx/picker/widget/q1;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void

    :cond_2
    invoke-virtual {p0}, Landroidx/picker/widget/q1;->c()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p0, v0}, Landroidx/picker/widget/q1;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_0
    return-void

    :cond_4
    invoke-virtual {p0}, Landroidx/picker/widget/q1;->d()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p0, v0}, Landroidx/picker/widget/q1;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    return-void
.end method

.method public final c()Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Landroidx/picker/widget/q1;->d:Landroidx/picker/widget/t1;

    iget-object v0, p0, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Calendar;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v1

    if-gtz v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Landroidx/picker/widget/t1;->k(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroidx/picker/widget/t1;->c:Ljava/lang/String;

    invoke-static {v1, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Landroidx/picker/widget/q1;->d:Landroidx/picker/widget/t1;

    iget-object v3, v2, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v3, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    iget-object v4, v2, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    move-object v5, v4

    check-cast v5, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v5}, Landroid/view/View;->getRight()I

    move-result v5

    move-object v6, v4

    check-cast v6, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v6

    move-object v7, v4

    check-cast v7, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v7

    move-object v8, v4

    check-cast v8, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v8}, Landroid/view/View;->getScrollX()I

    move-result v8

    move-object v9, v4

    check-cast v9, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v9}, Landroid/view/View;->getScrollY()I

    move-result v9

    iget v10, v2, Landroidx/picker/widget/t1;->T:I

    const/4 v11, -0x1

    if-ne v10, v11, :cond_0

    iget v10, v2, Landroidx/picker/widget/t1;->P:I

    const/high16 v12, -0x80000000

    if-eq v10, v12, :cond_1

    :cond_0
    const/4 v13, 0x1

    iget-object v15, v2, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    iget-object v12, v0, Landroidx/picker/widget/q1;->b:[I

    iget-object v10, v0, Landroidx/picker/widget/q1;->a:Landroid/graphics/Rect;

    const/4 v14, 0x2

    if-eq v1, v11, :cond_7

    iget v11, v2, Landroidx/picker/widget/t1;->J:I

    if-eq v1, v13, :cond_6

    if-eq v1, v14, :cond_4

    const/4 v13, 0x3

    if-eq v1, v13, :cond_3

    :cond_1
    invoke-super/range {p0 .. p1}, Landroid/view/accessibility/AccessibilityNodeProvider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-static {}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    :cond_2
    return-object v0

    :cond_3
    const/4 v1, 0x3

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/q1;->e()Ljava/lang/String;

    move-result-object v10

    iget v2, v2, Landroidx/picker/widget/t1;->O:I

    sub-int v4, v2, v11

    sub-int/2addr v5, v3

    add-int/2addr v5, v8

    sub-int/2addr v7, v6

    add-int v6, v7, v9

    move-object/from16 v0, p0

    move v2, v8

    move v3, v4

    move v4, v5

    move v5, v6

    move-object v6, v10

    invoke-virtual/range {v0 .. v6}, Landroidx/picker/widget/q1;->a(IIIIILjava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    return-object v0

    :cond_4
    iget v1, v2, Landroidx/picker/widget/t1;->N:I

    add-int/2addr v1, v11

    sub-int/2addr v5, v3

    add-int/2addr v5, v8

    iget v2, v2, Landroidx/picker/widget/t1;->O:I

    sub-int/2addr v2, v11

    invoke-static {}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    invoke-virtual {v15}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPackageName(Ljava/lang/CharSequence;)V

    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v3, v4, v14}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSource(Landroid/view/View;I)V

    invoke-virtual {v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/q1;->c()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v7, 0x7f130311

    invoke-virtual {v15, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setText(Ljava/lang/CharSequence;)V

    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    invoke-virtual {v4}, Landroid/view/View;->isEnabled()Z

    move-result v7

    invoke-virtual {v3, v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    iget v0, v0, Landroidx/picker/widget/q1;->c:I

    if-eq v0, v14, :cond_5

    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAccessibilityFocused(Z)V

    const/16 v0, 0x40

    invoke-virtual {v3, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    goto :goto_0

    :cond_5
    invoke-virtual {v3, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAccessibilityFocused(Z)V

    const/16 v0, 0x80

    invoke-virtual {v3, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    :goto_0
    invoke-virtual {v10, v8, v1, v5, v2}, Landroid/graphics/Rect;->set(IIII)V

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v10, v4}, Lzn/a;->N(Landroid/graphics/Rect;Landroid/view/View;)Z

    move-result v0

    invoke-virtual {v3, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    invoke-virtual {v3, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInParent(Landroid/graphics/Rect;)V

    invoke-virtual {v4, v12}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v0, 0x0

    aget v0, v12, v0

    aget v1, v12, v6

    invoke-virtual {v10, v0, v1}, Landroid/graphics/Rect;->offset(II)V

    invoke-virtual {v3, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    return-object v3

    :cond_6
    const/4 v1, 0x1

    invoke-virtual/range {p0 .. p0}, Landroidx/picker/widget/q1;->d()Ljava/lang/String;

    move-result-object v6

    sub-int/2addr v5, v3

    add-int v4, v5, v8

    iget v2, v2, Landroidx/picker/widget/t1;->N:I

    add-int v5, v2, v11

    move-object/from16 v0, p0

    move v2, v8

    move v3, v9

    invoke-virtual/range {v0 .. v6}, Landroidx/picker/widget/q1;->a(IIIIILjava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    return-object v0

    :cond_7
    sub-int/2addr v5, v3

    add-int/2addr v5, v8

    sub-int/2addr v7, v6

    add-int/2addr v7, v9

    invoke-static {}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    const-class v3, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    invoke-virtual {v15}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPackageName(Ljava/lang/CharSequence;)V

    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v1, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSource(Landroid/view/View;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v2, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    iget-object v6, v2, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    invoke-virtual {v3, v6}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v3

    if-lez v3, :cond_8

    const/4 v3, 0x1

    goto :goto_1

    :cond_8
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_9

    const/4 v3, 0x1

    invoke-virtual {v1, v4, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    :cond_9
    invoke-virtual {v1, v4, v14}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v2, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    iget-object v6, v2, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    invoke-virtual {v3, v6}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v3

    if-gez v3, :cond_a

    const/4 v3, 0x1

    goto :goto_2

    :cond_a
    const/4 v3, 0x0

    :goto_2
    if-eqz v3, :cond_b

    const/4 v3, 0x3

    invoke-virtual {v1, v4, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    :cond_b
    invoke-virtual {v4}, Landroid/view/View;->getParentForAccessibility()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;)V

    invoke-virtual {v4}, Landroid/view/View;->isEnabled()Z

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V

    invoke-virtual {v15}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-static {v3}, Lxn/s;->z(Landroid/content/res/Resources;)F

    move-result v3

    invoke-virtual {v10, v8, v9, v5, v7}, Landroid/graphics/Rect;->set(IIII)V

    invoke-static {v10, v3}, Landroidx/picker/widget/q1;->f(Landroid/graphics/Rect;F)V

    invoke-virtual {v1, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInParent(Landroid/graphics/Rect;)V

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v5, 0x0

    invoke-static {v5, v4}, Lzn/a;->N(Landroid/graphics/Rect;Landroid/view/View;)Z

    move-result v5

    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    invoke-virtual {v4, v12}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v5, 0x0

    aget v5, v12, v5

    const/4 v6, 0x1

    aget v6, v12, v6

    invoke-virtual {v10, v5, v6}, Landroid/graphics/Rect;->offset(II)V

    invoke-static {v10, v3}, Landroidx/picker/widget/q1;->f(Landroid/graphics/Rect;F)V

    invoke-virtual {v1, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    iget v0, v0, Landroidx/picker/widget/q1;->c:I

    if-eq v0, v11, :cond_c

    const/16 v0, 0x40

    invoke-virtual {v1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    goto :goto_3

    :cond_c
    const/16 v0, 0x80

    invoke-virtual {v1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    :goto_3
    invoke-virtual {v4}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, v2, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    iget-object v3, v2, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v3

    if-gez v3, :cond_d

    const/16 v3, 0x1000

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    :cond_d
    iget-object v2, v2, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v0

    if-lez v0, :cond_e

    const/16 v0, 0x2000

    invoke-virtual {v1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    :cond_e
    return-object v1
.end method

.method public final d()Ljava/lang/String;
    .locals 3

    iget-object p0, p0, Landroidx/picker/widget/q1;->d:Landroidx/picker/widget/t1;

    iget-object v0, p0, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Calendar;

    const/4 v1, 0x5

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v1

    if-ltz v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Landroidx/picker/widget/t1;->k(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroidx/picker/widget/t1;->c:Ljava/lang/String;

    invoke-static {v1, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final e()Ljava/lang/String;
    .locals 3

    iget-object p0, p0, Landroidx/picker/widget/q1;->d:Landroidx/picker/widget/t1;

    iget-object v0, p0, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Calendar;

    const/4 v1, 0x5

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v1

    if-gtz v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Landroidx/picker/widget/t1;->k(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroidx/picker/widget/t1;->c:Ljava/lang/String;

    invoke-static {v1, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final findAccessibilityNodeInfosByText(Ljava/lang/String;I)Ljava/util/List;
    .locals 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, -0x1

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eq p2, v2, :cond_2

    if-eq p2, v5, :cond_1

    if-eq p2, v4, :cond_1

    if-eq p2, v3, :cond_1

    invoke-super {p0, p1, p2}, Landroid/view/accessibility/AccessibilityNodeProvider;->findAccessibilityNodeInfosByText(Ljava/lang/String;I)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0, p2, v0, v1}, Landroidx/picker/widget/q1;->b(ILjava/lang/String;Ljava/util/ArrayList;)V

    return-object v1

    :cond_2
    invoke-virtual {p0, v5, v0, v1}, Landroidx/picker/widget/q1;->b(ILjava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {p0, v4, v0, v1}, Landroidx/picker/widget/q1;->b(ILjava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {p0, v3, v0, v1}, Landroidx/picker/widget/q1;->b(ILjava/lang/String;Ljava/util/ArrayList;)V

    return-object v1
.end method

.method public final g(IILjava/lang/String;)V
    .locals 1

    iget-object p0, p0, Landroidx/picker/widget/q1;->d:Landroidx/picker/widget/t1;

    iget-object v0, p0, Landroidx/picker/widget/t1;->H0:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p2

    const-class v0, Landroid/widget/Button;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityRecord;->setClassName(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityEvent;->setPackageName(Ljava/lang/CharSequence;)V

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p3, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p3, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p3}, Landroid/view/View;->isEnabled()Z

    move-result p3

    invoke-virtual {p2, p3}, Landroid/view/accessibility/AccessibilityRecord;->setEnabled(Z)V

    iget-object p3, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p3, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p2, p3, p1}, Landroid/view/accessibility/AccessibilityRecord;->setSource(Landroid/view/View;I)V

    iget-object p0, p0, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    move-object p1, p0

    check-cast p1, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    check-cast p0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p1, p0, p2}, Landroid/view/ViewGroup;->requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    :cond_0
    return-void
.end method

.method public final h(II)V
    .locals 4

    const/4 v0, 0x0

    iget-object v1, p0, Landroidx/picker/widget/q1;->d:Landroidx/picker/widget/t1;

    const/4 v2, 0x1

    if-eq p1, v2, :cond_3

    const/4 v3, 0x2

    if-eq p1, v3, :cond_2

    const/4 v3, 0x3

    if-eq p1, v3, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v1, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    iget-object v1, v1, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    invoke-virtual {v3, v1}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v1

    if-gez v1, :cond_1

    move v0, v2

    :cond_1
    if-eqz v0, :cond_5

    invoke-virtual {p0}, Landroidx/picker/widget/q1;->e()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroidx/picker/widget/q1;->g(IILjava/lang/String;)V

    goto :goto_0

    :cond_2
    iget-object p1, v1, Landroidx/picker/widget/t1;->H0:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {p2}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p1

    iget-object p2, v1, Landroidx/picker/widget/k1;->a:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setPackageName(Ljava/lang/CharSequence;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroidx/picker/widget/q1;->c()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const p0, 0x7f130311

    invoke-virtual {p2, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p0, v1, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast p0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityRecord;->setEnabled(Z)V

    invoke-virtual {p1, p0, v3}, Landroid/view/accessibility/AccessibilityRecord;->setSource(Landroid/view/View;I)V

    invoke-virtual {p0, p0, p1}, Landroid/view/ViewGroup;->requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    goto :goto_0

    :cond_3
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v1, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    iget-object v1, v1, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    invoke-virtual {v3, v1}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v1

    if-lez v1, :cond_4

    move v0, v2

    :cond_4
    if-eqz v0, :cond_5

    invoke-virtual {p0}, Landroidx/picker/widget/q1;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroidx/picker/widget/q1;->g(IILjava/lang/String;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public final performAction(IILandroid/os/Bundle;)Z
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    iget-object v3, v0, Landroidx/picker/widget/q1;->d:Landroidx/picker/widget/t1;

    iget-boolean v4, v3, Landroidx/picker/widget/t1;->f0:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    return v5

    :cond_0
    iget-object v4, v3, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    move-object v6, v4

    check-cast v6, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v6

    move-object v7, v4

    check-cast v7, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v7}, Landroid/view/View;->getBottom()I

    move-result v7

    const/4 v8, -0x1

    const/high16 v9, -0x80000000

    const/16 v10, 0x80

    const/16 v11, 0x40

    const/4 v12, 0x1

    if-eq v1, v8, :cond_16

    const/high16 v8, 0x10000

    const v13, 0x8000

    const/16 v14, 0x10

    if-eq v1, v12, :cond_f

    const/4 v15, 0x2

    if-eq v1, v15, :cond_8

    const/4 v15, 0x3

    if-eq v1, v15, :cond_1

    goto/16 :goto_0

    :cond_1
    if-eq v2, v14, :cond_6

    if-eq v2, v11, :cond_4

    if-eq v2, v10, :cond_2

    return v5

    :cond_2
    iget v2, v0, Landroidx/picker/widget/q1;->c:I

    if-ne v2, v1, :cond_3

    iput v9, v0, Landroidx/picker/widget/q1;->c:I

    invoke-virtual {v0, v1, v8}, Landroidx/picker/widget/q1;->h(II)V

    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget v0, v3, Landroidx/picker/widget/t1;->O:I

    invoke-virtual {v4, v5, v0, v6, v7}, Landroid/view/View;->invalidate(IIII)V

    return v12

    :cond_3
    return v5

    :cond_4
    iget v2, v0, Landroidx/picker/widget/q1;->c:I

    if-eq v2, v1, :cond_5

    iput v1, v0, Landroidx/picker/widget/q1;->c:I

    invoke-virtual {v0, v1, v13}, Landroidx/picker/widget/q1;->h(II)V

    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget v0, v3, Landroidx/picker/widget/t1;->O:I

    invoke-virtual {v4, v5, v0, v6, v7}, Landroid/view/View;->invalidate(IIII)V

    return v12

    :cond_5
    return v5

    :cond_6
    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v4}, Landroid/view/View;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {v3, v5}, Landroidx/picker/widget/t1;->N(Z)V

    invoke-virtual {v3, v12}, Landroidx/picker/widget/t1;->a(Z)V

    invoke-virtual {v0, v1, v12}, Landroidx/picker/widget/q1;->h(II)V

    invoke-virtual {v3, v12}, Landroidx/picker/widget/t1;->N(Z)V

    return v12

    :cond_7
    return v5

    :cond_8
    if-eq v2, v14, :cond_d

    if-eq v2, v11, :cond_b

    if-eq v2, v10, :cond_9

    return v5

    :cond_9
    iget v2, v0, Landroidx/picker/widget/q1;->c:I

    if-ne v2, v1, :cond_a

    iput v9, v0, Landroidx/picker/widget/q1;->c:I

    invoke-virtual {v0, v1, v8}, Landroidx/picker/widget/q1;->h(II)V

    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget v0, v3, Landroidx/picker/widget/t1;->N:I

    iget v1, v3, Landroidx/picker/widget/t1;->O:I

    invoke-virtual {v4, v5, v0, v6, v1}, Landroid/view/View;->invalidate(IIII)V

    return v12

    :cond_a
    return v5

    :cond_b
    iget v2, v0, Landroidx/picker/widget/q1;->c:I

    if-eq v2, v1, :cond_c

    iput v1, v0, Landroidx/picker/widget/q1;->c:I

    invoke-virtual {v0, v1, v13}, Landroidx/picker/widget/q1;->h(II)V

    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget v0, v3, Landroidx/picker/widget/t1;->N:I

    iget v1, v3, Landroidx/picker/widget/t1;->O:I

    invoke-virtual {v4, v5, v0, v6, v1}, Landroid/view/View;->invalidate(IIII)V

    return v12

    :cond_c
    return v5

    :cond_d
    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v4}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {v3}, Landroidx/picker/widget/t1;->O()V

    return v12

    :cond_e
    return v5

    :cond_f
    if-eq v2, v14, :cond_14

    if-eq v2, v11, :cond_12

    if-eq v2, v10, :cond_10

    return v5

    :cond_10
    iget v2, v0, Landroidx/picker/widget/q1;->c:I

    if-ne v2, v1, :cond_11

    iput v9, v0, Landroidx/picker/widget/q1;->c:I

    invoke-virtual {v0, v1, v8}, Landroidx/picker/widget/q1;->h(II)V

    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget v0, v3, Landroidx/picker/widget/t1;->N:I

    invoke-virtual {v4, v5, v5, v6, v0}, Landroid/view/View;->invalidate(IIII)V

    return v12

    :cond_11
    return v5

    :cond_12
    iget v2, v0, Landroidx/picker/widget/q1;->c:I

    if-eq v2, v1, :cond_13

    iput v1, v0, Landroidx/picker/widget/q1;->c:I

    invoke-virtual {v0, v1, v13}, Landroidx/picker/widget/q1;->h(II)V

    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget v0, v3, Landroidx/picker/widget/t1;->N:I

    invoke-virtual {v4, v5, v5, v6, v0}, Landroid/view/View;->invalidate(IIII)V

    return v12

    :cond_13
    return v5

    :cond_14
    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v4}, Landroid/view/View;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-virtual {v3, v5}, Landroidx/picker/widget/t1;->N(Z)V

    invoke-virtual {v3, v5}, Landroidx/picker/widget/t1;->a(Z)V

    invoke-virtual {v0, v1, v12}, Landroidx/picker/widget/q1;->h(II)V

    invoke-virtual {v3, v12}, Landroidx/picker/widget/t1;->N(Z)V

    return v12

    :cond_15
    return v5

    :cond_16
    if-eq v2, v11, :cond_1e

    if-eq v2, v10, :cond_1b

    const/16 v6, 0x1000

    iget-object v7, v3, Landroidx/picker/widget/t1;->m:Ljava/util/Calendar;

    if-eq v2, v6, :cond_19

    const/16 v6, 0x2000

    if-eq v2, v6, :cond_17

    :goto_0
    invoke-super/range {p0 .. p3}, Landroid/view/accessibility/AccessibilityNodeProvider;->performAction(IILandroid/os/Bundle;)Z

    move-result v0

    return v0

    :cond_17
    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v4}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, v3, Landroidx/picker/widget/t1;->k:Ljava/util/Calendar;

    invoke-virtual {v7, v0}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v0

    if-lez v0, :cond_18

    invoke-virtual {v3, v5}, Landroidx/picker/widget/t1;->N(Z)V

    invoke-virtual {v3, v5}, Landroidx/picker/widget/t1;->a(Z)V

    invoke-virtual {v3, v12}, Landroidx/picker/widget/t1;->N(Z)V

    return v12

    :cond_18
    return v5

    :cond_19
    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-virtual {v4}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, v3, Landroidx/picker/widget/t1;->l:Ljava/util/Calendar;

    invoke-virtual {v7, v0}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v0

    if-gez v0, :cond_1a

    invoke-virtual {v3, v5}, Landroidx/picker/widget/t1;->N(Z)V

    invoke-virtual {v3, v12}, Landroidx/picker/widget/t1;->a(Z)V

    invoke-virtual {v3, v12}, Landroidx/picker/widget/t1;->N(Z)V

    return v12

    :cond_1a
    return v5

    :cond_1b
    iget v2, v0, Landroidx/picker/widget/q1;->c:I

    if-ne v2, v1, :cond_1d

    iput v9, v0, Landroidx/picker/widget/q1;->c:I

    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    new-array v0, v5, [Ljava/lang/Class;

    const-class v1, Landroid/view/View;

    const-string v2, "clearAccessibilityFocus"

    invoke-static {v1, v2, v0}, Lk9/c;->T(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_1c

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {v4, v0, v1}, Lk9/c;->m0(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1c
    return v12

    :cond_1d
    return v5

    :cond_1e
    iget v2, v0, Landroidx/picker/widget/q1;->c:I

    if-eq v2, v1, :cond_1f

    iput v1, v0, Landroidx/picker/widget/q1;->c:I

    check-cast v4, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    invoke-static {v4}, Lzn/a;->U(Landroid/widget/LinearLayout;)V

    return v12

    :cond_1f
    return v5
.end method
