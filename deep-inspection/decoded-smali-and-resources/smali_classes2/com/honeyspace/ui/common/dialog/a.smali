.class public final synthetic Lcom/honeyspace/ui/common/dialog/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/app/AlertDialog;

.field public final synthetic c:Landroid/app/DialogFragment;


# direct methods
.method public synthetic constructor <init>(Landroid/app/AlertDialog;Landroid/app/DialogFragment;I)V
    .locals 0

    iput p3, p0, Lcom/honeyspace/ui/common/dialog/a;->a:I

    iput-object p1, p0, Lcom/honeyspace/ui/common/dialog/a;->b:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/honeyspace/ui/common/dialog/a;->c:Landroid/app/DialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .locals 2

    iget v0, p0, Lcom/honeyspace/ui/common/dialog/a;->a:I

    iget-object v1, p0, Lcom/honeyspace/ui/common/dialog/a;->b:Landroid/app/AlertDialog;

    iget-object p0, p0, Lcom/honeyspace/ui/common/dialog/a;->c:Landroid/app/DialogFragment;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;

    invoke-static {v1, p0, p1}, Lcom/honeyspace/ui/common/dialog/DeletePageDialog;->a(Landroid/app/AlertDialog;Lcom/honeyspace/ui/common/dialog/DeletePageDialog;Landroid/content/DialogInterface;)V

    return-void

    :goto_0
    check-cast p0, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;

    invoke-static {v1, p0, p1}, Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;->a(Landroid/app/AlertDialog;Lcom/honeyspace/ui/common/dialog/RemovePairAppsDialog;Landroid/content/DialogInterface;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
