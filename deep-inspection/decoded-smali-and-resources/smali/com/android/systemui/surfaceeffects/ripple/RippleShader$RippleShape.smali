.class public final enum Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/surfaceeffects/ripple/RippleShader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RippleShape"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

.field public static final enum CIRCLE:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

.field public static final enum ELLIPSE:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

.field public static final enum ROUNDED_BOX:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;


# direct methods
.method private static final synthetic $values()[Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    const/4 v1, 0x0

    sget-object v2, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;->CIRCLE:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;->ROUNDED_BOX:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;->ELLIPSE:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    const-string v1, "CIRCLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;->CIRCLE:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    new-instance v0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    const-string v1, "ROUNDED_BOX"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;->ROUNDED_BOX:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    new-instance v0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    const-string v1, "ELLIPSE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;->ELLIPSE:Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    invoke-static {}, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;->$values()[Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;->$VALUES:[Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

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

.method public static valueOf(Ljava/lang/String;)Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;
    .locals 1

    const-class v0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    return-object p0
.end method

.method public static values()[Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;
    .locals 1

    sget-object v0, Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;->$VALUES:[Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/systemui/surfaceeffects/ripple/RippleShader$RippleShape;

    return-object v0
.end method
