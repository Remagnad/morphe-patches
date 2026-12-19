.class public interface abstract Lcom/honeyspace/sdk/HoneyPlugin;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/HoneyPlugin$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract createHoney(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;Landroid/content/Context;)Lcom/honeyspace/sdk/Honey;
.end method

.method public abstract createSpace(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneySpace;
.end method

.method public abstract getCurrentSpace(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneySpace;
.end method

.method public abstract onCreate(Landroid/content/Context;Landroid/content/Context;Lcom/honeyspace/sdk/HoneyFactory;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneySharedData;)V
.end method

.method public abstract onDestroy()V
.end method

.method public abstract setUiContext(Landroid/content/Context;)V
.end method
