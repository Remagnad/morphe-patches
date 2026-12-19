.class public final Lcom/honeyspace/ui/common/iconview/IconSupplier$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/iconview/IconSupplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static clear(Lcom/honeyspace/ui/common/iconview/IconSupplier;)V
    .locals 0

    return-void
.end method

.method public static updateIcon(Lcom/honeyspace/ui/common/iconview/IconSupplier;)V
    .locals 0

    .line 1
    return-void
.end method

.method public static updateIcon(Lcom/honeyspace/ui/common/iconview/IconSupplier;Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-interface {p0}, Lcom/honeyspace/ui/common/iconview/IconSupplier;->updateIcon()V

    .line 3
    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    invoke-interface {p0}, Lcom/honeyspace/ui/common/iconview/IconSupplier;->get()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    return-void
.end method

.method public static updateIconSize(Lcom/honeyspace/ui/common/iconview/IconSupplier;I)V
    .locals 0

    return-void
.end method
