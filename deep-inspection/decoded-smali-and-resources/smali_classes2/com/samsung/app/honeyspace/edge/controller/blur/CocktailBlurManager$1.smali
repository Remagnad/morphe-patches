.class Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager$1;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onChange() "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->a(Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "accessibility_reduce_transparency"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    move v2, v1

    :cond_0
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Edge.CocktailBlurManager"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->a(Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->b(Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;Landroid/content/Context;)V

    return-void
.end method
