.class public final Lcom/honeyspace/ui/common/util/EditLockPopup$createSnackBar$snackBar$1;
.super Lx6/j;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/util/EditLockPopup;->createSnackBar(Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;)Lx6/o;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lx6/j;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lx6/j;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onDismissed(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    check-cast p1, Lx6/o;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/util/EditLockPopup$createSnackBar$snackBar$1;->onDismissed(Lx6/o;I)V

    return-void
.end method

.method public onDismissed(Lx6/o;I)V
    .locals 0

    const/4 p0, 0x0

    .line 2
    invoke-static {p0}, Lcom/honeyspace/ui/common/util/EditLockPopup;->access$setSnackBar$p(Lx6/o;)V

    const/4 p0, 0x0

    .line 3
    invoke-static {p0}, Lcom/honeyspace/ui/common/util/EditLockPopup;->access$setFirstBottom$p(I)V

    return-void
.end method
