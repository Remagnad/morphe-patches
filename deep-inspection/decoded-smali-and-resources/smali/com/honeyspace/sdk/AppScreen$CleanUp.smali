.class public final Lcom/honeyspace/sdk/AppScreen$CleanUp;
.super Lcom/honeyspace/sdk/AppScreen;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/AppScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CleanUp"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/AppScreen$CleanUp;

.field private static final reapplyState:Lcom/honeyspace/sdk/AppScreen$CleanUp;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/AppScreen$CleanUp;

    invoke-direct {v0}, Lcom/honeyspace/sdk/AppScreen$CleanUp;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/AppScreen$CleanUp;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$CleanUp;

    sput-object v0, Lcom/honeyspace/sdk/AppScreen$CleanUp;->reapplyState:Lcom/honeyspace/sdk/AppScreen$CleanUp;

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
.method public getReapplyState()Lcom/honeyspace/sdk/AppScreen$CleanUp;
    .locals 0

    .line 2
    sget-object p0, Lcom/honeyspace/sdk/AppScreen$CleanUp;->reapplyState:Lcom/honeyspace/sdk/AppScreen$CleanUp;

    return-object p0
.end method

.method public bridge synthetic getReapplyState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/sdk/AppScreen$CleanUp;->getReapplyState()Lcom/honeyspace/sdk/AppScreen$CleanUp;

    move-result-object p0

    return-object p0
.end method
