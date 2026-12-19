.class public final Lcom/samsung/android/gtscell/data/GtsStoreContent$GalaxyStoreSticker;
.super Lcom/samsung/android/gtscell/data/GtsStoreContent;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/gtscell/data/GtsStoreContent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "GalaxyStoreSticker"
.end annotation


# instance fields
.field private final contentType:Ljava/lang/String;

.field private final packageName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentType"

    invoke-static {p2, v0}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/samsung/android/gtscell/data/GtsStoreType;->GALAXY_STORE_STICKER:Lcom/samsung/android/gtscell/data/GtsStoreType;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/gtscell/data/GtsStoreContent;-><init>(Lcom/samsung/android/gtscell/data/GtsStoreType;Lkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lcom/samsung/android/gtscell/data/GtsStoreContent$GalaxyStoreSticker;->packageName:Ljava/lang/String;

    iput-object p2, p0, Lcom/samsung/android/gtscell/data/GtsStoreContent$GalaxyStoreSticker;->contentType:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getContentType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/GtsStoreContent$GalaxyStoreSticker;->contentType:Ljava/lang/String;

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/gtscell/data/GtsStoreContent$GalaxyStoreSticker;->packageName:Ljava/lang/String;

    return-object p0
.end method
