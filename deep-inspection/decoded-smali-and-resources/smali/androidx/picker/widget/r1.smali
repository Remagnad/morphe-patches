.class public final Landroidx/picker/widget/r1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public h:Z

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Landroidx/picker/widget/r1;->e:I

    iput-object p2, p0, Landroidx/picker/widget/r1;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/picker/widget/SeslDatePicker;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Landroidx/picker/widget/r1;->e:I

    .line 2
    invoke-direct {p0, v0, p1}, Landroidx/picker/widget/r1;-><init>(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget v0, p0, Landroidx/picker/widget/r1;->e:I

    iget-object v1, p0, Landroidx/picker/widget/r1;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v1, Landroidx/picker/widget/t1;

    iget-boolean v0, p0, Landroidx/picker/widget/r1;->h:Z

    invoke-virtual {v1, v0}, Landroidx/picker/widget/t1;->a(Z)V

    iget-object v0, v1, Landroidx/picker/widget/k1;->b:Landroid/widget/LinearLayout;

    check-cast v0, Landroidx/picker/widget/SeslSpinningDatePickerSpinner;

    iget-wide v1, v1, Landroidx/picker/widget/t1;->o:J

    invoke-virtual {v0, p0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :goto_0
    iget-boolean v0, p0, Landroidx/picker/widget/r1;->h:Z

    if-eqz v0, :cond_0

    move-object v0, v1

    check-cast v0, Landroidx/picker/widget/SeslDatePicker;

    iget-object v2, v0, Landroidx/picker/widget/SeslDatePicker;->U:Landroidx/viewpager/widget/ViewPager;

    iget v0, v0, Landroidx/picker/widget/SeslDatePicker;->O:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    goto :goto_1

    :cond_0
    move-object v0, v1

    check-cast v0, Landroidx/picker/widget/SeslDatePicker;

    iget-object v2, v0, Landroidx/picker/widget/SeslDatePicker;->U:Landroidx/viewpager/widget/ViewPager;

    iget v0, v0, Landroidx/picker/widget/SeslDatePicker;->O:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v2, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    :goto_1
    check-cast v1, Landroidx/picker/widget/SeslDatePicker;

    const-wide/16 v2, 0x12c

    invoke-virtual {v1, p0, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
