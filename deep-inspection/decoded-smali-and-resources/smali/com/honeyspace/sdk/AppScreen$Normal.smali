.class public final Lcom/honeyspace/sdk/AppScreen$Normal;
.super Lcom/honeyspace/sdk/AppScreen;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/NormalMode;
.implements Lcom/honeyspace/sdk/ScreenMaintainingMode;
.implements Lcom/honeyspace/sdk/MaintainingUIMode;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/AppScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Normal"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

.field private static final reapplyState:Lcom/honeyspace/sdk/AppScreen$Normal;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-direct {v0}, Lcom/honeyspace/sdk/AppScreen$Normal;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    sput-object v0, Lcom/honeyspace/sdk/AppScreen$Normal;->reapplyState:Lcom/honeyspace/sdk/AppScreen$Normal;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, v0, v0, v1, v0}, Lcom/honeyspace/sdk/AppScreen;-><init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;ILkotlin/jvm/internal/f;)V

    return-void
.end method


# virtual methods
.method public getDimColor(Lcom/honeyspace/sdk/BackgroundUtils;)I
    .locals 0

    const-string p0, "backgroundUtils"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/BackgroundUtils;->getHomeUpDimColor()I

    move-result p0

    return p0
.end method

.method public getReapplyState()Lcom/honeyspace/sdk/AppScreen$Normal;
    .locals 0

    .line 2
    sget-object p0, Lcom/honeyspace/sdk/AppScreen$Normal;->reapplyState:Lcom/honeyspace/sdk/AppScreen$Normal;

    return-object p0
.end method

.method public bridge synthetic getReapplyState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/sdk/AppScreen$Normal;->getReapplyState()Lcom/honeyspace/sdk/AppScreen$Normal;

    move-result-object p0

    return-object p0
.end method

.method public supportHomeUpBlur()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public supportHomeUpDim()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
