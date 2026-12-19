.class public final Lcom/honeyspace/sdk/HoneyPositionData$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/HoneyPositionData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/sdk/HoneyPositionData$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final serializer()Lgn/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lgn/b;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/sdk/HoneyPositionData$$serializer;->INSTANCE:Lcom/honeyspace/sdk/HoneyPositionData$$serializer;

    return-object p0
.end method
