.class public Landroidx/picker3/app/SeslColorPickerDialogFragment;
.super Landroidx/appcompat/app/AppCompatDialogFragment;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public e:Lw1/b;

.field public h:Ljava/lang/Integer;

.field public i:[I

.field public j:Z

.field public k:Z

.field public l:Z

.field public m:Landroidx/picker3/widget/SeslColorPicker;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatDialogFragment;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->h:Ljava/lang/Integer;

    iput-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->i:[I

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->j:Z

    iput-boolean v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->k:Z

    iput-boolean v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->l:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const/4 v0, -0x2

    if-eq p2, v0, :cond_2

    const/4 p1, -0x1

    if-eq p2, p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Landroid/view/Window;->setSoftInputMode(I)V

    :cond_1
    iget-object p0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->m:Landroidx/picker3/widget/SeslColorPicker;

    iget-object p1, p0, Landroidx/picker3/widget/SeslColorPicker;->j:Landroidx/picker/widget/c0;

    invoke-virtual {p1}, Landroidx/picker/widget/c0;->a()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Landroidx/picker3/widget/SeslColorPicker;->F:Landroidx/picker3/widget/n;

    iput-object p1, p0, Landroidx/picker3/widget/n;->a:Ljava/lang/Integer;

    goto :goto_0

    :cond_2
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_3
    :goto_0
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    if-eqz p1, :cond_0

    const-string v0, "recently_used_colors"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->i:[I

    const-string v0, "current_color"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iput-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->h:Ljava/lang/Integer;

    const-string v0, "opacity_bar_enabled"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->k:Z

    :cond_0
    return-void
.end method

.method public final onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 3

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Lw1/b;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lw1/b;-><init>(Landroidx/fragment/app/d0;I)V

    iput-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->e:Lw1/b;

    const v1, 0x7f130324

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v0, v2, v1, p0}, Lf/p;->f(ILjava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    iget-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->e:Lw1/b;

    const v1, 0x7f130323

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, -0x2

    invoke-virtual {v0, v1, p1, p0}, Lf/p;->f(ILjava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    iget-object p0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->e:Lw1/b;

    return-object p0
.end method

.method public final onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 5

    const v0, 0x7f0d0171

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/picker3/widget/SeslColorPicker;

    iput-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->m:Landroidx/picker3/widget/SeslColorPicker;

    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/DialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v2, "color_set_listener"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v2

    invoke-static {v2}, Lw1/a;->f(Ljava/io/Serializable;)V

    const-string v2, "current_color"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    iput-object v2, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->h:Ljava/lang/Integer;

    const-string v2, "recently_used_colors"

    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v2

    iput-object v2, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->i:[I

    const-string v2, "show_opacity_bar"

    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->j:Z

    const-string v2, "show_only_spectrum"

    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->l:Z

    :cond_1
    iget-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->h:Ljava/lang/Integer;

    if-eqz v0, :cond_2

    iget-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->m:Landroidx/picker3/widget/SeslColorPicker;

    invoke-virtual {v0}, Landroidx/picker3/widget/SeslColorPicker;->getRecentColorInfo()Landroidx/picker3/widget/n;

    move-result-object v0

    iget-object v2, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->h:Ljava/lang/Integer;

    iput-object v2, v0, Landroidx/picker3/widget/n;->b:Ljava/lang/Integer;

    :cond_2
    iget-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->i:[I

    if-eqz v0, :cond_3

    iget-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->m:Landroidx/picker3/widget/SeslColorPicker;

    invoke-virtual {v0}, Landroidx/picker3/widget/SeslColorPicker;->getRecentColorInfo()Landroidx/picker3/widget/n;

    move-result-object v0

    iget-object v2, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->i:[I

    invoke-virtual {v0, v2}, Landroidx/picker3/widget/n;->a([I)V

    :cond_3
    iget-boolean v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->l:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    iget-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->m:Landroidx/picker3/widget/SeslColorPicker;

    iget-object v3, v0, Landroidx/picker3/widget/SeslColorPicker;->v:Lcom/google/android/material/tabs/TabLayout;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0}, Landroidx/picker3/widget/SeslColorPicker;->a()V

    iget-boolean v3, v0, Landroidx/picker3/widget/SeslColorPicker;->n:Z

    if-nez v3, :cond_4

    const/4 v3, 0x1

    iput-boolean v3, v0, Landroidx/picker3/widget/SeslColorPicker;->n:Z

    :cond_4
    iget-object v3, v0, Landroidx/picker3/widget/SeslColorPicker;->s:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, v0, Landroidx/picker3/widget/SeslColorPicker;->t:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, v0, Landroidx/picker3/widget/SeslColorPicker;->L:Landroid/widget/EditText;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setInputType(I)V

    iget-object v3, v0, Landroidx/picker3/widget/SeslColorPicker;->M:Landroid/widget/EditText;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setInputType(I)V

    iget-object v3, v0, Landroidx/picker3/widget/SeslColorPicker;->O:Landroid/widget/EditText;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setInputType(I)V

    iget-object v0, v0, Landroidx/picker3/widget/SeslColorPicker;->N:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setInputType(I)V

    :cond_5
    iget-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->m:Landroidx/picker3/widget/SeslColorPicker;

    iget-boolean v3, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->k:Z

    invoke-virtual {v0, v3}, Landroidx/picker3/widget/SeslColorPicker;->setOpacityBarEnabled(Z)V

    iget-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->m:Landroidx/picker3/widget/SeslColorPicker;

    invoke-virtual {v0}, Landroidx/picker3/widget/SeslColorPicker;->h()V

    iget-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->m:Landroidx/picker3/widget/SeslColorPicker;

    invoke-virtual {v0, v1}, Landroidx/picker3/widget/SeslColorPicker;->setOnColorChangedListener(Landroidx/picker3/widget/k;)V

    iget-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->m:Landroidx/picker3/widget/SeslColorPicker;

    iget-boolean v1, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->j:Z

    invoke-virtual {v0, v1}, Landroidx/picker3/widget/SeslColorPicker;->b(Z)V

    iget-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->e:Lw1/b;

    iget-object v1, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->m:Landroidx/picker3/widget/SeslColorPicker;

    iget-object v0, v0, Lf/p;->k:Lf/n;

    iput-object v1, v0, Lf/n;->h:Landroid/view/View;

    iput v2, v0, Lf/n;->i:I

    iput-boolean v2, v0, Lf/n;->j:Z

    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    iget-object v0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->m:Landroidx/picker3/widget/SeslColorPicker;

    invoke-virtual {v0}, Landroidx/picker3/widget/SeslColorPicker;->getRecentColorInfo()Landroidx/picker3/widget/n;

    move-result-object v0

    iget-object v1, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->m:Landroidx/picker3/widget/SeslColorPicker;

    invoke-virtual {v1}, Landroidx/picker3/widget/SeslColorPicker;->getRecentColorInfo()Landroidx/picker3/widget/n;

    move-result-object v1

    iget-object v1, v1, Landroidx/picker3/widget/n;->a:Ljava/lang/Integer;

    iput-object v1, v0, Landroidx/picker3/widget/n;->b:Ljava/lang/Integer;

    const-string v0, "recently_used_colors"

    iget-object v1, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->i:[I

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putIntArray(Ljava/lang/String;[I)V

    const-string v0, "current_color"

    iget-object v1, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->h:Ljava/lang/Integer;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string v0, "opacity_bar_enabled"

    iget-boolean p0, p0, Landroidx/picker3/app/SeslColorPickerDialogFragment;->k:Z

    invoke-virtual {p1, v0, p0}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method
