.class public interface abstract Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract getMoveToOther()Z
.end method

.method public abstract getTag()Ljava/lang/String;
.end method

.method public abstract getUniversalSwitchInfo()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;
.end method

.method public abstract operateUniversalSwitchAction(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Landroid/os/Bundle;)Lmm/n;
.end method

.method public abstract setMoveToOther(Z)V
.end method

.method public abstract setUniversalSwitchInfo(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;)V
.end method
