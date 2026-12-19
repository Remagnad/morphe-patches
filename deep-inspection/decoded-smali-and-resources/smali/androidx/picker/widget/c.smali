.class public final Landroidx/picker/widget/c;
.super Landroidx/recyclerview/widget/i0;
.source "SourceFile"


# instance fields
.field public final synthetic c:I

.field public final synthetic d:Landroidx/recyclerview/widget/GridLayoutManager;

.field public final synthetic e:Landroidx/picker/widget/SeslAppPickerGridView;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker/widget/SeslAppPickerGridView;Landroidx/recyclerview/widget/GridLayoutManager;I)V
    .locals 0

    iput p3, p0, Landroidx/picker/widget/c;->c:I

    iput-object p1, p0, Landroidx/picker/widget/c;->e:Landroidx/picker/widget/SeslAppPickerGridView;

    iput-object p2, p0, Landroidx/picker/widget/c;->d:Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-direct {p0}, Landroidx/recyclerview/widget/i0;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(I)I
    .locals 4

    iget v0, p0, Landroidx/picker/widget/c;->c:I

    const/4 v1, -0x1

    iget-object v2, p0, Landroidx/picker/widget/c;->d:Landroidx/recyclerview/widget/GridLayoutManager;

    const/4 v3, 0x1

    iget-object p0, p0, Landroidx/picker/widget/c;->e:Landroidx/picker/widget/SeslAppPickerGridView;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget-object v0, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    if-eqz v0, :cond_2

    if-ltz p1, :cond_2

    invoke-virtual {v0}, Lt1/h;->getItemCount()I

    move-result v0

    if-ge p1, v0, :cond_2

    iget-object p0, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    invoke-virtual {p0, p1}, Lt1/h;->c(I)Lp2/h;

    move-result-object p0

    instance-of p1, p0, Ln2/g;

    if-eqz p1, :cond_1

    check-cast p0, Ln2/g;

    check-cast p0, Lp2/c;

    iget p0, p0, Lp2/c;->d:I

    if-ne p0, v1, :cond_0

    iget p0, v2, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    :cond_0
    move v3, p0

    goto :goto_0

    :cond_1
    iget v3, v2, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    :cond_2
    :goto_0
    return v3

    :goto_1
    iget-object v0, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    if-eqz v0, :cond_5

    if-ltz p1, :cond_5

    invoke-virtual {v0}, Lt1/h;->getItemCount()I

    move-result v0

    if-ge p1, v0, :cond_5

    iget-object p0, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    invoke-virtual {p0, p1}, Lt1/h;->c(I)Lp2/h;

    move-result-object p0

    instance-of p1, p0, Ln2/g;

    if-eqz p1, :cond_4

    check-cast p0, Ln2/g;

    check-cast p0, Lp2/c;

    iget p0, p0, Lp2/c;->d:I

    if-ne p0, v1, :cond_3

    iget p0, v2, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    :cond_3
    move v3, p0

    goto :goto_2

    :cond_4
    iget v3, v2, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    :cond_5
    :goto_2
    return v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
