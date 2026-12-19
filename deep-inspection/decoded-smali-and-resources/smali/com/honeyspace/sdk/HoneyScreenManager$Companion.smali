.class public final Lcom/honeyspace/sdk/HoneyScreenManager$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/HoneyScreenManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/sdk/HoneyScreenManager$Companion;

.field private static final DEFAULT_DURATION_MS:J = 0x190L

.field public static final DEFAULT_VELOCITY:F = -1.0f

.field public static final SCREEN_TRANSITION_DURATION_MS:J = 0x12cL

.field public static final SCREEN_TRANSITION_VELOCITY:F = 1.0f


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/HoneyScreenManager$Companion;

    invoke-direct {v0}, Lcom/honeyspace/sdk/HoneyScreenManager$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/HoneyScreenManager$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/HoneyScreenManager$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
