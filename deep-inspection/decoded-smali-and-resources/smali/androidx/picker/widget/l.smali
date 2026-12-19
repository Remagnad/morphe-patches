.class public final Landroidx/picker/widget/l;
.super Landroidx/recyclerview/widget/i0;
.source "SourceFile"


# instance fields
.field public final synthetic c:Landroidx/picker/widget/SeslAppPickerGridView;

.field public final synthetic d:Landroidx/recyclerview/widget/GridLayoutManager;


# direct methods
.method public constructor <init>(Landroidx/picker/widget/SeslAppPickerGridView;Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;)V
    .locals 0

    iput-object p1, p0, Landroidx/picker/widget/l;->c:Landroidx/picker/widget/SeslAppPickerGridView;

    iput-object p2, p0, Landroidx/picker/widget/l;->d:Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-direct {p0}, Landroidx/recyclerview/widget/i0;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(I)I
    .locals 2

    iget-object v0, p0, Landroidx/picker/widget/l;->c:Landroidx/picker/widget/SeslAppPickerGridView;

    iget-object v1, v0, Landroidx/picker/widget/u;->e:Lt1/h;

    if-eqz v1, :cond_2

    if-ltz p1, :cond_2

    invoke-virtual {v1}, Lt1/h;->getItemCount()I

    move-result v1

    if-ge p1, v1, :cond_2

    iget-object v0, v0, Landroidx/picker/widget/u;->e:Lt1/h;

    invoke-virtual {v0, p1}, Lt1/h;->c(I)Lp2/h;

    move-result-object p1

    instance-of v0, p1, Ln2/g;

    iget-object p0, p0, Landroidx/picker/widget/l;->d:Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v0, :cond_1

    check-cast p1, Ln2/g;

    check-cast p1, Lp2/c;

    iget p1, p1, Lp2/c;->d:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    iget p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    :cond_0
    return p1

    :cond_1
    iget p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    return p0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method
