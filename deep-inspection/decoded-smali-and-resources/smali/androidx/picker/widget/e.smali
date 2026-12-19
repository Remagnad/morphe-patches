.class public final synthetic Landroidx/picker/widget/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/picker/widget/SeslAppPickerSelectLayout;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;I)V
    .locals 0

    iput p2, p0, Landroidx/picker/widget/e;->e:I

    iput-object p1, p0, Landroidx/picker/widget/e;->h:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, Landroidx/picker/widget/e;->e:I

    const/4 v1, 0x0

    iget-object p0, p0, Landroidx/picker/widget/e;->h:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    sget v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->C:I

    invoke-virtual {p0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->p()V

    return-void

    :pswitch_1
    sget v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->C:I

    invoke-virtual {p0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->p()V

    return-void

    :pswitch_2
    sget v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->C:I

    invoke-virtual {p0, v1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i(Z)V

    return-void

    :pswitch_3
    iget-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    iget-object v1, v0, Landroidx/picker/widget/m;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/AbstractMap;->size()I

    move-result v1

    iget-object v0, v0, Landroidx/picker/widget/m;->h:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/AbstractMap;->size()I

    move-result v0

    add-int/2addr v0, v1

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    :cond_0
    return-void

    :pswitch_4
    sget v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->C:I

    invoke-virtual {p0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->q()V

    return-void

    :pswitch_5
    sget v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->C:I

    invoke-virtual {p0, v1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i(Z)V

    return-void

    :pswitch_6
    sget v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->C:I

    invoke-virtual {p0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->p()V

    return-void

    :goto_0
    sget v0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->C:I

    invoke-virtual {p0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->p()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
