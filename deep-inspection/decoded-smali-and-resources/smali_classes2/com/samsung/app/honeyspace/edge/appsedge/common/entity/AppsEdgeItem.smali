.class public abstract Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;,
        Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;,
        Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract copy(Z)Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;
.end method

.method public abstract getItem()Lcom/honeyspace/sdk/source/entity/IconItem;
.end method

.method public abstract getKey()Ljava/lang/String;
.end method

.method public abstract getPosition()I
.end method

.method public abstract getSearchWord()Ljava/lang/String;
.end method

.method public abstract getStartPos()I
.end method

.method public abstract getType()Ljava/lang/String;
.end method

.method public abstract isAdded()Z
.end method

.method public abstract isDummy()Z
.end method

.method public abstract isEmpty()Z
.end method

.method public abstract isFavorite()Z
.end method

.method public abstract isSelected()Z
.end method

.method public abstract setAdded(Z)V
.end method

.method public abstract setDummy(Z)V
.end method

.method public abstract setEmpty(Z)V
.end method

.method public abstract setFavorite(Z)V
.end method

.method public abstract setItem(Lcom/honeyspace/sdk/source/entity/IconItem;)V
.end method

.method public abstract setKey(Ljava/lang/String;)V
.end method

.method public abstract setPosition(I)V
.end method

.method public abstract setSearchWord(Ljava/lang/String;)V
.end method

.method public abstract setSelected(Z)V
.end method

.method public abstract setStartPos(I)V
.end method

.method public abstract setType(Ljava/lang/String;)V
.end method
