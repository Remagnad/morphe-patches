.class Lcom/google/android/material/timepicker/TimePickerView;
.super Landroidx/constraintlayout/widget/ConstraintLayout;
.source "SourceFile"


# static fields
.field public static final synthetic o:I


# instance fields
.field public final e:Lcom/google/android/material/chip/Chip;

.field public final h:Lcom/google/android/material/chip/Chip;

.field public final i:Lcom/google/android/material/timepicker/ClockHandView;

.field public final j:Lcom/google/android/material/timepicker/ClockFaceView;

.field public final k:Lcom/google/android/material/button/MaterialButtonToggleGroup;

.field public l:Lcom/google/android/material/timepicker/y;

.field public m:Lcom/google/android/material/timepicker/z;

.field public n:Lcom/google/android/material/timepicker/x;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p2, Lcom/google/android/material/timepicker/u;

    invoke-direct {p2, v0, p0}, Lcom/google/android/material/timepicker/u;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v1, 0x7f0d00b4

    invoke-virtual {p1, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f0a02ed

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/timepicker/ClockFaceView;

    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView;->j:Lcom/google/android/material/timepicker/ClockFaceView;

    const p1, 0x7f0a02f1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/button/MaterialButtonToggleGroup;

    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView;->k:Lcom/google/android/material/button/MaterialButtonToggleGroup;

    new-instance v1, Lcom/google/android/material/timepicker/t;

    invoke-direct {v1, v0, p0}, Lcom/google/android/material/timepicker/t;-><init>(ILjava/lang/Object;)V

    iget-object p1, p1, Lcom/google/android/material/button/MaterialButtonToggleGroup;->i:Ljava/util/LinkedHashSet;

    invoke-virtual {p1, v1}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    const p1, 0x7f0a02f6

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/chip/Chip;

    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView;->e:Lcom/google/android/material/chip/Chip;

    const v0, 0x7f0a02f3

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/chip/Chip;

    iput-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->h:Lcom/google/android/material/chip/Chip;

    const v1, 0x7f0a02ee

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/timepicker/ClockHandView;

    iput-object v1, p0, Lcom/google/android/material/timepicker/TimePickerView;->i:Lcom/google/android/material/timepicker/ClockHandView;

    new-instance v1, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Lcom/google/android/material/timepicker/v;

    invoke-direct {v3, p0}, Lcom/google/android/material/timepicker/v;-><init>(Lcom/google/android/material/timepicker/TimePickerView;)V

    invoke-direct {v1, v2, v3}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    new-instance p0, Lcom/google/android/material/timepicker/w;

    invoke-direct {p0, v1}, Lcom/google/android/material/timepicker/w;-><init>(Landroid/view/GestureDetector;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const/16 p0, 0xc

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const v1, 0x7f0a0495

    invoke-virtual {p1, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    const/16 p0, 0xa

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string p0, "android.view.View"

    invoke-virtual {p1, p0}, Lcom/google/android/material/chip/Chip;->setAccessibilityClassName(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p0}, Lcom/google/android/material/chip/Chip;->setAccessibilityClassName(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public final j()V
    .locals 6

    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerView;->k:Lcom/google/android/material/button/MaterialButtonToggleGroup;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    new-instance v0, Landroidx/constraintlayout/widget/o;

    invoke-direct {v0}, Landroidx/constraintlayout/widget/o;-><init>()V

    invoke-virtual {v0, p0}, Landroidx/constraintlayout/widget/o;->d(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    sget-object v1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p0}, Ly0/l0;->d(Landroid/view/View;)I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    if-eqz v1, :cond_1

    const/4 v2, 0x2

    :cond_1
    iget-object v1, v0, Landroidx/constraintlayout/widget/o;->c:Ljava/util/HashMap;

    const v4, 0x7f0a02ec

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/j;

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    const/high16 v4, -0x80000000

    const/4 v5, -0x1

    iget-object v1, v1, Landroidx/constraintlayout/widget/j;->d:Landroidx/constraintlayout/widget/k;

    packed-switch v2, :pswitch_data_0

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "unknown constraint"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_0
    const/high16 v2, -0x40800000    # -1.0f

    iput v2, v1, Landroidx/constraintlayout/widget/k;->B:F

    iput v5, v1, Landroidx/constraintlayout/widget/k;->A:I

    iput v5, v1, Landroidx/constraintlayout/widget/k;->z:I

    goto :goto_1

    :pswitch_1
    iput v5, v1, Landroidx/constraintlayout/widget/k;->u:I

    iput v5, v1, Landroidx/constraintlayout/widget/k;->v:I

    iput v3, v1, Landroidx/constraintlayout/widget/k;->J:I

    iput v4, v1, Landroidx/constraintlayout/widget/k;->Q:I

    goto :goto_1

    :pswitch_2
    iput v5, v1, Landroidx/constraintlayout/widget/k;->s:I

    iput v5, v1, Landroidx/constraintlayout/widget/k;->t:I

    iput v3, v1, Landroidx/constraintlayout/widget/k;->K:I

    iput v4, v1, Landroidx/constraintlayout/widget/k;->R:I

    goto :goto_1

    :pswitch_3
    iput v5, v1, Landroidx/constraintlayout/widget/k;->p:I

    iput v5, v1, Landroidx/constraintlayout/widget/k;->q:I

    iput v5, v1, Landroidx/constraintlayout/widget/k;->r:I

    iput v3, v1, Landroidx/constraintlayout/widget/k;->L:I

    iput v4, v1, Landroidx/constraintlayout/widget/k;->S:I

    goto :goto_1

    :pswitch_4
    iput v5, v1, Landroidx/constraintlayout/widget/k;->n:I

    iput v5, v1, Landroidx/constraintlayout/widget/k;->o:I

    iput v3, v1, Landroidx/constraintlayout/widget/k;->I:I

    iput v4, v1, Landroidx/constraintlayout/widget/k;->P:I

    goto :goto_1

    :pswitch_5
    iput v5, v1, Landroidx/constraintlayout/widget/k;->m:I

    iput v5, v1, Landroidx/constraintlayout/widget/k;->l:I

    iput v3, v1, Landroidx/constraintlayout/widget/k;->H:I

    iput v4, v1, Landroidx/constraintlayout/widget/k;->N:I

    goto :goto_1

    :pswitch_6
    iput v5, v1, Landroidx/constraintlayout/widget/k;->k:I

    iput v5, v1, Landroidx/constraintlayout/widget/k;->j:I

    iput v5, v1, Landroidx/constraintlayout/widget/k;->G:I

    iput v4, v1, Landroidx/constraintlayout/widget/k;->O:I

    goto :goto_1

    :pswitch_7
    iput v5, v1, Landroidx/constraintlayout/widget/k;->i:I

    iput v5, v1, Landroidx/constraintlayout/widget/k;->h:I

    iput v5, v1, Landroidx/constraintlayout/widget/k;->F:I

    iput v4, v1, Landroidx/constraintlayout/widget/k;->M:I

    :cond_3
    :goto_1
    invoke-virtual {v0, p0}, Landroidx/constraintlayout/widget/o;->a(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    :cond_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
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

.method public final onAttachedToWindow()V
    .locals 0

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0}, Lcom/google/android/material/timepicker/TimePickerView;->j()V

    return-void
.end method

.method public final onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    if-ne p1, p0, :cond_0

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lcom/google/android/material/timepicker/TimePickerView;->j()V

    :cond_0
    return-void
.end method
