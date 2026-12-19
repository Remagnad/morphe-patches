.class public final synthetic Lai/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;

.field public final synthetic h:Landroid/content/Context;

.field public final synthetic i:Landroid/content/Intent;

.field public final synthetic j:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lai/b;->e:Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;

    iput-object p2, p0, Lai/b;->h:Landroid/content/Context;

    iput-object p3, p0, Lai/b;->i:Landroid/content/Intent;

    iput-object p4, p0, Lai/b;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lai/b;->i:Landroid/content/Intent;

    iget-object v1, p0, Lai/b;->j:Ljava/lang/String;

    iget-object v2, p0, Lai/b;->e:Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;

    iget-object p0, p0, Lai/b;->h:Landroid/content/Context;

    invoke-static {v2, p0, v0, v1}, Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;->a(Lcom/samsung/app/honeyspace/edge/CocktailBarReceiver;Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method
