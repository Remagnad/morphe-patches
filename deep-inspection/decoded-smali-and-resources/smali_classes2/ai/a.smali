.class public final synthetic Lai/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lw6/f;


# direct methods
.method public synthetic constructor <init>(Lw6/f;Ljava/lang/String;I)V
    .locals 0

    iput p3, p0, Lai/a;->e:I

    iput-object p1, p0, Lai/a;->h:Lw6/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget p1, p0, Lai/a;->e:I

    iget-object p0, p0, Lai/a;->h:Lw6/f;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    sget p1, Lcom/samsung/app/honeyspace/edge/CocktailBarPermissionActivity;->j:I

    if-eqz p0, :cond_0

    iget-object p0, p0, Lw6/f;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/CocktailBarPermissionActivity;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/CocktailBarPermissionActivity;->a()V

    :cond_0
    return-void

    :goto_0
    sget p1, Lcom/samsung/app/honeyspace/edge/CocktailBarPermissionActivity;->j:I

    if-eqz p0, :cond_1

    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p2, "android.intent.category.DEFAULT"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "package:com.sec.android.app.launcher"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 p2, 0x10800000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    iget-object p0, p0, Lw6/f;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/CocktailBarPermissionActivity;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
