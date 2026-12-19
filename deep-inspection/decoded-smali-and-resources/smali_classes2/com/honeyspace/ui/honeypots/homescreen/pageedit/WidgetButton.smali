.class public final Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WidgetButton;
.super Lwb/c;
.source "SourceFile"


# instance fields
.field public final j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lwb/c;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "6006"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WidgetButton;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getClickEventId()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WidgetButton;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 1

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lwb/c;->getManager()Lwb/d;

    move-result-object p0

    iget-object p0, p0, Lwb/d;->c:Lum/c;

    if-eqz p0, :cond_0

    sget-object p1, Lcom/honeyspace/sdk/HomeScreen$WidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$WidgetList;

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_0
    const-string p0, "showWidgetList"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
