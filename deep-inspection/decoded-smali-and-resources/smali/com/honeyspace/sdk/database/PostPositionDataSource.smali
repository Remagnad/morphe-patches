.class public interface abstract Lcom/honeyspace/sdk/database/PostPositionDataSource;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract deleteAllOnApps()V
.end method

.method public abstract deleteAllOnFrontHome()V
.end method

.method public abstract deleteAllOnHome()V
.end method

.method public abstract deleteFromApps(Ljava/lang/String;)V
.end method

.method public abstract deleteFromFrontHome(Ljava/lang/String;)V
.end method

.method public abstract deleteFromHome(Ljava/lang/String;)V
.end method

.method public abstract getAppsItem(Ljava/lang/String;)Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;
.end method

.method public abstract getFrontHomeItems(Ljava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getHomeItems(Ljava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;",
            ">;"
        }
    .end annotation
.end method

.method public abstract insert(Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;)V
.end method

.method public abstract insert(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V
.end method

.method public abstract insert(Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;)V
.end method

.method public abstract isExistOnApps(Ljava/lang/String;)Z
.end method

.method public abstract isExistOnFrontHome(Ljava/lang/String;)Z
.end method

.method public abstract isExistOnHome(Ljava/lang/String;)Z
.end method

.method public abstract isItemExistOnApps()Z
.end method

.method public abstract isItemExistOnFrontHome()Z
.end method

.method public abstract isItemExistOnHome()Z
.end method

.method public abstract update(Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;)V
.end method

.method public abstract update(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V
.end method

.method public abstract update(Lcom/honeyspace/sdk/database/entity/PostPositionHomeData;)V
.end method
