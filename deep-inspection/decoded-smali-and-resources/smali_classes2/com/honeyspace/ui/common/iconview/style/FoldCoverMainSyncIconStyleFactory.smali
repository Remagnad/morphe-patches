.class public final Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;
.super Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;
.source "SourceFile"


# instance fields
.field private defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;-><init>(Landroid/content/Context;)V

    const-string p1, "FoldCoverMainSyncIconStyleFactory"

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;->tag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDefaultDisplayOption()Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;->defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "defaultOption"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public setDisplayOptionList(Ljava/util/HashMap;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Landroid/graphics/Point;",
            "Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;",
            ">;I)V"
        }
    .end annotation

    const-string v0, "map"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;->setDisplayOptionList(Ljava/util/HashMap;I)V

    new-instance p2, Landroid/graphics/Point;

    const/16 v0, 0x8

    const/4 v1, 0x5

    invoke-direct {p2, v0, v1}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast p1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/FoldCoverMainSyncIconStyleFactory;->defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    return-void
.end method
