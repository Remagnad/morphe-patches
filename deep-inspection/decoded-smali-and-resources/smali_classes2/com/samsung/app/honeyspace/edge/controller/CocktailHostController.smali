.class public Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "Edge.CocktailHostController"


# instance fields
.field private mCallbackListener:Lcom/samsung/android/cocktailbar/CocktailHost$ICallbackListener;

.field private mCocktailHost:Lcom/samsung/android/cocktailbar/CocktailHost;

.field private final mCocktailUpdateHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

.field private final mContext:Landroid/content/Context;

.field private final mPanelManager:Lwk/i;

.field private final mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

.field private final mUiController:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

.field private final mUiHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;Lwk/i;Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mCallbackListener:Lcom/samsung/android/cocktailbar/CocktailHost$ICallbackListener;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mUiController:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    iput-object p3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mUiHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    iput-object p4, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mPanelManager:Lwk/i;

    iput-object p5, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    iput-object p6, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mCocktailUpdateHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    return-void
.end method

.method public static bridge synthetic a(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mCocktailUpdateHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailUpdateHandler;

    return-object p0
.end method

.method public static bridge synthetic b(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public static bridge synthetic c(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lwk/i;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mPanelManager:Lwk/i;

    return-object p0
.end method

.method public static bridge synthetic d(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mTrayStateController:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    return-object p0
.end method

.method public static bridge synthetic e(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mUiController:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    return-object p0
.end method

.method public static bridge synthetic f(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mUiHandler:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    return-object p0
.end method

.method private getCallbackListener()Lcom/samsung/android/cocktailbar/CocktailHost$ICallbackListener;
    .locals 1

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;

    invoke-direct {v0, p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController$1;-><init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;)V

    return-object v0
.end method


# virtual methods
.method public createCocktailHost()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mCocktailHost:Lcom/samsung/android/cocktailbar/CocktailHost;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lzn/a;->I(Landroid/content/Context;)Z

    move-result v0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->getCallbackListener()Lcom/samsung/android/cocktailbar/CocktailHost$ICallbackListener;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mCallbackListener:Lcom/samsung/android/cocktailbar/CocktailHost$ICallbackListener;

    new-instance v1, Lcom/samsung/android/cocktailbar/CocktailHost;

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mCallbackListener:Lcom/samsung/android/cocktailbar/CocktailHost$ICallbackListener;

    invoke-direct {v1, v2, v0, v3}, Lcom/samsung/android/cocktailbar/CocktailHost;-><init>(Landroid/content/Context;ILcom/samsung/android/cocktailbar/CocktailHost$ICallbackListener;)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mCocktailHost:Lcom/samsung/android/cocktailbar/CocktailHost;

    return-void
.end method

.method public getCocktailHost()Lcom/samsung/android/cocktailbar/CocktailHost;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mCocktailHost:Lcom/samsung/android/cocktailbar/CocktailHost;

    return-object p0
.end method

.method public startListening(Z)V
    .locals 4

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mContext:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "startListening loadEdgePanel : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "Edge.CocktailHostController"

    invoke-static {v1, v0, v2}, Loc/a;->C(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mCocktailHost:Lcom/samsung/android/cocktailbar/CocktailHost;

    if-nez v1, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lzn/a;->I(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mCocktailHost:Lcom/samsung/android/cocktailbar/CocktailHost;

    invoke-virtual {v1, p1}, Lcom/samsung/android/cocktailbar/CocktailHost;->startListening(I)V

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object v1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mContext:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "startListening category : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, v0, p1}, Loc/a;->C(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public stopListening()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mCocktailHost:Lcom/samsung/android/cocktailbar/CocktailHost;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/android/cocktailbar/CocktailHost;->stopListening()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mCocktailHost:Lcom/samsung/android/cocktailbar/CocktailHost;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailHostController;->mCallbackListener:Lcom/samsung/android/cocktailbar/CocktailHost$ICallbackListener;

    :cond_0
    return-void
.end method
