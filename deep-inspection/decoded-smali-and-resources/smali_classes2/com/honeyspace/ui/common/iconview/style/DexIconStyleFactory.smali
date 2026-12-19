.class public final Lcom/honeyspace/ui/common/iconview/style/DexIconStyleFactory;
.super Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;
.source "SourceFile"


# instance fields
.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;-><init>(Landroid/content/Context;)V

    const-string p1, "DexIconStyleFactory"

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/DexIconStyleFactory;->tag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDefaultDisplayOption()Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;
    .locals 9

    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v1, 0x3ccccccd    # 0.025f

    const v2, 0x3ccccccd    # 0.025f

    const v3, 0x3cf5c28f    # 0.03f

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x38

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/DexIconStyleFactory;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public setDisplayOptionList(Ljava/util/HashMap;I)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Landroid/graphics/Point;",
            "Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;",
            ">;I)V"
        }
    .end annotation

    const-string p0, "map"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Landroid/graphics/Point;

    const/16 p2, 0xe

    const/4 v0, 0x7

    invoke-direct {p0, p2, v0}, Landroid/graphics/Point;-><init>(II)V

    new-instance p2, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v2, 0x3ccccccd    # 0.025f

    const v3, 0x3ccccccd    # 0.025f

    const v4, 0x3cf5c28f    # 0.03f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x38

    const/4 v9, 0x0

    move-object v1, p2

    invoke-direct/range {v1 .. v9}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-interface {p1, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
