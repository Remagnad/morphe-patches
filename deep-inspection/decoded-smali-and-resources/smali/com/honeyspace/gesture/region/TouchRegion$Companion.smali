.class public final Lcom/honeyspace/gesture/region/TouchRegion$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/region/TouchRegion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/gesture/region/TouchRegion$Companion;

.field public static final DEFAULT_NAVBAR_VALUE:I = 0x30


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/region/TouchRegion$Companion;

    invoke-direct {v0}, Lcom/honeyspace/gesture/region/TouchRegion$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/region/TouchRegion$Companion;->$$INSTANCE:Lcom/honeyspace/gesture/region/TouchRegion$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
