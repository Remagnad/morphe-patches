.class public final Landroidx/picker/widget/f0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/picker/widget/t;


# instance fields
.field public final synthetic e:Landroid/view/ViewGroup;


# direct methods
.method public synthetic constructor <init>(Landroid/view/ViewGroup;)V
    .locals 0

    iput-object p1, p0, Landroidx/picker/widget/f0;->e:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 3

    iget-object p0, p0, Landroidx/picker/widget/f0;->e:Landroid/view/ViewGroup;

    check-cast p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;

    iget-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->y:Landroidx/picker/widget/t;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Landroidx/picker/widget/t;->a(I)V

    :cond_0
    iget-boolean v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->o:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->m:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    invoke-virtual {v2}, Landroidx/picker/widget/u;->getAppDataList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, p1, :cond_1

    const v2, 0x7f1303ef

    goto :goto_0

    :cond_1
    const v2, 0x7f1303ee

    :goto_0
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->r:Landroid/view/View;

    if-nez p1, :cond_3

    const/4 p1, 0x0

    goto :goto_1

    :cond_3
    const/4 p1, 0x4

    :goto_1
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
