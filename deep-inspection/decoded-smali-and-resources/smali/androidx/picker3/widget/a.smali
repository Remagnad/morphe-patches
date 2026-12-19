.class public final Landroidx/picker3/widget/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/picker3/widget/SeslColorPicker;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker3/widget/SeslColorPicker;I)V
    .locals 0

    iput p2, p0, Landroidx/picker3/widget/a;->e:I

    iput-object p1, p0, Landroidx/picker3/widget/a;->h:Landroidx/picker3/widget/SeslColorPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    iget p1, p0, Landroidx/picker3/widget/a;->e:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    iget-object p0, p0, Landroidx/picker3/widget/a;->h:Landroidx/picker3/widget/SeslColorPicker;

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iput-boolean v1, p0, Landroidx/picker3/widget/SeslColorPicker;->Q:Z

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_1

    if-eq p1, v1, :cond_0

    const/4 p2, 0x3

    if-eq p1, p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/picker3/widget/SeslColorPicker;->B:Landroidx/picker3/widget/SeslGradientColorSeekBar;

    invoke-virtual {p0, v0}, Landroid/view/View;->setSelected(Z)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->y:Landroid/widget/HorizontalScrollView;

    if-eqz p1, :cond_2

    invoke-virtual {p1, v1}, Landroid/widget/HorizontalScrollView;->requestDisallowInterceptTouchEvent(Z)V

    :cond_2
    iget-object p0, p0, Landroidx/picker3/widget/SeslColorPicker;->B:Landroidx/picker3/widget/SeslGradientColorSeekBar;

    invoke-virtual {p0, v1}, Landroid/view/View;->setSelected(Z)V

    move v0, v1

    :goto_0
    return v0

    :goto_1
    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->K:Landroid/widget/EditText;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    iget-object p0, p0, Landroidx/picker3/widget/SeslColorPicker;->y:Landroid/widget/HorizontalScrollView;

    if-eqz p0, :cond_4

    invoke-virtual {p0, v1}, Landroid/widget/HorizontalScrollView;->requestDisallowInterceptTouchEvent(Z)V

    :cond_4
    move v0, v1

    :goto_2
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
