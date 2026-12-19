.class public interface abstract Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract addToFolder(Landroid/view/View;IIZ)V
.end method

.method public abstract addToHome(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
.end method

.method public abstract checkPosition(Landroid/view/View;Landroid/os/Bundle;)V
.end method

.method public abstract createFolder(Landroid/view/View;IIZ)V
.end method

.method public abstract deleteFolder(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
.end method

.method public abstract disable(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V
.end method

.method public abstract getDisableCandidateAppCache()Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;
.end method

.method public abstract getFastRecyclerView()Lcom/honeyspace/ui/common/FastRecyclerView;
.end method

.method public abstract getTag()Ljava/lang/String;
.end method

.method public abstract moveItem(Landroid/view/View;IIZ)V
.end method

.method public abstract moveNextPage(Landroid/content/Context;)V
.end method

.method public abstract movePreviousPage(Landroid/content/Context;)V
.end method

.method public abstract moveThis(Landroid/view/View;IIZ)Ljava/lang/String;
.end method

.method public abstract openHomeOptions(Landroid/content/Context;)V
.end method

.method public abstract openQuickOptions(Landroid/view/View;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V
.end method

.method public abstract removeFromHome(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
.end method

.method public abstract removeItem(Landroid/view/View;)V
.end method

.method public abstract sendMoveToOther(ZLandroid/view/View;Landroid/os/Bundle;)V
.end method

.method public abstract uninstall(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V
.end method
