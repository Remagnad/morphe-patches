.class public interface abstract Lcom/honeyspace/sdk/gts/HoneySpaceGtsItem;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/gts/HoneySpaceGtsItem$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract getGtsItemSupplier(Landroid/content/Context;)Lcom/samsung/android/gtscell/data/GtsItemSupplier;
.end method

.method public abstract getKey()Ljava/lang/String;
.end method

.method public abstract isEnabled(Landroid/content/Context;)Z
.end method

.method public abstract onSetGtsItemFinished()Z
.end method

.method public abstract setGtsItem(Landroid/content/Context;Lcom/samsung/android/gtscell/data/GtsItem;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/ResultCallback;)V
.end method
