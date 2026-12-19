.class final enum Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SCHEME_TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

.field public static final enum ANDROID_RESOURCE:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

.field public static final enum CONTENT_APK:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

.field public static final enum CONTENT_IMAGE:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

.field public static final enum CONTENT_UNKNOWN:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

.field public static final enum CONTENT_VIDEO:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

.field public static final enum DATA:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

.field public static final enum HTTP:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

.field public static final enum UNKNOWN:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;
    .locals 3

    const/16 v0, 0x8

    new-array v0, v0, [Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->UNKNOWN:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->CONTENT_IMAGE:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->CONTENT_VIDEO:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->CONTENT_APK:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->CONTENT_UNKNOWN:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->ANDROID_RESOURCE:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->HTTP:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->DATA:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->UNKNOWN:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    const-string v1, "CONTENT_IMAGE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->CONTENT_IMAGE:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    const-string v1, "CONTENT_VIDEO"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->CONTENT_VIDEO:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    const-string v1, "CONTENT_APK"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->CONTENT_APK:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    const-string v1, "CONTENT_UNKNOWN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->CONTENT_UNKNOWN:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    const-string v1, "ANDROID_RESOURCE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->ANDROID_RESOURCE:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    const-string v1, "HTTP"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->HTTP:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    const-string v1, "DATA"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->DATA:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    invoke-static {}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->$values()[Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->$VALUES:[Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;
    .locals 1

    const-class v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;
    .locals 1

    sget-object v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->$VALUES:[Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    return-object v0
.end method
