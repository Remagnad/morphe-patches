.class public final Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;
.super Lcom/honeyspace/sdk/HomeScreen;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/AddWidgetMode;
.implements Lcom/honeyspace/sdk/PopupFolderMode;
.implements Lcom/honeyspace/sdk/FolderMode;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/HomeScreen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AddWidgetPopupFolder"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;

.field private static final reapplyState:Lcom/honeyspace/sdk/HomeScreen$Normal;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;

    invoke-direct {v0}, Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    sput-object v0, Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;->reapplyState:Lcom/honeyspace/sdk/HomeScreen$Normal;

    return-void
.end method

.method private constructor <init>()V
    .locals 6

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$OpenPopupFolder;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$OpenPopupFolder;

    const/4 v3, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/sdk/HomeScreen;-><init>(Lcom/honeyspace/sdk/HoneyScreen$Name;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyState;ILkotlin/jvm/internal/f;)V

    return-void
.end method


# virtual methods
.method public getReapplyState()Lcom/honeyspace/sdk/HomeScreen$Normal;
    .locals 0

    .line 2
    sget-object p0, Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;->reapplyState:Lcom/honeyspace/sdk/HomeScreen$Normal;

    return-object p0
.end method

.method public bridge synthetic getReapplyState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/sdk/HomeScreen$AddWidgetPopupFolder;->getReapplyState()Lcom/honeyspace/sdk/HomeScreen$Normal;

    move-result-object p0

    return-object p0
.end method
