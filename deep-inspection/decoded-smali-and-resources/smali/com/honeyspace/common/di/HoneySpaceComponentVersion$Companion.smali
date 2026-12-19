.class public final Lcom/honeyspace/common/di/HoneySpaceComponentVersion$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/di/HoneySpaceComponentVersion;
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
    invoke-direct {p0}, Lcom/honeyspace/common/di/HoneySpaceComponentVersion$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final next()Lcom/honeyspace/common/di/HoneySpaceComponentVersion;
    .locals 3

    new-instance p0, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1}, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;-><init>(IILkotlin/jvm/internal/f;)V

    return-object p0
.end method
