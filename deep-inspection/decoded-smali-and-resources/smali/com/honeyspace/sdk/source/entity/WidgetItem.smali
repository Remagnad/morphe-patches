.class public interface abstract Lcom/honeyspace/sdk/source/entity/WidgetItem;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/BaseItem;
.implements Lcom/honeyspace/sdk/source/entity/SpannableItem;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/entity/WidgetItem$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract equals(Ljava/lang/String;Landroid/os/UserHandle;)Z
.end method

.method public abstract getAppWidgetId()I
.end method

.method public abstract getComponent()Ljava/lang/String;
.end method

.method public abstract getRestored()I
.end method

.method public abstract getUser()Landroid/os/UserHandle;
.end method
