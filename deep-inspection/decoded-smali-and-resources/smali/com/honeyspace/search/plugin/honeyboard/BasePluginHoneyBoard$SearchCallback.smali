.class public interface abstract Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "SearchCallback"
.end annotation


# virtual methods
.method public abstract getNoResultStr(Z)Ljava/lang/String;
.end method

.method public abstract makeBeeContent(Lc9/i0;)Lcom/honeyspace/search/plugin/honeyboard/BeeContent;
.end method

.method public abstract onSearchFinished()V
.end method

.method public abstract onSearchResult(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/search/plugin/honeyboard/BeeContent;",
            ">;)V"
        }
    .end annotation
.end method
