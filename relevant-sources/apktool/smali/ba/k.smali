.class public final synthetic Lba/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lba/k;->e:I

    iput-object p2, p0, Lba/k;->h:Ljava/lang/Object;

    iput-object p3, p0, Lba/k;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    iget p1, p0, Lba/k;->e:I

    iget-object v0, p0, Lba/k;->h:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v0, Lum/a;

    iget-object p0, p0, Lba/k;->i:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    const-string p1, "$onCanceledCallback"

    invoke-static {v0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "$context"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    const-string p1, "pref_search_locations"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "WEB_SEARCH"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p0, 0x0

    sput-object p0, Laa/p;->e:Landroid/app/AlertDialog;

    return-void

    :goto_0
    check-cast v0, Lw6/f;

    sget p0, Lcom/samsung/app/honeyspace/edge/CocktailBarPermissionActivity;->j:I

    if-eqz v0, :cond_0

    iget-object p0, v0, Lw6/f;->h:Ljava/lang/Object;

    check-cast p0, Lcom/samsung/app/honeyspace/edge/CocktailBarPermissionActivity;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/CocktailBarPermissionActivity;->a()V

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
