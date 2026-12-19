.class public final Lcom/android/systemui/flags/IntFlagSerializer;
.super Lcom/android/systemui/flags/FlagSerializer;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/systemui/flags/FlagSerializer<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/android/systemui/flags/IntFlagSerializer;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/android/systemui/flags/IntFlagSerializer;

    invoke-direct {v0}, Lcom/android/systemui/flags/IntFlagSerializer;-><init>()V

    sput-object v0, Lcom/android/systemui/flags/IntFlagSerializer;->INSTANCE:Lcom/android/systemui/flags/IntFlagSerializer;

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    sget-object v0, Lcom/android/systemui/flags/IntFlagSerializer$1;->INSTANCE:Lcom/android/systemui/flags/IntFlagSerializer$1;

    sget-object v1, Lcom/android/systemui/flags/IntFlagSerializer$2;->INSTANCE:Lcom/android/systemui/flags/IntFlagSerializer$2;

    const-string v2, "int"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/systemui/flags/FlagSerializer;-><init>(Ljava/lang/String;Lum/f;Lum/e;)V

    return-void
.end method
