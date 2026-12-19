.class Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lwk/d;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$3;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUserSetupChanged(Z)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$3;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->e(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->sendUserSetupChanged(Z)V

    return-void
.end method
