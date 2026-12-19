.class public interface abstract Lcom/samsung/android/gtscell/GtsCellItemProvider;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/gtscell/GtsCellItemProvider$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract getGtsItemGroups(Ljava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/samsung/android/gtscell/data/GtsItemSupplierGroup;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getPrivateCategory(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract setGtsItem(Ljava/lang/String;Lcom/samsung/android/gtscell/data/GtsItem;Lcom/samsung/android/gtscell/data/GtsConfiguration;Lcom/samsung/android/gtscell/ResultCallback;)V
.end method
