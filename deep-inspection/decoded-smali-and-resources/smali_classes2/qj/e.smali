.class public final Lqj/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lzj/b;


# instance fields
.field public final synthetic a:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;)V
    .locals 0

    iput-object p1, p0, Lqj/e;->a:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;I)I
    .locals 0

    if-lez p2, :cond_1

    invoke-static {}, Lhk/t;->d()I

    move-result p0

    if-le p2, p0, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 p2, p2, -0x1

    sget-object p0, Lhk/t;->a:Lhk/r;

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lhk/s;

    iget p0, p0, Lhk/s;->a:I

    goto :goto_1

    :cond_1
    :goto_0
    const-string p0, "Edge.SettingProviderUtils"

    const-string p2, "Wrong default color index"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lhk/t;->d()I

    move-result p0

    const/16 p2, 0xb

    if-lt p2, p0, :cond_2

    const/4 p2, 0x0

    :cond_2
    sget-object p0, Lhk/t;->a:Lhk/r;

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lhk/s;

    iget p0, p0, Lhk/s;->a:I

    const/16 p2, 0xc

    invoke-static {p1, p2, p0}, Luh/a;->Z(Landroid/content/Context;II)V

    :goto_1
    return p0
.end method

.method public final b(I)I
    .locals 0

    if-lez p1, :cond_1

    invoke-static {}, Lhk/t;->d()I

    move-result p0

    if-le p1, p0, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 p1, p1, -0x1

    sget-object p0, Lhk/t;->a:Lhk/r;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lhk/s;

    iget p0, p0, Lhk/s;->b:I

    goto :goto_1

    :cond_1
    sget-object p0, Lhk/t;->a:Lhk/r;

    :goto_0
    const-string p0, "Edge.HandleColorUtils"

    const-string p1, "Wrong default color index"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lhk/t;->d()I

    move-result p0

    const/16 p1, 0xb

    if-lt p1, p0, :cond_2

    const/4 p1, 0x0

    :cond_2
    sget-object p0, Lhk/t;->a:Lhk/r;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lhk/s;

    iget p0, p0, Lhk/s;->b:I

    :goto_1
    return p0
.end method

.method public final c(IZ)V
    .locals 2

    iget-object p0, p0, Lqj/e;->a:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->r:I

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleColor(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleColor(I)V

    if-eqz p2, :cond_0

    new-instance p2, Landroid/content/Intent;

    const-string v0, "edge_handler_color"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "extra_edge_handler_color"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, p2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Luh/a;->s(Landroid/content/Context;)I

    move-result p0

    int-to-long v0, p0

    const-string p0, "EG_114"

    const-string p2, "EG_1177"

    invoke-static {p1, p0, p2, v0, v1}, Lgi/k;->P(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    :cond_0
    return-void
.end method
