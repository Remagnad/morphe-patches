.class public final Lkg/c;
.super Lkg/a;
.source "SourceFile"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-class v0, Llg/c;

    invoke-direct {p0, v0, p1}, Lkg/a;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a()[Ljava/lang/String;
    .locals 4

    const-string p0, "widgetSize"

    const-string v0, "widgetCnt"

    const-string v1, "appID"

    const-string v2, "widgetName"

    const-string v3, "widgetImgUrl"

    filled-new-array {v1, v2, v3, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final b()Ljava/lang/String;
    .locals 0

    const-string p0, "Widget"

    return-object p0
.end method

.method public final c()V
    .locals 0

    return-void
.end method

.method public final d(Llg/a;)[Ljava/lang/Object;
    .locals 2

    check-cast p1, Llg/c;

    const/4 p0, 0x5

    new-array p0, p0, [Ljava/lang/String;

    iget-object v0, p1, Llg/c;->g:Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v0, p0, v1

    const/4 v0, 0x1

    iget-object v1, p1, Llg/c;->h:Ljava/lang/String;

    aput-object v1, p0, v0

    iget-object v0, p1, Llg/c;->i:Landroid/net/Uri;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    aput-object v0, p0, v1

    const/4 v0, 0x3

    iget-object v1, p1, Llg/c;->k:Ljava/lang/String;

    aput-object v1, p0, v0

    const/4 v0, 0x4

    iget-object p1, p1, Llg/c;->j:Ljava/lang/String;

    aput-object p1, p0, v0

    return-object p0
.end method
