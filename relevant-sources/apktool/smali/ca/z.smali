.class public final synthetic Lca/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/view/View$OnCreateContextMenuListener;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View$OnCreateContextMenuListener;I)V
    .locals 0

    iput p2, p0, Lca/z;->a:I

    iput-object p1, p0, Lca/z;->b:Landroid/view/View$OnCreateContextMenuListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .locals 1

    iget v0, p0, Lca/z;->a:I

    iget-object p0, p0, Lca/z;->b:Landroid/view/View$OnCreateContextMenuListener;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;->a(Lcom/honeyspace/ui/common/quickoption/DeleteFolderDialog;Landroid/content/DialogInterface;)V

    return-void

    :pswitch_1
    check-cast p0, Lf/p;

    sget p1, Lcom/honeyspace/search/ui/setting/SettingsPreferenceFragment;->F:I

    const-string p1, "$this_apply"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lf/p;->k:Lf/n;

    iget-object p1, p1, Lf/n;->k:Landroid/widget/Button;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object p0

    const v0, 0x7f060086

    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    :goto_0
    check-cast p0, Lcom/honeyspace/ui/common/quickoption/DeleteStackedWidgetDialog;

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/quickoption/DeleteStackedWidgetDialog;->a(Lcom/honeyspace/ui/common/quickoption/DeleteStackedWidgetDialog;Landroid/content/DialogInterface;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
