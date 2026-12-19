.class public interface abstract Lcom/honeyspace/sdk/HoneyFactory;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/HoneyFactory$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract clearCache()V
.end method

.method public abstract create(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;Landroid/content/Context;)Lcom/honeyspace/sdk/Honey;
.end method

.method public abstract createAlone(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;Landroid/content/Context;)Lcom/honeyspace/sdk/Honey;
.end method

.method public abstract obtain(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;Landroid/content/Context;)Lcom/honeyspace/sdk/Honey;
.end method

.method public abstract recycle(Lcom/honeyspace/sdk/Honey;)V
.end method

.method public abstract setA11yFocusedHoney(Lcom/honeyspace/sdk/Honey;)V
.end method
