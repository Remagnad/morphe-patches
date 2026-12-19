.class public final Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/navigationbar/store/SystemBarProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;

.field private static final mode2Button:I

.field private static final mode3Button:I

.field private static final modeGestural:I

.field private static final modeSamsungGestrual:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;

    invoke-direct {v0}, Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;-><init>()V

    sput-object v0, Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;->$$INSTANCE:Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;

    const/4 v0, 0x1

    sput v0, Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;->mode2Button:I

    const/4 v0, 0x2

    sput v0, Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;->modeGestural:I

    const/4 v0, 0x3

    sput v0, Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;->modeSamsungGestrual:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getMode2Button()I
    .locals 0

    sget p0, Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;->mode2Button:I

    return p0
.end method

.method public final getMode3Button()I
    .locals 0

    sget p0, Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;->mode3Button:I

    return p0
.end method

.method public final getModeGestural()I
    .locals 0

    sget p0, Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;->modeGestural:I

    return p0
.end method

.method public final getModeSamsungGestrual()I
    .locals 0

    sget p0, Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;->modeSamsungGestrual:I

    return p0
.end method
